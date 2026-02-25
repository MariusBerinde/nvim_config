local function map(m, k, v)
	vim.keymap.set(m, k, v, { silent = true })
end

local global = vim.g
local o = vim.o
-- cambio leader da \ a <space>
global.mapleader = " "
global.maplocalleader = " "

--map('n', 'ò', '{', { noremap = true })
--map('n', 'à', '}', { noremap = true })
map('n', 'ù', '`', { noremap = true })

map('n', ';', ',', { noremap = true })
map('n', ',', ';', { noremap = true })

-- Mappatura di <leader>e a :e $MYVIMRC<CR> in modalità normale
map('n', '<leader><F1>', ':e $MYVIMRC<CR>', { noremap = true })

--mappatura di <leader>e per esplora cartella attuale
map('n', '<leader>e', ':Ex', { noremap = true })
-- Mappatura di <space> a za in modalità normale
--map('n', '<leader><leader>', 'za', { noremap = true })

-- Mappatura di <C-Space> a zO in modalità normale
map('n', '<C-Space>', 'zO', { noremap = true })

-- mappatura per entrare facilmene in normal mode 
map('t','<C-x>',[[<C-\><C-n>]],{ noremap = true })
map('n', '<leader>fd', vim.diagnostic.open_float)
map('n', '<leader>q', vim.diagnostic.setloclist)

-- mappatura per chiudere con facilità i buffer 
map('n','<leader>bd',':bd<CR>',{ noremap = true , silent=true, desc= "Delete buffer"})
-- mappature per scorrere i buffer
map('n','<leader>bp',':bp<CR>',{ noremap = true , silent=true, desc= "Previous buffer"})
map('n','<leader>bn',':bn<CR>',{ noremap = true , silent=true, desc= "Next buffer"})


-- mappatura per gestire con facilità la quick list 
map('n', '<leader>co', ':copen<CR>', { noremap = true, silent = true, desc = "Open Quickfix list" })
map('n', '<leader>cc', ':cclose<CR>', { noremap = true, silent = true, desc = "Close Quickfix list" })
map('n', '<leader>cn', ':cnext<CR>', { noremap = true, silent = true, desc = "Next Quickfix item" })
map('n', '<leader>cp', ':cprevious<CR>', { noremap = true, silent = true, desc = "Previous Quickfix item" })

-- Location list (similar to quickfix, but window-local)
map('n', '<leader>lo', ':lopen<CR>', { noremap = true, silent = true, desc = "Open Location list" })
map('n', '<leader>lc', ':lclose<CR>', { noremap = true, silent = true, desc = "Close Location list" })
map('n', '<leader>ln', ':lnext<CR>', { noremap = true, silent = true, desc = "Next Location item" })
map('n', '<leader>lp', ':lprevious<CR>', { noremap = true, silent = true, desc = "Previous Location item" })
