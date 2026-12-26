return function(self)
	for _, item in ipairs(self.data.entities_list) do
		if self.data.troll_huts[item["tower.holder_id"]] then
			item.template = "mercenary_troll_hut"
		end
	end
end
