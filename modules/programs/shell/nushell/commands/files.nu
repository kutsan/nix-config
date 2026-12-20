# Ask before overwriting a file, and print what was moved.
# An alias can't wrap its command in `try`.
alias mv = mv --interactive --verbose # nu-lint-ignore: catch_builtin_error_try
