return {
  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        ['markdown'] = { 'oxfmt', 'markdownlint-cli2' },
        ['markdown.mdx'] = { 'oxfmt', 'markdownlint-cli2' },
      },
    },
  },
}
