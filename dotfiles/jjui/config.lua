---@param config jjui.config
function setup(config)
  config.action("copy-change-id", function()
    local id = context.change_id()
    if id then
      copy_to_clipboard(id)
      flash("Copied change id: " .. id)
    end
  end, { key = "Y", scope = "revisions", desc = "copy change id" })

  -- context.commit_id() is only the shortest unique prefix, so ask jj for the
  -- full SHA.
  config.action("copy-commit-id", function()
    local rev = context.commit_id()
    if not rev then
      return
    end
    local sha, err = jj("log", "-r", rev, "--no-graph", "--color", "never",
      "--ignore-working-copy", "-T", "commit_id")
    if err then
      flash({ text = err, error = true })
      return
    end
    copy_to_clipboard(sha)
    flash("Copied commit id: " .. sha)
  end, { key = "ctrl+y", scope = "revisions", desc = "copy commit id" })

  config.action("new-after-selected", function()
    local id = context.change_id()
    if not id then
      return
    end
    local _, err = jj("new", "-A", id)
    if err then
      flash({ text = err, error = true })
      return
    end
    revisions.refresh()
  end, { key = "ctrl+n", scope = "revisions", desc = "new change after selected" })
end
