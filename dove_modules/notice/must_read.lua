local questions = {
	{"Q1", "Q1_A", "Q1_B", "Q1_C", 1},
	{"Q2", "Q2_A", "Q2_B", "Q2_C", 1},
	{"Q3", "Q3_A", "Q3_B", "Q3_C", 1},
	{"Q4", "Q4_A", "OPT_NO_EFFECT", "Q4_C", 1},
	{"Q5", "Q5_A", "Q5_B", "Q5_C", 1},
	{"Q6", "Q6_A", "Q6_B", "Q6_C", 1},
	{"Q7", "Q7_A", "Q7_B", "Q7_C", 1},
	{"Q8", "Q8_A", "Q8_B", "Q8_C", 1},
	{"Q9", "Q9_A", "Q9_B", "Q9_C", 1},
	{"Q10", "Q10_A", "OPT_SUMMON_HERO", "OPT_NEXT_WAVE", 1},
	{"Q11", "OPT_SUMMON_HERO", "Q11_B", "OPT_NEXT_WAVE", 1},
	{"Q12", "OPT_NEXT_WAVE", "OPT_SUMMON_HERO", "Q12_C", 1},
	{"Q13", "Q13_A", "Q13_B", "OPT_RESTART_GAME", 1},
	{"Q14", "Q14_A", "Q14_B", "Q14_C", 3},
	{"Q15", "OPT_SCOLDED_BLOCKED", "OPT_NO_EFFECT", "Q15_C", 1},
	{"Q16", "Q16_A", "Q16_B", "Q16_C", 1},
	{"Q17", "OPT_SCOLDED_BLOCKED", "Q17_B", "OPT_NO_EFFECT", 1},
	{"Q18", "Q18_A", "Q18_B", "Q18_C", 1},
	{"Q19", "Q19_A", "Q19_B", "Q19_C", 1},
	{"Q20", "Q20_A", "Q20_B", "Q20_C", 1},
	{"Q21", "OPT_CLAW", "Q21_B", "OPT_LIGHTNING", 1},
	{"Q22", "Q22_A", "OPT_CLAW", "Q22_C", 1},
	{"Q23", "Q23_A", "Q23_B", "OPT_CLAW", 1},
	{"Q24", "Q24_A", "OPT_CLAW", "OPT_LIGHTNING", 1},
	{"Q25", "Q25_A", "Q25_B", "Q25_C", 1},
	{"Q26", "Q26_A", "Q26_B", "Q26_C", 1},
	{"Q27", "Q27_A", "Q27_B", "Q27_C", 1},
	{"Q28", "Q28_A", "Q28_B", "Q28_C", 1},
	{"Q29", "Q29_A", "Q29_B", "Q29_C", 1}
}

local pc_only = {
	{"PC_Q30", "PC_Q30_A", "PC_Q30_B", "PC_Q30_C", 1},
	{"PC_Q31", "PC_Q31_A", "PC_Q31_B", "PC_Q31_C", 1},
	{"PC_Q32", "PC_Q32_A", "PC_Q32_B", "PC_Q32_C", 1},
	{"PC_Q33", "PC_Q33_A", "PC_Q33_B", "PC_Q33_C", 1},
	{"PC_Q34", "PC_Q34_A", "PC_Q34_B", "PC_Q34_C", 1},
	{"PC_Q35", "PC_Q35_A", "PC_Q35_B", "PC_Q35_C", 1},
	{"PC_Q36", "PC_Q36_A", "PC_Q36_B", "OPT_RESTART_GAME", 1},
	{"PC_Q37", "PC_Q37_A", "PC_Q37_B", "PC_Q37_C", 1},
	{"PC_Q38", "PC_Q38_A", "PC_Q38_B", "PC_Q38_C", 1},
	{"PC_Q39", "PC_Q39_A", "PC_Q39_B", "PC_Q39_C", 1},
	{"PC_Q40", "PC_Q40_A", "PC_Q40_B", "PC_Q40_C", 1},
	{"PC_Q41", "PC_Q41_A", "PC_Q41_B", "PC_Q41_C", 1},
	{"PC_Q42", "PC_Q42_A", "PC_Q42_B", "PC_Q42_C", 1},
	{"PC_Q43", "PC_Q43_A", "OPT_OPEN_CONFIG", "OPT_SWITCH_MAP", 1},
	{"PC_Q44", "PC_Q44_A", "OPT_OPEN_CONFIG", "OPT_SWITCH_MAP", 1},
	{"PC_Q45", "PC_Q45_A", "OPT_OPEN_CONFIG", "PC_Q44_A", 1},
	{"PC_Q46", "PC_Q46_A", "OPT_SWITCH_MAP", "OPT_OPEN_CONFIG", 1}
}

local android_only = {{"ANDROID_Q47", "ANDROID_Q47_A", "ANDROID_Q47_B", "ANDROID_Q47_C", 3}, {"ANDROID_Q51", "ANDROID_Q51_A", "ANDROID_Q51_B", "ANDROID_Q51_C", 1}, {"ANDROID_Q52", "ANDROID_Q52_A", "ANDROID_Q52_B", "ANDROID_Q52_C", 1}, {"ANDROID_Q53", "ANDROID_Q53_A", "ANDROID_Q53_B", "ANDROID_Q53_C", 1}, {"ANDROID_Q54", "ANDROID_Q54_A", "ANDROID_Q54_B", "ANDROID_Q54_C", 1}}


return function()
	local pool = {}
	for _, group in ipairs({questions, IS_ANDROID and android_only or pc_only}) do
		for _, entry in ipairs(group) do
			pool[#pool + 1] = entry
		end
	end

	local quiz = {
		index = 1,
		retry_at = 0
	}
	for i = 1, math.min(30, #pool) do
		local entry = table.remove(pool, math.random(#pool))
		local options = {entry[2], entry[3], entry[4]}
		local answer = options[entry[5]]
		for j = #options, 2, -1 do
			local k = math.random(j)
			options[j], options[k] = options[k], options[j]
		end
		quiz[i] = {
			key = "MUST_READ_QUIZ_" .. entry[1],
			options = options,
			answer = answer
		}
	end
	return quiz
end
