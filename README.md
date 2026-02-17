
🗔 Window & Buffer Management

|**Keybind**|**Action**|**Description**|
|---|---|---|
|`<Leader>sv`|**Vertical Split**|Split the screen vertically (Side-by-side)|
|`<Leader>sh`|**Horizontal Split**|Split the screen horizontally (Top-bottom)|
|`Ctrl + h/j/k/l`|**Navigate Pane**|Move cursor between split windows (Left/Down/Up/Right)|
|`<Leader>sx`|**Close Split**|Close the current split window|
|`Alt + > / <`|**Resize Window**|Make the current split wider or narrower|

📑 Tab & Buffer Navigation

|**Keybind**|**Action**|**Description**|
|---|---|---|
|`<S-l>` or `Tab`|**Next Buffer**|Cycle to the next open file/script|
|`<S-h>` or `S-Tab`|**Prev Buffer**|Cycle to the previous open file/script|
|`<Leader>bc`|**Close Buffer**|Close the current file without exiting Neovim|
|`<Leader>ba`|**Close Others**|Close all buffers except the one you are currently in|
|`<Leader>bp`|**Pin Buffer**|Keep a critical script (like a listener) pinned to the bar|

💾 Saving & Safety (Persistence)

|**Keybind**|**Action**|**Description**|
|---|---|---|
|`<Leader>w`|**Save File**|Quick save the current buffer (`:w`)|
|`<Leader>wa`|**Save All**|Save all open buffers|
|`<Leader>q`|**Quit**|Close current window or exit if only one window|
|`<Leader>Q`|**Force Quit**|Exit without saving (Useful for discarding temp notes)|
|`:wa <bar> qa`|**Save & Exit**|Securely save everything and shut down|

🔍 Search & Recon (Telescope)

|**Keybind**|**Action**|**Description**|
|---|---|---|
|`<Leader>ff`|**Find Files**|Search all filenames in the current project|
|`<Leader>fw`|**Live Grep**|Search for text strings (e.g., `hardcoded_pass`, `exec(`)|
|`<Leader>fb`|**Buffers**|Quickly switch between open scripts|
|`<Leader>fh`|**Help Tags**|Search Neovim documentation|
|`<Leader>ds`|**Document Symbols**|List all functions/classes in the current script|
### 📁 File Management (Nvim-Tree / Neo-tree)
|**Keybind**|**Action**|**Description**|
|---|---|---|
|`<Leader>e`|**Explorer**|Toggle the file tree sidebar|
|`a`|**Add**|Create a new file or directory|
|`r`|**Rename**|Rename the file under the cursor|
|`d`|**Delete**|Delete a file (use with caution!)|
|`I`|**Hidden**|Toggle visibility of dotfiles (like `.env` or `.git`)|

🛠️ Code Auditing & LSP

|**Keybind**|**Action**|**Description**|
|---|---|---|
|`gd`|**Definition**|Jump to the source of a function/variable|
|`gr`|**References**|List all places a specific function is called|
|`K`|**Hover**|Show documentation/parameters for a function|
|`<Leader>ca`|**Code Action**|Quick fix (e.g., import missing python libraries)|
|`<Leader>rn`|**Rename**|Rename variable globally across the project|
|`[d` / `]d`|**Diag Prev/Next**|Jump between syntax or security linting errors|

🐚 Terminal & Workflow

|**Keybind**|**Action**|**Description**|
|---|---|---|
|`<Leader>th`|**Toggle Term**|Open/Hide the floating terminal (perfect for `nmap`)|
|`<Esc><Esc>`|**Exit Term**|Switch from terminal mode back to normal mode|
|`<Leader>mp`|**Markdown Preview**|View your pentest notes in the browser|
|`<Tab>`|**Next Buffer**|Cycle through your open tabs/scripts|

### Maintenance Commands

- `:Lazy` - Manage and update your plugins.
    
- `:Mason` - Install/Update LSPs (Python, Go, Rust, Bash).
    
- `:LspInfo` - Debug your language server connections.

When auditing an exploit:

1. Open the exploit: `<Leader>ff` -> `exploit.py`
    
2. Vertical split: `<Leader>sv`
    
3. In the new split, open your target notes: `<Leader>ff` -> `notes.md`
    
4. Toggle a terminal at the bottom: `<Leader>th`
    

This gives you a **3-pane view**: Code (Left), Recon Notes (Right), and Execution Terminal (Bottom).
