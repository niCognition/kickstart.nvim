-- Indentation guides, plus a thicker line along the block around the cursor
-- See `:help ibl`
vim.pack.add { 'https://github.com/lukas-reineke/indent-blankline.nvim' }

-- By default ibl only marks blocks that limit where a variable is visible, such as
-- functions. These treesitter nodes are marked too. Use `:InspectTree` to find names.
local js_blocks = {
  'array',
  'class_body',
  'object',
  'parenthesized_expression',
  'statement_block',
  'switch_body',
}
local jsx_blocks = vim.list_extend({ 'jsx_element', 'jsx_self_closing_element' }, js_blocks)
local ts_blocks = vim.list_extend({ 'enum_body', 'interface_body', 'object_type' }, js_blocks)
local css_blocks = { 'keyframes_statement', 'media_statement', 'rule_set', 'supports_statement' }

require('ibl').setup {
  indent = { char = '│' },
  scope = {
    char = '┃',
    -- No underline on the first and last line of the block
    show_start = false,
    show_end = false,
    include = {
      node_type = {
        bash = { 'case_statement', 'compound_statement', 'for_statement', 'if_statement', 'while_statement' },
        cpp = { 'compound_statement', 'field_declaration_list', 'initializer_list', 'switch_statement' },
        css = css_blocks,
        fish = { 'begin_statement', 'for_statement', 'function_definition', 'if_statement', 'switch_statement', 'while_statement' },
        graphql = { 'enum_values_definition', 'fields_definition', 'input_fields_definition', 'selection_set' },
        html = { 'element', 'script_element', 'style_element' },
        java = { 'block', 'class_body', 'enum_body', 'interface_body', 'switch_block' },
        javascript = jsx_blocks,
        json = { 'array', 'object' },
        lua = { 'for_statement', 'function_definition', 'if_statement', 'repeat_statement', 'table_constructor', 'while_statement' },
        python = {
          'dictionary',
          'for_statement',
          'if_statement',
          'list',
          'match_statement',
          'try_statement',
          'while_statement',
          'with_statement',
        },
        query = { 'grouping', 'list', 'named_node' },
        rust = { 'block', 'declaration_list', 'enum_variant_list', 'field_declaration_list', 'match_block' },
        scss = vim.list_extend({ 'each_statement', 'for_statement', 'if_statement', 'include_statement', 'mixin_statement' }, css_blocks),
        sql = { 'column_definitions', 'subquery' },
        tsx = vim.list_extend({ 'jsx_element', 'jsx_self_closing_element' }, ts_blocks),
        typescript = ts_blocks,
        vim = { 'for_loop', 'function_definition', 'if_statement', 'try_statement', 'while_loop' },
        xml = { 'element' },
        yaml = { 'block_mapping_pair', 'block_sequence_item' },
      },
    },
  },
}

-- ibl skips help files by default. `setup` can only add to that list, so replace it
-- with the default list minus 'help'.
require('ibl').overwrite {
  exclude = {
    filetypes = { 'lspinfo', 'packer', 'checkhealth', 'man', 'gitcommit', 'TelescopePrompt', 'TelescopeResults', '' },
  },
}
