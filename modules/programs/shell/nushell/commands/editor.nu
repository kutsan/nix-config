# Open the terminal editor.
def --wrapped e [...arguments: string]: nothing -> nothing {
	^$env.EDITOR ...$arguments
}

# Open the graphical editor.
def --wrapped ge [...arguments: string]: nothing -> nothing {
	^$env.GUI_EDITOR ...$arguments
}
