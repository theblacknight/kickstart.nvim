-- Markdown: write plain markdown, read it rendered.
--
-- render-markdown.nvim draws headings, lists, checkboxes, tables, code blocks, quotes and links
-- inside the buffer. In normal mode the buffer is rendered, and the line under the cursor shows
-- its raw markdown; entering insert mode shows the whole buffer raw.
--
--  <leader>tm  toggle rendering for the current buffer
--  <leader>tp  toggle a side-by-side view: raw markdown in this window, rendered copy beside it
--
-- See `:help render-markdown`

-- The plugin's default icons are Nerd Font glyphs. Without a Nerd Font, swap them for
-- characters any font has.
local function plain_icons()
  local opts = {
    heading = { sign = false, icons = { '# ', '## ', '### ', '#### ', '##### ', '###### ' } },
    code = { sign = false, language_icon = false },
    checkbox = {
      unchecked = { icon = '☐ ' },
      checked = { icon = '☑ ' },
      custom = { todo = { rendered = '◐ ' } },
    },
    link = {
      image = '',
      email = '',
      hyperlink = '',
      footnote = { icon = '' },
      wiki = { icon = '' },
      custom = {},
    },
    callout = {},
  }

  -- Callouts (`> [!NOTE]`) and per-site link icons are long tables of glyphs:
  -- keep the callout labels and drop the glyphs.
  local ok, defaults = pcall(require, 'render-markdown.settings')
  if ok then
    for name, callout in pairs(defaults.callout.default) do
      opts.callout[name] = { rendered = (callout.rendered:gsub('^%S+%s+', '')) }
    end
    for name in pairs(defaults.link.default.custom) do
      opts.link.custom[name] = { icon = '' }
    end
  end

  return opts
end

return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { 'markdown' },
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    keys = {
      { '<leader>tm', '<cmd>RenderMarkdown buf_toggle<CR>', ft = 'markdown', desc = '[T]oggle [M]arkdown rendering' },
      { '<leader>tp', '<cmd>RenderMarkdown preview<CR>', ft = 'markdown', desc = '[T]oggle markdown [P]review split' },
    },
    opts = function()
      local opts = vim.g.have_nerd_font and {} or plain_icons()
      -- Size code block backgrounds to the code rather than the whole window width
      opts.code = vim.tbl_extend('force', opts.code or {}, { width = 'block', min_width = 60, right_pad = 2 })
      return opts
    end,
  },
}
