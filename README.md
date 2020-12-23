# golden

Automatic sizing of Emacs windows according to the golden ratio.

This is an updated and greatly simplified derivative of [golden-ratio.el](https://github.com/roman/golden-ratio.el) for Emacs 27.  Version 27 included a complete overhaul of the window change interface, obviating the need for the original code's complexity.  The UX was also simplified in the process and a number of outstanding issues fixed.

# Usage

Toggle one of the following minor modes:

- `golden-mode`: Enable or disable automatic resizing when switching to windows containing this buffer

- `global-golden-mode`: Enable or disable automatic resizing for all windows

The command `global-golden-resize` can also be used to manually resize the selected window.

# Inhibiting resizing

The `golden-ratio.el` customization options dedicated to inhibiting the resizing of particular buffers, major modes, etc. have been replaced by a single list of predicate functions:

- `golden-inhibit-predicates`: List of functions to be called with no arguments the first time `global-golden-mode` might be enabled in a buffer; if any returns a non-nil value, automatic resizing is inhibited when switching to windows containing that buffer
