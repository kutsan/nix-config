# Confirm before overwriting, and report each move.
# An alias cannot wrap its command in `try`.
alias mv = mv --interactive --verbose # nu-lint-ignore: catch_builtin_error_try
