local extensions = os.getenv("HOME") .. "/work/repos/github.com/koki-develop/rex-extensions"
package.path = extensions .. "/?.lua;" .. package.path

require("claude-usage.rex")
require("repo-sessions.rex")
