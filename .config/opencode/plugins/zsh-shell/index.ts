import { Plugin } from "@opencode/plugin"

const zsh = "/usr/sbin/zsh"

function quoteForShell(value: string) {
  return `'${value.replaceAll("'", "'\\''")}'`
}

export default Plugin.define({
  id: "zsh-shell",
  async setup(ctx) {
    await ctx.shell.hook("create.before", (event) => {
      event.shell = zsh
      event.command = `${zsh} -i -c ${quoteForShell(event.command)}`
    })
  },
})
