import AppKit
import EventKit

let usage = """
    usage: macos-query display list
           macos-query calendar next-event --lookahead-minutes <minutes>
                                           [--started-within-minutes <minutes>]
    """

struct Display: Encodable {
    let id: CGDirectDisplayID
    let isMain: Bool
    let hasNotch: Bool
}

struct DisplayList: Encodable {
    let displays: [Display]
}

struct Event: Encodable {
    let startAt: Int
    let endAt: Int
}

struct NextEvent: Encodable {
    let nextEvent: Event?

    enum CodingKeys: CodingKey {
        case nextEvent
    }

    // The encoder Swift writes by itself leaves the key out when there is no event.
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(nextEvent, forKey: .nextEvent)
    }
}

func fail(_ message: String, status: Int32) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(status)
}

func printJSON<Value: Encodable>(_ value: Value) {
    let encoder = JSONEncoder()
    encoder.outputFormatting = .sortedKeys

    guard let data = try? encoder.encode(value),
          let text = String(data: data, encoding: .utf8) else {
        fail("macos-query: could not encode the result", status: 1)
    }

    print(text)
}

func listDisplays() -> [Display] {
    let mainDisplayID = CGMainDisplayID()

    return NSScreen.screens.compactMap { screen -> Display? in
        guard let id = screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")]
            as? CGDirectDisplayID else {
            return nil
        }

        // A notch is the top safe area of a built-in display.
        let hasNotch = CGDisplayIsBuiltin(id) != 0 && screen.safeAreaInsets.top > 0

        return Display(id: id, isMain: id == mainDisplayID, hasNotch: hasNotch)
    }
}

func isDeclined(_ event: EKEvent) -> Bool {
    event.attendees?.contains {
        $0.isCurrentUser && $0.participantStatus == .declined
    } ?? false
}

func hasCalendarAccess(_ store: EKEventStore) -> Bool {
    let authorization = DispatchSemaphore(value: 0)
    var isAuthorized = false

    let handleAccessResponse: (Bool, Error?) -> Void = { granted, _ in
        isAuthorized = granted
        authorization.signal()
    }

    if #available(macOS 14.0, *) {
        store.requestFullAccessToEvents(completion: handleAccessResponse)
    } else {
        store.requestAccess(to: .event, completion: handleAccessResponse)
    }

    return authorization.wait(timeout: .now() + 10) == .success && isAuthorized
}

func findNextEvent(lookaheadMinutes: Int, startedWithinMinutes: Int) -> Event? {
    let store = EKEventStore()

    guard hasCalendarAccess(store) else {
        fail("macos-query: no access to the calendar", status: 1)
    }

    let now = Date()
    let horizon = now.addingTimeInterval(TimeInterval(lookaheadMinutes * 60))
    let earliestStart = now.addingTimeInterval(TimeInterval(-startedWithinMinutes * 60))
    let predicate = store.predicateForEvents(withStart: now, end: horizon, calendars: nil)

    let upcoming = store.events(matching: predicate)
        .filter { !$0.isAllDay }
        .filter { $0.endDate > now }
        .filter { $0.startDate > earliestStart }
        .filter { $0.status != .canceled }
        .filter { !isDeclined($0) }
        .sorted { $0.startDate < $1.startDate }

    guard let next = upcoming.first else {
        return nil
    }

    return Event(
        startAt: Int(next.startDate.timeIntervalSince1970),
        endAt: Int(next.endDate.timeIntervalSince1970)
    )
}

func parseOptions(_ arguments: [String], allowed: Set<String>) -> [String: Int]? {
    var options: [String: Int] = [:]
    var index = 0

    while index < arguments.count {
        guard index + 1 < arguments.count,
              allowed.contains(arguments[index]),
              let value = Int(arguments[index + 1]),
              value >= 0 else {
            return nil
        }

        options[arguments[index]] = value
        index += 2
    }

    return options
}

let arguments = Array(CommandLine.arguments.dropFirst())

switch Array(arguments.prefix(2)) {
case ["--help"]:
    print(usage)

case ["display", "list"]:
    guard arguments.count == 2 else {
        fail(usage, status: 2)
    }

    printJSON(DisplayList(displays: listDisplays()))

case ["calendar", "next-event"]:
    guard let options = parseOptions(
              Array(arguments.dropFirst(2)),
              allowed: ["--lookahead-minutes", "--started-within-minutes"]
          ),
          let lookaheadMinutes = options["--lookahead-minutes"],
          lookaheadMinutes > 0 else {
        fail(usage, status: 2)
    }

    let nextEvent = findNextEvent(
        lookaheadMinutes: lookaheadMinutes,
        startedWithinMinutes: options["--started-within-minutes"] ?? 0
    )

    printJSON(NextEvent(nextEvent: nextEvent))

default:
    fail(usage, status: 2)
}
