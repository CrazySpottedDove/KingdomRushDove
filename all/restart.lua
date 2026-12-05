local storage = require("all.storage")
local network = require("dove_modules.network")
local restart = {}

function restart.tmp()
	main.params.tmp_restart = true
	storage:save_settings(main.params)
	network.stop()
	love.event.quit("restart")
end

function restart.full()
	love.event.quit("restart")
end

return restart
