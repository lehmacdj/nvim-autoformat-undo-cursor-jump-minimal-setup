Minimal repro for https://github.com/neovim/neovim/issues/24297

This works with several language servers; I first noticed it with a custom one I use, but was able to reproduce it here using ruff.

Instructions:
1. `nvim --clean -u init.lua test.py`
2. Make sure your terminal is sized so that the print statement with formatting that needs to be changed is not visible
3. run `:lua vim.lsp.buf.format()`
4. Press undo
    - expectation: the cursor stays at the current position
    - result: cursor jumps to the line

If the change is visible in the current window when formatting, the cursor doesn't jump after undoing.
