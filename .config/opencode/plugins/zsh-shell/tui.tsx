import { Plugin } from "@opencode/plugin/tui"

export default Plugin.define({
  id: "zsh-shell.tui",
  setup(context) {
    const removePrompt = context.ui.slot({
      prepend: "prompt.footer.status",
      render: ({ sessionID }) => {
        if (!sessionID) return null

        const title = context.data.session.get(sessionID)?.title
        if (!title) return null

        return <text fg={context.theme.text.muted}>{title} </text>
      },
    })

    return removePrompt
  },
})
