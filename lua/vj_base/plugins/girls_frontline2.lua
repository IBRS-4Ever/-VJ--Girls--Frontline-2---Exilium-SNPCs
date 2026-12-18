
VJ.AddPlugin("Girls' Frontline 2: Exilium", "NPC","BETA")

local vCat = "#vj_gfl2_snpcs.spawnmenu.Title"
local vCatUnf = "#vj_gfl2_snpcs.spawnmenu.Title_Unf"
VJ.AddCategoryInfo(vCat, {Icon = "icons/gfl2.png"})

local AddNPC = function(name, class, category, extra, id)
	local data = {Name = name, Class = class, Category = category}
	if extra != nil then
		table.Merge(data, extra)
		if data.Model != nil then
			if istable(data.Model) then
				for key, model in pairs(data.Model) do
					util.PrecacheModel(model)
				end
			else
				util.PrecacheModel(data.Model)
			end
		end
	end
	list.Set("NPC", id or class, data)
	list.Set("VJBASE_SPAWNABLE_NPC", id or class, data)
	if CLIENT and !killicon.Exists(class) then
		VJ.AddKillIcon(class, name, VJ.KILLICON_DEFAULT)
	end
	duplicator.RegisterEntityClass(class, VJ.CreateDupe_NPC, "Id", "Class", "Equipment", "SpawnFlags", "Data")
end

local AddNPC_HUMAN = function(name, class, weapons, category, extra, id)
	AddNPC(name, class, category, table.Merge({Weapons = weapons}, extra or {}), id)
end

local SubCategory = "GFL2.Category.ELMO"
AddNPC_HUMAN("#vj_gfl2_snpcs.Nemesis","npc_vj_gfl2_elmo_nemesis",{"weapon_vj_gfl2_om50"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Nemesis_Tactical","npc_vj_gfl2_elmo_nemesis",{"weapon_vj_gfl2_om50"},vCat, { Model = "models/gfl2/elmo/nemesis_tactical.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nemesis_tactical")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nemesis_WanderingStarTrial","npc_vj_gfl2_elmo_nemesis",{"weapon_vj_gfl2_om50"},vCat, { Model = "models/gfl2/elmo/nemesis_wandering_star_trial.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nemesis_wandering_star_trial")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nemesis_SereneDarkRiver","npc_vj_gfl2_elmo_nemesis",{"weapon_vj_gfl2_om50"},vCat, { Model = "models/gfl2/elmo/nemesis_serene_dark_river.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nemesis_serene_dark_river")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nemesis_Gnosis","npc_vj_gfl2_elmo_nemesis_gnosis",{"weapon_vj_gfl2_om50"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Tololo","npc_vj_gfl2_elmo_tololo",{"weapon_vj_gfl2_ak_alfa"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Tololo_HorizonCruise","npc_vj_gfl2_elmo_tololo",{"weapon_vj_gfl2_ak_alfa"},vCat, { Model = "models/gfl2/elmo/tololo_horizon_cruise.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_tololo_horizon_cruise")
AddNPC_HUMAN("#vj_gfl2_snpcs.Tololo_TwilightMilkyWay","npc_vj_gfl2_elmo_tololo",{"weapon_vj_gfl2_ak_alfa"},vCat, { Model = "models/gfl2/elmo/tololo_twilight_milky_way.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_tololo_twilight_milky_way")
AddNPC_HUMAN("#vj_gfl2_snpcs.Cheeta","npc_vj_gfl2_elmo_cheeta",{"weapon_vj_gfl2_mp7"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Cheeta_CircuitSparks","npc_vj_gfl2_elmo_cheeta",{"weapon_vj_gfl2_mp7"},vCat, { Model = "models/gfl2/elmo/cheeta_circuit_sparks.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_cheeta_circuit_sparks")
AddNPC_HUMAN("#vj_gfl2_snpcs.Groza","npc_vj_gfl2_elmo_groza",{"weapon_vj_gfl2_ots14"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Groza_DawnOfBattle","npc_vj_gfl2_elmo_groza",{"weapon_vj_gfl2_ots14"},vCat, { Model = "models/gfl2/elmo/groza_dawn_of_battle.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_groza_dawn_of_battle")
AddNPC_HUMAN("#vj_gfl2_snpcs.Groza_VioletRain","npc_vj_gfl2_elmo_groza",{"weapon_vj_gfl2_ots14"},vCat, { Model = "models/gfl2/elmo/groza_violet_rain.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_groza_violet_rain")
AddNPC_HUMAN("#vj_gfl2_snpcs.Groza_Tactical","npc_vj_gfl2_elmo_groza",{"weapon_vj_gfl2_ots14"},vCat, { Model = "models/gfl2/elmo/groza_tactical.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_groza_tactical")
AddNPC_HUMAN("#vj_gfl2_snpcs.Peritya","npc_vj_gfl2_elmo_peritya",{"weapon_vj_gfl2_pkp_sp"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Peritya_BornHuntress","npc_vj_gfl2_elmo_peritya",{"weapon_vj_gfl2_pkp_sp"},vCat, { Model = "models/gfl2/elmo/peritya_born_huntress.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_peritya_born_huntress")
AddNPC_HUMAN("#vj_gfl2_snpcs.Peritya_OperationPechenyan","npc_vj_gfl2_elmo_peritya",{"weapon_vj_gfl2_pkp_sp"},vCat, { Model = "models/gfl2/elmo/peritya_operation_pechenyan.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_peritya_operation_pechenyan")
AddNPC_HUMAN("#vj_gfl2_snpcs.Qiongjiu","npc_vj_gfl2_elmo_qiongjiu",{"weapon_vj_gfl2_qbz191"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Qiongjiu_BoundlessValor","npc_vj_gfl2_elmo_qiongjiu",{"weapon_vj_gfl2_qbz191"},vCat, { Model = "models/gfl2/elmo/qiongjiu_boundless_valor.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_qiongjiu_boundless_valor")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nagant","npc_vj_gfl2_elmo_nagant",{"weapon_vj_gfl2_m1895_revolver"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Nagant_SummerPitcher","npc_vj_gfl2_elmo_nagant",{"weapon_vj_gfl2_m1895_revolver"},vCat, { Model = "models/gfl2/elmo/nagant_summer_pitcher.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nagant_summer_pitcher")
AddNPC_HUMAN("#vj_gfl2_snpcs.Suomi","npc_vj_gfl2_elmo_suomi",{"weapon_vj_gfl2_kp31"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Suomi_MidsummerPixie","npc_vj_gfl2_elmo_suomi",{"weapon_vj_gfl2_kp31"},vCat, { Model = "models/gfl2/elmo/suomi_midsummer_pixie.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_suomi_midsummer_pixie")
AddNPC_HUMAN("#vj_gfl2_snpcs.Suomi_FlurryKorvatunturi","npc_vj_gfl2_elmo_suomi",{"weapon_vj_gfl2_kp31"},vCat, { Model = "models/gfl2/elmo/suomi_flurry_korvatunturi.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_suomi_flurry_korvatunturi")
AddNPC_HUMAN("#vj_gfl2_snpcs.Sabrina","npc_vj_gfl2_elmo_sabrina",{"weapon_vj_gfl2_spas12"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Sabrina_BerryZabaione","npc_vj_gfl2_elmo_sabrina",{"weapon_vj_gfl2_spas12"},vCat, { Model = "models/gfl2/elmo/sabrina_berry_zabaione.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_sabrina_berry_zabaione")
AddNPC_HUMAN("#vj_gfl2_snpcs.Mechty","npc_vj_gfl2_elmo_mechty",{"weapon_vj_gfl2_g11"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Vepley","npc_vj_gfl2_elmo_vepley",{"weapon_vj_gfl2_vepr_12"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Vepley_SparklingWish","npc_vj_gfl2_elmo_vepley",{"weapon_vj_gfl2_vepr_12"},vCat, { Model = "models/gfl2/elmo/vepley_sparkling_wish.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_vepley_sparkling_wish")
AddNPC_HUMAN("#vj_gfl2_snpcs.Vepley_SummerEcho","npc_vj_gfl2_elmo_vepley",{"weapon_vj_gfl2_vepr_12"},vCat, { Model = "models/gfl2/elmo/vepley_summer_echo.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_vepley_summer_echo")
AddNPC_HUMAN("#vj_gfl2_snpcs.Colphne","npc_vj_gfl2_elmo_colphne",{"weapon_vj_gfl2_taurus_curve"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Colphne_Tactical","npc_vj_gfl2_elmo_colphne",{"weapon_vj_gfl2_taurus_curve"},vCat, { Model = "models/gfl2/elmo/colphne_tactical.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_colphne_tactical")
AddNPC_HUMAN("#vj_gfl2_snpcs.Colphne_SilentVoice","npc_vj_gfl2_elmo_colphne",{"weapon_vj_gfl2_taurus_curve"},vCat, { Model = "models/gfl2/elmo/colphne_silent_voice.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_colphne_silent_voice")
AddNPC_HUMAN("#vj_gfl2_snpcs.Vector","npc_vj_gfl2_elmo_vector",{"weapon_vj_gfl2_kriss_vector"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Vector_ViviSometimesHidesHerMolotov","npc_vj_gfl2_elmo_vector",{"weapon_vj_gfl2_kriss_vector"},vCat, { Model = "models/gfl2/elmo/vector_vivi_sometimes_hides_her_molotov.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_vector_vivi_sometimes_hides_her_molotov")
AddNPC_HUMAN("#vj_gfl2_snpcs.Vector_MolotovBunny","npc_vj_gfl2_elmo_vector",{"weapon_vj_gfl2_kriss_vector"},vCat, { Model = "models/gfl2/elmo/vector_molotov_bunny.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_vector_molotov_bunny")
AddNPC_HUMAN("#vj_gfl2_snpcs.Lainie","npc_vj_gfl2_elmo_lainie",{"weapon_vj_gfl2_ump40"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Lainie_OperationButterfly","npc_vj_gfl2_elmo_lainie",{"weapon_vj_gfl2_ump40"},vCatUnf, { Model = "models/gfl2/elmo/lainie_operation_butterfly.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_lainie_operation_butterfly")
AddNPC_HUMAN("#vj_gfl2_snpcs.Lenna","npc_vj_gfl2_elmo_lenna",{"weapon_vj_gfl2_ump9"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Lenna_EnergeticMagic","npc_vj_gfl2_elmo_lenna",{"weapon_vj_gfl2_ump9"},vCat, { Model = "models/gfl2/elmo/lenna_energetic_magic.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_lenna_energetic_magic")
AddNPC_HUMAN("#vj_gfl2_snpcs.Lenna_FlyingPhantom","npc_vj_gfl2_elmo_lenna",{"weapon_vj_gfl2_ump9"},vCat, { Model = "models/gfl2/elmo/lenna_flying_phantom.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_lenna_flying_phantom")
AddNPC_HUMAN("#vj_gfl2_snpcs.Leva","npc_vj_gfl2_elmo_leva",{"weapon_vj_gfl2_ump45"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Leva_DiamondFlower","npc_vj_gfl2_elmo_leva",{"weapon_vj_gfl2_ump45"},vCat, { Model = "models/gfl2/elmo/leva_diamond_flower.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_leva_diamond_flower")
AddNPC_HUMAN("#vj_gfl2_snpcs.Leva_SultryTempo","npc_vj_gfl2_elmo_leva",{"weapon_vj_gfl2_ump45"},vCat, { Model = "models/gfl2/elmo/leva_sultry_tempo.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_leva_sultry_tempo")
AddNPC_HUMAN("#vj_gfl2_snpcs.Jiangyu","npc_vj_gfl2_elmo_jiangyu",{"weapon_vj_gfl2_qbz97"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Jiangyu_RaindropCleavingBlades","npc_vj_gfl2_elmo_jiangyu",{"weapon_vj_gfl2_qbz97"},vCat, { Model = "models/gfl2/elmo/jiangyu_raindrop_cleaving_blades.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_jiangyu_raindrop_cleaving_blades")
AddNPC_HUMAN("#vj_gfl2_snpcs.Klukai","npc_vj_gfl2_elmo_klukai",{"weapon_vj_gfl2_hk416","weapon_vj_gfl2_hk416_skin"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Klukai_AstralLuminous","npc_vj_gfl2_elmo_klukai",{"weapon_vj_gfl2_hk416","weapon_vj_gfl2_hk416_skin"},vCat, { Model = "models/gfl2/elmo/klukai_astral_luminous.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_klukai_astral_luminous")
AddNPC_HUMAN("#vj_gfl2_snpcs.Klukai_SpeedStar","npc_vj_gfl2_elmo_klukai",{"weapon_vj_gfl2_hk416","weapon_vj_gfl2_hk416_skin"},vCat, { Model = "models/gfl2/elmo/klukai_speed_star.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_klukai_speed_star")
AddNPC_HUMAN("#vj_gfl2_snpcs.Klukai_CeruleanBreaker","npc_vj_gfl2_elmo_klukai",{"weapon_vj_gfl2_hk416","weapon_vj_gfl2_hk416_skin"},vCat, { Model = "models/gfl2/elmo/klukai_cerulean_breaker.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_klukai_cerulean_breaker")
AddNPC_HUMAN("#vj_gfl2_snpcs.Klukai_IndigoOath","npc_vj_gfl2_elmo_klukai",{"weapon_vj_gfl2_hk416","weapon_vj_gfl2_hk416_skin"},vCat, { Model = "models/gfl2/elmo/klukai_indigo_oath.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_klukai_indigo_oath")
AddNPC_HUMAN("#vj_gfl2_snpcs.Klukai_ImmaculateService","npc_vj_gfl2_elmo_klukai",{"weapon_vj_gfl2_hk416","weapon_vj_gfl2_hk416_skin"},vCat, { Model = "models/gfl2/elmo/klukai_immaculate_service.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_klukai_immaculate_service")
AddNPC_HUMAN("#vj_gfl2_snpcs.Zhaohui","npc_vj_gfl2_elmo_zhaohui",{"weapon_vj_gfl2_csls06"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Zhaohui_RapidGrid","npc_vj_gfl2_elmo_zhaohui",{"weapon_vj_gfl2_csls06"},vCat, { Model = "models/gfl2/elmo/zhaohui_rapid_grid.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_zhaohui_rapid_grid")
AddNPC_HUMAN("#vj_gfl2_snpcs.Daiyan","npc_vj_gfl2_elmo_daiyan",{"weapon_vj_gfl2_qbz95"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Daiyan_ExquisiteJade","npc_vj_gfl2_elmo_daiyan",{"weapon_vj_gfl2_qbz95"},vCat, { Model = "models/gfl2/elmo/daiyan_exquisite_jade.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_daiyan_exquisite_jade")
AddNPC_HUMAN("#vj_gfl2_snpcs.Ksenia","npc_vj_gfl2_elmo_ksenia",{"weapon_vj_gfl2_aps"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Faye","npc_vj_gfl2_elmo_faye",{"weapon_vj_gfl2_cz75"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Faye_FlurryCrimson","npc_vj_gfl2_elmo_faye",{"weapon_vj_gfl2_cz75"},vCat, { Model = "models/gfl2/elmo/faye_flurry_crimson.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_faye_flurry_crimson")
AddNPC_HUMAN("#vj_gfl2_snpcs.Sharkry","npc_vj_gfl2_elmo_sharkry",{"weapon_vj_gfl2_xcr"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Sharkry_SwimsuitIdol","npc_vj_gfl2_elmo_sharkry",{"weapon_vj_gfl2_xcr"},vCat, { Model = "models/gfl2/elmo/sharkry_swimsuit_idol.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_sharkry_swimsuit_idol")
AddNPC_HUMAN("#vj_gfl2_snpcs.Sharkry_ActingManager","npc_vj_gfl2_elmo_sharkry",{"weapon_vj_gfl2_xcr"},vCat, { Model = "models/gfl2/elmo/sharkry_acting_manager.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_sharkry_acting_manager")
AddNPC_HUMAN("#vj_gfl2_snpcs.Centaureissi","npc_vj_gfl2_elmo_centaureissi",{"weapon_vj_gfl2_g36"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Centaureissi_50DaysWithReissi","npc_vj_gfl2_elmo_centaureissi",{"weapon_vj_gfl2_g36"},vCat, { Model = "models/gfl2/elmo/centaureissi_50_days_with_reissi.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_centaureissi_50_days_with_reissi")
AddNPC_HUMAN("#vj_gfl2_snpcs.Dushevnaya","npc_vj_gfl2_elmo_dushevnaya",{"weapon_vj_gfl2_ksvk"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Dushevnaya_TomorrowsSavior","npc_vj_gfl2_elmo_dushevnaya",{"weapon_vj_gfl2_ksvk"},vCatUnf, { Model = "models/gfl2/elmo/dushevnaya_tomorrows_savior.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_dushevnaya_tomorrows_savior")
AddNPC_HUMAN("#vj_gfl2_snpcs.Robella","npc_vj_gfl2_elmo_robella",{"weapon_vj_gfl2_ro635"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Robella_FutureNavigator","npc_vj_gfl2_elmo_robella",{"weapon_vj_gfl2_ro635"},vCatUnf, { Model = "models/gfl2/elmo/robella_future_navigator.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_robella_future_navigator")
AddNPC_HUMAN("#vj_gfl2_snpcs.Robella_EnforcerOfTheLaw","npc_vj_gfl2_elmo_robella",{"weapon_vj_gfl2_ro635"},vCatUnf, { Model = "models/gfl2/elmo/robella_enforcer_of_the_law.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_robella_enforcer_of_the_law")
AddNPC_HUMAN("#vj_gfl2_snpcs.Charolic","npc_vj_gfl2_elmo_charolic",{"weapon_vj_gfl2_blade"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Charolic_LeapingRabbit","npc_vj_gfl2_elmo_charolic",{"weapon_vj_gfl2_blade"},vCat, { Model = "models/gfl2/elmo/charolic_leaping_rabbit.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_charolic_leaping_rabbit")
AddNPC_HUMAN("#vj_gfl2_snpcs.Charolic_Tactical","npc_vj_gfl2_elmo_charolic",{"weapon_vj_gfl2_blade"},vCat, { Model = "models/gfl2/elmo/charolic_tactical.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_charolic_tactical")
AddNPC_HUMAN("#vj_gfl2_snpcs.Papasha","npc_vj_gfl2_elmo_papasha",{"weapon_vj_gfl2_ppsh41"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Florence","npc_vj_gfl2_elmo_florence",{"weapon_vj_gfl2_pa15"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Florence_MarvelousYamPastry","npc_vj_gfl2_elmo_florence",{"weapon_vj_gfl2_pa15"},vCat, { Model = "models/gfl2/elmo/florence_marvelous_yam_pastry.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_florence_marvelous_yam_pastry")
AddNPC_HUMAN("#vj_gfl2_snpcs.Florence_AlluringLarkspur","npc_vj_gfl2_elmo_florence",{"weapon_vj_gfl2_pa15"},vCat, { Model = "models/gfl2/elmo/florence_alluring_larkspur.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_florence_alluring_larkspur")
AddNPC_HUMAN("#vj_gfl2_snpcs.Andoris","npc_vj_gfl2_elmo_andoris",{"weapon_vj_gfl2_g36k"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Andoris_MidnightWhispers","npc_vj_gfl2_elmo_andoris",{"weapon_vj_gfl2_g36k"},vCatUnf, { Model = "models/gfl2/elmo/andoris_midnight_whispers.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_andoris_midnight_whispers")
AddNPC_HUMAN("#vj_gfl2_snpcs.Lind","npc_vj_gfl2_elmo_lind",{"weapon_vj_gfl2_aa12"},vCat, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Lind_TheSunNeverRises","npc_vj_gfl2_elmo_lind",{"weapon_vj_gfl2_aa12"},vCat, { Model = "models/gfl2/elmo/lind_the_sun_never_rises.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_lind_the_sun_never_rises")
AddNPC_HUMAN("#vj_gfl2_snpcs.Alva","npc_vj_gfl2_elmo_alva",{"weapon_vj_gfl2_an94"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Alva_Antje","npc_vj_gfl2_elmo_alva",{"weapon_vj_gfl2_an94"},vCatUnf, { Model = "models/gfl2/elmo/alva_antje.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_alva_antje")
AddNPC_HUMAN("#vj_gfl2_snpcs.Alva_WisteriaTidings","npc_vj_gfl2_elmo_alva",{"weapon_vj_gfl2_an94"},vCatUnf, { Model = "models/gfl2/elmo/alva_wisteria_tidings.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_alva_wisteria_tidings")
AddNPC_HUMAN("#vj_gfl2_snpcs.Ullrid","npc_vj_gfl2_elmo_ullrid",{"weapon_vj_gfl2_feathered_edge"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Belka","npc_vj_gfl2_elmo_belka",{"weapon_vj_gfl2_g28"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Belka_EnigmaticPhantomsDream","npc_vj_gfl2_elmo_belka",{"weapon_vj_gfl2_g28"},vCatUnf, { Model = "models/gfl2/elmo/belka_enigmatic_phantoms_dream.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_belka_enigmatic_phantoms_dream")
AddNPC_HUMAN("#vj_gfl2_snpcs.Littara","npc_vj_gfl2_elmo_littara",{"weapon_vj_gfl2_galil_arm"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Lotta","npc_vj_gfl2_elmo_lotta",{"weapon_vj_gfl2_m1_super90"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Lotta_RookieAthlete","npc_vj_gfl2_elmo_lotta",{"weapon_vj_gfl2_m1_super90"},vCatUnf, { Model = "models/gfl2/elmo/lotta_rookie_athlete.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_lotta_rookie_athlete")
AddNPC_HUMAN("#vj_gfl2_snpcs.Macqiato","npc_vj_gfl2_elmo_macqiato",{"weapon_vj_gfl2_wa2000"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Macqiato_BallroomInterlude","npc_vj_gfl2_elmo_macqiato",{"weapon_vj_gfl2_wa2000"},vCatUnf, { Model = "models/gfl2/elmo/macqiato_ballroom_interlude.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_macqiato_ballroom_interlude")
AddNPC_HUMAN("#vj_gfl2_snpcs.Macqiato_BlossomingShadows","npc_vj_gfl2_elmo_macqiato",{"weapon_vj_gfl2_wa2000"},vCatUnf, { Model = "models/gfl2/elmo/macqiato_blossoming_shadows.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_macqiato_blossoming_shadows")
AddNPC_HUMAN("#vj_gfl2_snpcs.Macqiato_HotSpringHolidays","npc_vj_gfl2_elmo_macqiato",{"weapon_vj_gfl2_wa2000"},vCatUnf, { Model = "models/gfl2/elmo/macqiato_hot_spring_holidays.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_macqiato_hot_spring_holidays")
AddNPC_HUMAN("#vj_gfl2_snpcs.MosinNagant","npc_vj_gfl2_elmo_mosin_nagant",{"weapon_vj_gfl2_m1891"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.MosinNagant_SiberianSlide","npc_vj_gfl2_elmo_mosin_nagant",{"weapon_vj_gfl2_m1891"},vCatUnf, { Model = "models/gfl2/elmo/mosin_nagant_siberian_slide.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_mosin_nagant_siberian_slide")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nikketa","npc_vj_gfl2_elmo_nikketa",{"weapon_vj_gfl2_vsk94"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Nikketa_BlazingSunDance","npc_vj_gfl2_elmo_nikketa",{"weapon_vj_gfl2_vsk94"},vCatUnf, { Model = "models/gfl2/elmo/nikketa_blazing_sun_dance.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nikketa_blazing_sun_dance")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nikketa_NightOnTheSilverBay","npc_vj_gfl2_elmo_nikketa",{"weapon_vj_gfl2_vsk94"},vCatUnf, { Model = "models/gfl2/elmo/nikketa_night_on_the_silver_bay.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nikketa_night_on_the_silver_bay")
AddNPC_HUMAN("#vj_gfl2_snpcs.Nikketa_ImmaculateDevotion","npc_vj_gfl2_elmo_nikketa",{"weapon_vj_gfl2_vsk94"},vCatUnf, { Model = "models/gfl2/elmo/nikketa_immaculate_devotion.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_nikketa_immaculate_devotion")
AddNPC_HUMAN("#vj_gfl2_snpcs.Peri","npc_vj_gfl2_elmo_peri",{"weapon_vj_gfl2_mp5"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Peri_BuddingBunny","npc_vj_gfl2_elmo_peri",{"weapon_vj_gfl2_mp5"},vCatUnf, { Model = "models/gfl2/elmo/peri_budding_bunny.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_peri_budding_bunny")
AddNPC_HUMAN("#vj_gfl2_snpcs.Qiuhua","npc_vj_gfl2_elmo_qiuhua",{"weapon_vj_gfl2_hawk_type97"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Qiuhua_CompassionAndCare","npc_vj_gfl2_elmo_qiuhua",{"weapon_vj_gfl2_hawk_type97"},vCatUnf, { Model = "models/gfl2/elmo/qiuhua_compassion_and_care.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_qiuhua_compassion_and_care")
AddNPC_HUMAN("#vj_gfl2_snpcs.Qiuhua_AutumnBanquetChef","npc_vj_gfl2_elmo_qiuhua",{"weapon_vj_gfl2_hawk_type97"},vCatUnf, { Model = "models/gfl2/elmo/qiuhua_autumn_banquet_chef.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_qiuhua_autumn_banquet_chef")
AddNPC_HUMAN("#vj_gfl2_snpcs.Qiuhua_AutumnsBlazingBunny","npc_vj_gfl2_elmo_qiuhua",{"weapon_vj_gfl2_hawk_type97"},vCatUnf, { Model = "models/gfl2/elmo/qiuhua_autumns_blazing_bunny.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_qiuhua_autumns_blazing_bunny")
AddNPC_HUMAN("#vj_gfl2_snpcs.Springfield","npc_vj_gfl2_elmo_springfield",{"weapon_vj_gfl2_m1903"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Springfield_EnjoyTheFragrance","npc_vj_gfl2_elmo_springfield",{"weapon_vj_gfl2_m1903"},vCatUnf, { Model = "models/gfl2/elmo/springfield_enjoy_the_fragrance.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_springfield_enjoy_the_fragrance")
AddNPC_HUMAN("#vj_gfl2_snpcs.Springfield_QueenInRadiance","npc_vj_gfl2_elmo_springfield",{"weapon_vj_gfl2_m1903"},vCatUnf, { Model = "models/gfl2/elmo/springfield_queen_in_radiance.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_springfield_queen_in_radiance")
AddNPC_HUMAN("#vj_gfl2_snpcs.Yoohee","npc_vj_gfl2_elmo_yoohee",{"weapon_vj_gfl2_k2"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Yoohee_MiracleSweetheart","npc_vj_gfl2_elmo_yoohee",{"weapon_vj_gfl2_k2"},vCatUnf, { Model = "models/gfl2/elmo/yoohee_miracle_sweetheart.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_yoohee_miracle_sweetheart")
AddNPC_HUMAN("#vj_gfl2_snpcs.Balthilde","npc_vj_gfl2_elmo_balthilde",{"weapon_vj_gfl2_ls26"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Voymastina","npc_vj_gfl2_elmo_voymastina",{"weapon_vj_gfl2_ak15"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Voymastina_Erwin","npc_vj_gfl2_elmo_voymastina",{"weapon_vj_gfl2_ak15"},vCatUnf, { Model = "models/gfl2/elmo/voymastina_erwin.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_voymastina_erwin")
AddNPC_HUMAN("#vj_gfl2_snpcs.Voymastina_BRoboVoymarawiy","npc_vj_gfl2_elmo_voymastina",{"weapon_vj_gfl2_ak15"},vCatUnf, { Model = "models/gfl2/elmo/voymastina_b_robo_voymawari.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_voymastina_b_robo_voymarawiy")
AddNPC_HUMAN("#vj_gfl2_snpcs.Lewis","npc_vj_gfl2_elmo_lewis",{"weapon_vj_gfl2_lewis_gun"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Lewis_Sunscreen_Battle","npc_vj_gfl2_elmo_lewis",{"weapon_vj_gfl2_lewis_gun"},vCatUnf, { Model = "models/gfl2/elmo/lewis_sunscreen_battle.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_lewis_sunscreen_battle")
AddNPC_HUMAN("#vj_gfl2_snpcs.Helen","npc_vj_gfl2_elmo_helen",{"weapon_vj_gfl2_dp12"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Helen_StarlitWaltz","npc_vj_gfl2_elmo_helen",{"weapon_vj_gfl2_dp12"},vCatUnf, { Model = "models/gfl2/elmo/helen_starlit_waltz.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_helen_starlit_waltz")
AddNPC_HUMAN("#vj_gfl2_snpcs.Helen_NocturnalDesire","npc_vj_gfl2_elmo_helen",{"weapon_vj_gfl2_dp12"},vCatUnf, { Model = "models/gfl2/elmo/helen_nocturnal_desire.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_helen_nocturnal_desire")
AddNPC_HUMAN("#vj_gfl2_snpcs.Harpsy","npc_vj_gfl2_elmo_harpsy",{"weapon_vj_gfl2_tmp"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Loreley","npc_vj_gfl2_elmo_loreley",{"weapon_vj_gfl2_dsr50"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Loreley_TwilightWhisper","npc_vj_gfl2_elmo_loreley",{"weapon_vj_gfl2_dsr50"},vCatUnf, { Model = "models/gfl2/elmo/loreley_twilight_whisper.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_loreley_twilight_whisper")
AddNPC_HUMAN("#vj_gfl2_snpcs.Cheyanne","npc_vj_gfl2_elmo_cheyanne",{"weapon_vj_gfl2_m200"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Cheyanne_MaidenDebut","npc_vj_gfl2_elmo_cheyanne",{"weapon_vj_gfl2_m200"},vCatUnf, { Model = "models/gfl2/elmo/cheyanne_maiden_debut.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_cheyanne_maiden_debut")
AddNPC_HUMAN("#vj_gfl2_snpcs.Sakura","npc_vj_gfl2_elmo_sakura",{"weapon_vj_gfl2_type100"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Sakura_TaleOfTheButterflies","npc_vj_gfl2_elmo_sakura",{"weapon_vj_gfl2_type100"},vCatUnf, { Model = "models/gfl2/elmo/sakura_tale_of_the_butterflies.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_sakura_tale_of_the_butterflies")
AddNPC_HUMAN("#vj_gfl2_snpcs.Phaetusa","npc_vj_gfl2_elmo_phaetusa",{"weapon_vj_gfl2_cinderthorn"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Phaetusa_EternalNightGarden","npc_vj_gfl2_elmo_phaetusa",{"weapon_vj_gfl2_cinderthorn"},vCatUnf, { Model = {"models/gfl2/elmo/phaetusa_eternal_night_garden_p1.mdl","models/gfl2/elmo/phaetusa_eternal_night_garden_p2.mdl","models/gfl2/elmo/phaetusa_eternal_night_garden_p3.mdl"}, SubCategory = SubCategory}, "npc_vj_gfl2_elmo_phaetusa_eternal_night_garden")
AddNPC_HUMAN("#vj_gfl2_snpcs.Basti","npc_vj_gfl2_elmo_basti",{"weapon_vj_gfl2_mk23"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Basti_PeachSoda","npc_vj_gfl2_elmo_basti",{"weapon_vj_gfl2_mk23"},vCatUnf, { Model = "models/gfl2/elmo/basti_peach_soda.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_basti_peach_soda")
AddNPC_HUMAN("#vj_gfl2_snpcs.Liushih","npc_vj_gfl2_elmo_liushih",{"weapon_vj_gfl2_general_liu_rifle"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Liushih_BeautyInTheEast","npc_vj_gfl2_elmo_liushih",{"weapon_vj_gfl2_general_liu_rifle"},vCatUnf, { Model = "models/gfl2/elmo/liushih_beauty_in_the_east.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_liushih_beauty_in_the_east")
AddNPC_HUMAN("#vj_gfl2_snpcs.OTs-14","npc_vj_gfl2_elmo_ots14",{"weapon_vj_gfl2_ots14_3a"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.OTs-14_DestinedLoveReprised","npc_vj_gfl2_elmo_ots14",{"weapon_vj_gfl2_ots14_3a"},vCatUnf, { Model = "models/gfl2/elmo/ots14_destined_love_reprised.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_ots14_destined_love_reprised")
AddNPC_HUMAN("#vj_gfl2_snpcs.Soppo","npc_vj_gfl2_elmo_soppo",{"weapon_vj_gfl2_m4_sopmodii"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Soppo_RedlineRanger","npc_vj_gfl2_elmo_soppo",{"weapon_vj_gfl2_m4_sopmodii"},vCatUnf, { Model = "models/gfl2/elmo/soppo_redline_ranger.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_soppo_redline_ranger")
AddNPC_HUMAN("#vj_gfl2_snpcs.Mityl","npc_vj_gfl2_elmo_mityl",{"weapon_vj_gfl2_p90"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Mityl_SunsetMemories","npc_vj_gfl2_elmo_mityl",{"weapon_vj_gfl2_p90"},vCatUnf, { Model = "models/gfl2/elmo/mityl_sunset_memories.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_mityl_sunset_memories")
AddNPC_HUMAN("#vj_gfl2_snpcs.Welrod","npc_vj_gfl2_elmo_welrod",{"weapon_vj_gfl2_welrod_gun"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Welrod_WelwynMists","npc_vj_gfl2_elmo_welrod",{"weapon_vj_gfl2_welrod_gun"},vCatUnf, { Model = "models/gfl2/elmo/welrod_welwyn_mists.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_welrod_welwyn_mists")
AddNPC_HUMAN("#vj_gfl2_snpcs.Faelynn","npc_vj_gfl2_elmo_faelynn",{"weapon_vj_gfl2_g41"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Faelynn_SunkissedShimmer","npc_vj_gfl2_elmo_faelynn",{"weapon_vj_gfl2_g41"},vCatUnf, { Model = "models/gfl2/elmo/faelynn_sunkissed_shimmer.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_faelynn_sunkissed_shimmer")
AddNPC_HUMAN("#vj_gfl2_snpcs.Sextans","npc_vj_gfl2_elmo_sextans",{"weapon_vj_gfl2_night_serpent"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Sextans_NocteBewitchment","npc_vj_gfl2_elmo_sextans",{"weapon_vj_gfl2_night_serpent"},vCatUnf, { Model = "models/gfl2/elmo/sextans_nocte_bewitchment.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_sextans_nocte_bewitchment")
AddNPC_HUMAN("#vj_gfl2_snpcs.Asteria","npc_vj_gfl2_elmo_asteria",{"weapon_vj_gfl2_st_ar15"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Asteria_AdAstra","npc_vj_gfl2_elmo_asteria",{"weapon_vj_gfl2_st_ar15"},vCatUnf, { Model = "models/gfl2/elmo/asteria_ad_astra.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_asteria_ad_astra")
AddNPC_HUMAN("#vj_gfl2_snpcs.Koleda","npc_vj_gfl2_elmo_koleda",{"weapon_vj_gfl2_ak12"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Koleda_AgeOfSpooms","npc_vj_gfl2_elmo_koleda",{"weapon_vj_gfl2_ak12"},vCatUnf, { Model = "models/gfl2/elmo/koleda_age_of_spooms.mdl", SubCategory = SubCategory}, "npc_vj_gfl2_elmo_koleda_age_of_spooms")

SubCategory = "GFL2.Category.URNC"
AddNPC_HUMAN("#vj_gfl2_snpcs.Arges","npc_vj_gfl2_urnc_arges",{"weapon_vj_gfl2_arges_smg"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Brontes","npc_vj_gfl2_urnc_brontes",{"weapon_vj_gfl2_brontes_shotgun"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Jord","npc_vj_gfl2_urnc_jord",{"weapon_vj_gfl2_jord_flamethrower"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Steropes","npc_vj_gfl2_urnc_steropes",{"weapon_vj_gfl2_steropes_rifle"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Surtr","npc_vj_gfl2_urnc_surtr",{"weapon_vj_gfl2_surtr_weapon1","weapon_vj_gfl2_surtr_weapon2"},vCatUnf, { SubCategory = SubCategory})
AddNPC_HUMAN("#vj_gfl2_snpcs.Scout_Vanguard","npc_vj_gfl2_urnc_scout_vanguard",{"weapon_vj_flaregun"},vCatUnf, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Typhon", "npc_vj_gfl2_urnc_typhon",vCatUnf, { SubCategory = SubCategory})
--AddNPC_HUMAN("#vj_gfl2_snpcs.Sextans","npc_vj_gfl2_sextans",{"weapon_vj_gfl2_sextans_revolver","weapon_vj_gfl2_sextans_flintlock"},vCatUnf)
--AddNPC_HUMAN("#vj_gfl2_snpcs.Sextans_Paradeus","npc_vj_gfl2_sextans_paradeus",{"weapon_vj_gfl2_sextans_paradeus_cannon"},vCatUnf)

AddNPC_HUMAN("#vj_gfl2_snpcs.Varjager_Soldier","npc_vj_gfl2_varjager_soldier",{"weapon_vj_gfl2_varjager_ak101","weapon_vj_gfl2_varjager_ak74","weapon_vj_gfl2_varjager_akm_plam"},vCat)
AddNPC_HUMAN("#vj_gfl2_snpcs.Varjager_Medic","npc_vj_gfl2_varjager_medic",{"weapon_vj_glock17","weapon_vj_gfl2_varjager_aks74u","weapon_vj_gfl2_varjager_akmsu"},vCat)
AddNPC_HUMAN("#vj_gfl2_snpcs.Varjager_Warrior","npc_vj_gfl2_varjager_warrior",{"weapon_vj_gfl2_varjager_axe","weapon_vj_gfl2_varjager_mpl40","weapon_vj_gfl2_varjager_taiga"},vCat)
AddNPC_HUMAN("#vj_gfl2_snpcs.Varjager_Sniper","npc_vj_gfl2_varjager_sniper",{"weapon_vj_gfl2_varjager_mosin"},vCat)
AddNPC_HUMAN("#vj_gfl2_snpcs.Varjager_Heavy","npc_vj_gfl2_varjager_heavy",{"weapon_vj_rpg","weapon_vj_spas12","weapon_vj_gfl2_varjager_akm_drum","weapon_vj_gfl2_varjager_rpd"},vCat)

SubCategory = "GFL2.Category.PMC"
AddNPC("#vj_gfl2_snpcs.Golyat","npc_vj_gfl2_pmc_golyat_base",vCat, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Golyat_Electric","npc_vj_gfl2_pmc_golyat_electric",vCatUnf, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Golyat_Red","npc_vj_gfl2_pmc_golyat_red",vCat, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Golyat_Football","npc_vj_gfl2_pmc_golyat_football",vCat, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Golyat_Fire","npc_vj_gfl2_pmc_golyat_fire",vCatUnf, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Golyat_Ice","npc_vj_gfl2_pmc_golyat_ice",vCatUnf, { SubCategory = SubCategory})
AddNPC("#vj_gfl2_snpcs.Deichgraf", "npc_vj_gfl2_pmc_deichgraf",vCatUnf, { SubCategory = SubCategory})

SubCategory = "GFL2.Category.Paradeus"
AddNPC_HUMAN("#vj_gfl2_snpcs.Isomer","npc_vj_gfl2_paradeus_isomer",{"weapon_vj_gfl2_isomer_rifle"},vCatUnf, { SubCategory = SubCategory})

AddNPC("#vj_gfl2_snpcs.Blusphere", "npc_vj_gfl2_blusphere",vCatUnf)
AddNPC_HUMAN("#vj_gfl2_snpcs.Unknown_Groza","npc_vj_gfl2_unknown_groza",{"weapon_vj_gfl2_unknown_groza_weapon"},vCatUnf)

-- Weapons
VJ.AddNPCWeapon("#weapon_vj_gfl2_om50", "weapon_vj_gfl2_om50", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ak_alfa", "weapon_vj_gfl2_ak_alfa", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_mp7", "weapon_vj_gfl2_mp7", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ots14", "weapon_vj_gfl2_ots14", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_m1895_revolver", "weapon_vj_gfl2_m1895_revolver", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_pkp_sp", "weapon_vj_gfl2_pkp_sp", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_qbz191", "weapon_vj_gfl2_qbz191", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_spas12", "weapon_vj_gfl2_spas12", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_vepr_12", "weapon_vj_gfl2_vepr_12", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_g11", "weapon_vj_gfl2_g11", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_taurus_curve", "weapon_vj_gfl2_taurus_curve", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_kriss_vector", "weapon_vj_gfl2_kriss_vector", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ump9", "weapon_vj_gfl2_ump9", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ump40", "weapon_vj_gfl2_ump40", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ump45", "weapon_vj_gfl2_ump45", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_kp31", "weapon_vj_gfl2_kp31", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_qbz97", "weapon_vj_gfl2_qbz97", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_hk416", "weapon_vj_gfl2_hk416", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_hk416_skin", "weapon_vj_gfl2_hk416_skin", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_csls06", "weapon_vj_gfl2_csls06", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_qbz95", "weapon_vj_gfl2_qbz95", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_aps", "weapon_vj_gfl2_aps", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_cz75", "weapon_vj_gfl2_cz75", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_wa2000", "weapon_vj_gfl2_wa2000", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_xcr", "weapon_vj_gfl2_xcr", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_k2", "weapon_vj_gfl2_k2", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_vsk94", "weapon_vj_gfl2_vsk94", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ro635", "weapon_vj_gfl2_ro635", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ppsh41", "weapon_vj_gfl2_ppsh41", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_mp5", "weapon_vj_gfl2_mp5", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_m1903", "weapon_vj_gfl2_m1903", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_m1891", "weapon_vj_gfl2_m1891", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_m1_super90", "weapon_vj_gfl2_m1_super90", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ksvk", "weapon_vj_gfl2_ksvk", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_hawk_type97", "weapon_vj_gfl2_hawk_type97", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_galil_arm", "weapon_vj_gfl2_galil_arm", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_g36k", "weapon_vj_gfl2_g36k", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_g36", "weapon_vj_gfl2_g36", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_pa15", "weapon_vj_gfl2_pa15", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_aa12", "weapon_vj_gfl2_aa12", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_an94", "weapon_vj_gfl2_an94", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ak15", "weapon_vj_gfl2_ak15", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ls26", "weapon_vj_gfl2_ls26", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_lewis_gun", "weapon_vj_gfl2_lewis_gun", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_dp12", "weapon_vj_gfl2_dp12", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_blade", "weapon_vj_gfl2_blade", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_feathered_edge", "weapon_vj_gfl2_feathered_edge", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_g28", "weapon_vj_gfl2_g28", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_type100", "weapon_vj_gfl2_type100", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_m200", "weapon_vj_gfl2_m200", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_tmp", "weapon_vj_gfl2_tmp", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_dsr50", "weapon_vj_gfl2_dsr50", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_cinderthorn", "weapon_vj_gfl2_cinderthorn", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_mk23", "weapon_vj_gfl2_mk23", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_general_liu_rifle", "weapon_vj_gfl2_general_liu_rifle", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ots14_3a", "weapon_vj_gfl2_ots14_3a", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_m4_sopmodii", "weapon_vj_gfl2_m4_sopmodii", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_p90", "weapon_vj_gfl2_p90", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_welrod_gun", "weapon_vj_weapon_vj_gfl2_welrod_gun", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_g41", "weapon_vj_gfl2_g41", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_night_serpent", "weapon_vj_gfl2_night_serpent", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_st_ar15", "weapon_vj_gfl2_st_ar15", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_ak12", "weapon_vj_gfl2_ak12", vCat)

VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_plasma_cannon", "weapon_vj_gfl2_sextans_paradeus_cannon", vCat)
VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_pulse_rifle", "weapon_vj_gfl2_unknown_groza_weapon", vCat)
VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_pulse_smg", "weapon_vj_gfl2_arges_smg", vCat)
VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_pulse_shotgun", "weapon_vj_gfl2_brontes_shotgun", vCat)
VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_pulse_rifle", "weapon_vj_gfl2_steropes_rifle", vCat)
VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_pulse_rifle", "weapon_vj_gfl2_surtr_weapon1", vCat)
VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_pulse_shotgun", "weapon_vj_gfl2_surtr_weapon2", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_jord_flamethrower", "weapon_vj_gfl2_jord_flamethrower", vCat)
VJ.AddNPCWeapon("#weapon_vj_gfl2_isomer_rifle","weapon_vj_gfl2_isomer_rifle", vCat)

VJ.AddNPCWeapon("AK-101", "weapon_vj_gfl2_varjager_ak101", vCat)
VJ.AddNPCWeapon("AK-74", "weapon_vj_gfl2_varjager_ak74", vCat)
VJ.AddNPCWeapon("AKM (Drum)", "weapon_vj_gfl2_varjager_akm_drum", vCat)
VJ.AddNPCWeapon("AKM (Plam)", "weapon_vj_gfl2_varjager_akm_plam", vCat)
VJ.AddNPCWeapon("AKM-SU", "weapon_vj_gfl2_varjager_akmsu", vCat)
VJ.AddNPCWeapon("RPD", "weapon_vj_gfl2_varjager_rpd", vCat)
VJ.AddNPCWeapon("AKS-74U", "weapon_vj_gfl2_varjager_aks74u", vCat)
VJ.AddNPCWeapon("Mosin", "weapon_vj_gfl2_varjager_mosin", vCat)
VJ.AddNPCWeapon("Axe", "weapon_vj_gfl2_varjager_axe", vCat)
VJ.AddNPCWeapon("MPL40", "weapon_vj_gfl2_varjager_mpl40", vCat)
VJ.AddNPCWeapon("Taiga", "weapon_vj_gfl2_varjager_taiga", vCat)

VJ.AddNPCWeapon("#vj_gfl2_snpcs.weapon_klukai_axe", "weapon_vj_gfl2_klukai_axe", vCat)

VJ.AddEntity("#vj_gfl2_items.Colphne_Healthkit", "sent_gfl2_colphne_healthkit", "IBRS", false, 0, true, vCat)
VJ.AddEntity("#vj_gfl2_items.Colphne_Syringe", "sent_gfl2_colphne_syringe", "IBRS", false, 0, true, vCat)
VJ.AddEntity("#vj_gfl2_items.Colphne_Bandage", "sent_gfl2_colphne_bandage", "IBRS", false, 0, true, vCat)
if (file.Exists( "entities/sent_gfl2_musicbox.lua", "LUA" )) then
	VJ.AddEntity("#vj_gfl2_ents.Music_Box", "sent_gfl2_musicbox", "IBRS", false, 0, true, vCat)
end

-- Precache Models --
-- Grenade Models
util.PrecacheModel("models/prop/gfl2_cheeta_lollipop_grenade.mdl")
util.PrecacheModel("models/prop/gfl2_peritya_grenade.mdl")
util.PrecacheModel("models/prop/gfl2_vector_incendiary_grenade.mdl")

-- Misc Models
util.PrecacheModel("models/prop/gfl2_cheeta_lollipop_1.mdl")
util.PrecacheModel("models/prop/gfl2_cheeta_lollipop_2.mdl")
util.PrecacheModel("models/prop/gfl2_cheeta_lollipop_3.mdl")
util.PrecacheModel("models/prop/gfl2_colphne_bandage.mdl")
util.PrecacheModel("models/prop/gfl2_colphne_medkit.mdl")
util.PrecacheModel("models/prop/gfl2_colphne_syringe.mdl")
util.PrecacheModel("models/prop/gfl2_mechty_energy_drink.mdl")

-- ConVars --
VJ.AddConVar("vj_gfl2_varjager_h",250)
VJ.AddConVar("vj_gfl2_varjager_d",25)

-- AR
VJ.AddConVar("vj_gfl2_tololo_h",300)
VJ.AddConVar("vj_gfl2_tololo_d",60)
VJ.AddConVar("vj_gfl2_groza_h",300)
VJ.AddConVar("vj_gfl2_groza_d",70)
VJ.AddConVar("vj_gfl2_qiongjiu_h",300)
VJ.AddConVar("vj_gfl2_qiongjiu_d",60)
VJ.AddConVar("vj_gfl2_mechty_h",450)
VJ.AddConVar("vj_gfl2_mechty_d",20)
VJ.AddConVar("vj_gfl2_jiangyu_h",250)
VJ.AddConVar("vj_gfl2_jiangyu_d",50)
VJ.AddConVar("vj_gfl2_klukai_h",300)
VJ.AddConVar("vj_gfl2_klukai_d",60)
VJ.AddConVar("vj_gfl2_daiyan_h",300)
VJ.AddConVar("vj_gfl2_daiyan_d",80)
VJ.AddConVar("vj_gfl2_sharkry_h",225)
VJ.AddConVar("vj_gfl2_sharkry_d",25)
VJ.AddConVar("vj_gfl2_centaureissi_h",300)
VJ.AddConVar("vj_gfl2_centaureissi_d",30)
VJ.AddConVar("vj_gfl2_andoris_h",250)
VJ.AddConVar("vj_gfl2_andoris_d",25)
VJ.AddConVar("vj_gfl2_alva_h",375)
VJ.AddConVar("vj_gfl2_alva_d",35)
VJ.AddConVar("vj_gfl2_belka_h",225)
VJ.AddConVar("vj_gfl2_belka_d",25)
VJ.AddConVar("vj_gfl2_yoohee_h",425)
VJ.AddConVar("vj_gfl2_yoohee_d",50)
VJ.AddConVar("vj_gfl2_voymastina_h",550)
VJ.AddConVar("vj_gfl2_voymastina_d",150)
VJ.AddConVar("vj_gfl2_isomer_h",300)
VJ.AddConVar("vj_gfl2_isomer_d",25)
VJ.AddConVar("vj_gfl2_ots14_h",300)
VJ.AddConVar("vj_gfl2_ots14_d",70)
VJ.AddConVar("vj_gfl2_soppo_h",300)
VJ.AddConVar("vj_gfl2_soppo_d",70)
VJ.AddConVar("vj_gfl2_faelynn_h",300)
VJ.AddConVar("vj_gfl2_faelynn_d",70)
VJ.AddConVar("vj_gfl2_asteria_h",350)
VJ.AddConVar("vj_gfl2_asteria_d",75)
VJ.AddConVar("vj_gfl2_koleda_h",250)
VJ.AddConVar("vj_gfl2_koleda_d",50)

-- SMG
VJ.AddConVar("vj_gfl2_cheeta_h",250)
VJ.AddConVar("vj_gfl2_cheeta_d",50)
VJ.AddConVar("vj_gfl2_suomi_h",400)
VJ.AddConVar("vj_gfl2_suomi_d",20)
VJ.AddConVar("vj_gfl2_vector_h",300)
VJ.AddConVar("vj_gfl2_vector_d",60)
VJ.AddConVar("vj_gfl2_lenna_h",300)
VJ.AddConVar("vj_gfl2_lenna_d",60)
VJ.AddConVar("vj_gfl2_lainie_h",325)
VJ.AddConVar("vj_gfl2_lainie_d",70)
VJ.AddConVar("vj_gfl2_leva_h",350)
VJ.AddConVar("vj_gfl2_leva_d",80)
VJ.AddConVar("vj_gfl2_zhaohui_h",350)
VJ.AddConVar("vj_gfl2_zhaohui_d",40)
VJ.AddConVar("vj_gfl2_robella_h",275)
VJ.AddConVar("vj_gfl2_robella_d",25)
VJ.AddConVar("vj_gfl2_papasha_h",250)
VJ.AddConVar("vj_gfl2_papasha_d",50)
VJ.AddConVar("vj_gfl2_peri_h",275)
VJ.AddConVar("vj_gfl2_peri_d",30)
VJ.AddConVar("vj_gfl2_harpsy_h",250)
VJ.AddConVar("vj_gfl2_harpsy_d",30)
VJ.AddConVar("vj_gfl2_sakura_h",225)
VJ.AddConVar("vj_gfl2_sakura_d",25)
VJ.AddConVar("vj_gfl2_mityl_h",350)
VJ.AddConVar("vj_gfl2_mityl_d",40)

-- RF
VJ.AddConVar("vj_gfl2_nemesis_h",200)
VJ.AddConVar("vj_gfl2_nemesis_d",40)
VJ.AddConVar("vj_gfl2_dushevnaya_h",225)
VJ.AddConVar("vj_gfl2_dushevnaya_d",45)
VJ.AddConVar("vj_gfl2_macqiato_h",275)
VJ.AddConVar("vj_gfl2_macqiato_d",35)
VJ.AddConVar("vj_gfl2_mosin_nagant_h",250)
VJ.AddConVar("vj_gfl2_mosin_nagant_d",30)
VJ.AddConVar("vj_gfl2_nikketa_h",225)
VJ.AddConVar("vj_gfl2_nikketa_d",35)
VJ.AddConVar("vj_gfl2_springfield_h",300)
VJ.AddConVar("vj_gfl2_springfield_d",25)
VJ.AddConVar("vj_gfl2_loreley_h",250)
VJ.AddConVar("vj_gfl2_loreley_d",25)
VJ.AddConVar("vj_gfl2_cheyanne_h",300)
VJ.AddConVar("vj_gfl2_cheyanne_d",40)
VJ.AddConVar("vj_gfl2_liushih_h",300)
VJ.AddConVar("vj_gfl2_liushih_d",20)
VJ.AddConVar("vj_gfl2_nemesis_gnosis_h",250)
VJ.AddConVar("vj_gfl2_nemesis_gnosis_d",50)

-- SG
VJ.AddConVar("vj_gfl2_sabrina_h",350)
VJ.AddConVar("vj_gfl2_sabrina_d",40)
VJ.AddConVar("vj_gfl2_vepley_h",300)
VJ.AddConVar("vj_gfl2_vepley_d",75)
VJ.AddConVar("vj_gfl2_lind_h",200)
VJ.AddConVar("vj_gfl2_lind_d",25)
VJ.AddConVar("vj_gfl2_lotta_h",350)
VJ.AddConVar("vj_gfl2_lotta_d",70)
VJ.AddConVar("vj_gfl2_qiuhua_h",375)
VJ.AddConVar("vj_gfl2_qiuhua_d",90)
VJ.AddConVar("vj_gfl2_helen_h",400)
VJ.AddConVar("vj_gfl2_helen_d",50)

-- MG
VJ.AddConVar("vj_gfl2_peritya_h",500)
VJ.AddConVar("vj_gfl2_peritya_d",25)
VJ.AddConVar("vj_gfl2_littara_h",300)
VJ.AddConVar("vj_gfl2_littara_d",50)
VJ.AddConVar("vj_gfl2_balthilde_h",450)
VJ.AddConVar("vj_gfl2_balthilde_d",50)
VJ.AddConVar("vj_gfl2_lewis_h",350)
VJ.AddConVar("vj_gfl2_lewis_d",25)

-- HG
VJ.AddConVar("vj_gfl2_nagant_h",250)
VJ.AddConVar("vj_gfl2_nagant_d",25)
VJ.AddConVar("vj_gfl2_colphne_h",200)
VJ.AddConVar("vj_gfl2_colphne_d",15)
VJ.AddConVar("vj_gfl2_ksenia_h",250)
VJ.AddConVar("vj_gfl2_ksenia_d",25)
VJ.AddConVar("vj_gfl2_faye_h",275)
VJ.AddConVar("vj_gfl2_faye_d",30)
VJ.AddConVar("vj_gfl2_florence_h",225)
VJ.AddConVar("vj_gfl2_florence_d",15)
VJ.AddConVar("vj_gfl2_basti_h",250)
VJ.AddConVar("vj_gfl2_basti_d",20)
VJ.AddConVar("vj_gfl2_welrod_h",300)
VJ.AddConVar("vj_gfl2_welrod_d",10)

-- Melee
VJ.AddConVar("vj_gfl2_charolic_h",350)
VJ.AddConVar("vj_gfl2_charolic_d",75)
VJ.AddConVar("vj_gfl2_ullrid_h",400)
VJ.AddConVar("vj_gfl2_ullrid_d",100)
VJ.AddConVar("vj_gfl2_phaetusa_h",375)
VJ.AddConVar("vj_gfl2_phaetusa_d",75)
VJ.AddConVar("vj_gfl2_sextans_h",300)
VJ.AddConVar("vj_gfl2_sextans_d",125)

-- Others
VJ.AddConVar("vj_gfl2_unknown_groza_h",1250)
VJ.AddConVar("vj_gfl2_unknown_groza_d",250)
--VJ.AddConVar("vj_gfl2_sextans_h",1500)
--VJ.AddConVar("vj_gfl2_sextans_d",100)
--VJ.AddConVar("vj_gfl2_sextans_paradeus_h",3000)
--VJ.AddConVar("vj_gfl2_sextans_paradeus_d",200)

VJ.AddConVar("vj_gfl2_scout_vanguard_h",250)
VJ.AddConVar("vj_gfl2_scout_vanguard_d",50)

VJ.AddConVar("vj_gfl2_arges_h",750)
VJ.AddConVar("vj_gfl2_arges_d",150)
VJ.AddConVar("vj_gfl2_brontes_h",750)
VJ.AddConVar("vj_gfl2_brontes_d",150)
VJ.AddConVar("vj_gfl2_steropes_h",750)
VJ.AddConVar("vj_gfl2_steropes_d",150)
VJ.AddConVar("vj_gfl2_surtr_h",750)
VJ.AddConVar("vj_gfl2_surtr_d",150)
VJ.AddConVar("vj_gfl2_jord_h",750)
VJ.AddConVar("vj_gfl2_jord_d",150)

-- Weapons
-- AR
VJ.AddConVar("vj_gfl2_ak_alfa_d",40)
VJ.AddConVar("vj_gfl2_ots14_d",60)
VJ.AddConVar("vj_gfl2_qbz191_d",50)
VJ.AddConVar("vj_gfl2_g11_d",25)
VJ.AddConVar("vj_gfl2_qbz97_d",40)
VJ.AddConVar("vj_gfl2_hk416_d",45)
VJ.AddConVar("vj_gfl2_qbz95_d",55)
VJ.AddConVar("vj_gfl2_xcr_d",40)
VJ.AddConVar("vj_gfl2_g36_d",30)
VJ.AddConVar("vj_gfl2_an94_d",40)
VJ.AddConVar("vj_gfl2_g28_d",75)
VJ.AddConVar("vj_gfl2_g36k_d",30)
VJ.AddConVar("vj_gfl2_k2_d",35)
VJ.AddConVar("vj_gfl2_ak15_d",65)
VJ.AddConVar("vj_gfl2_unknown_groza_weapon_d",75)
VJ.AddConVar("vj_gfl2_isomer_rifle_d",25)
VJ.AddConVar("vj_gfl2_ots14_3a_d",55)
VJ.AddConVar("vj_gfl2_m4_sopmodii_d",40)
VJ.AddConVar("vj_gfl2_g41_d",40)
VJ.AddConVar("vj_gfl2_st_ar15_d",35)
VJ.AddConVar("vj_gfl2_ak12_d",35)

-- RF
VJ.AddConVar("vj_gfl2_om50_d",150)
VJ.AddConVar("vj_gfl2_wa2000_d",125)
VJ.AddConVar("vj_gfl2_ksvk_d",250)
VJ.AddConVar("vj_gfl2_vsk94_d",80)
VJ.AddConVar("vj_gfl2_m1891_d",160)
VJ.AddConVar("vj_gfl2_m1903_d",180)
VJ.AddConVar("vj_gfl2_dsr50_d",450)
VJ.AddConVar("vj_gfl2_m200_d",300)
VJ.AddConVar("vj_gfl2_general_liu_rifle_d",150)

-- SMG
VJ.AddConVar("vj_gfl2_mp7_d",25)
VJ.AddConVar("vj_gfl2_kriss_vector_d",30)
VJ.AddConVar("vj_gfl2_ump9_d",30)
VJ.AddConVar("vj_gfl2_ump40_d",35)
VJ.AddConVar("vj_gfl2_ump45_d",40)
VJ.AddConVar("vj_gfl2_kp31_d",25)
VJ.AddConVar("vj_gfl2_csls06_d",30)
VJ.AddConVar("vj_gfl2_mp5_d",30)
VJ.AddConVar("vj_gfl2_ppsh41_d",25)
VJ.AddConVar("vj_gfl2_ro635_d",40)
VJ.AddConVar("vj_gfl2_tmp_d",30)
VJ.AddConVar("vj_gfl2_type100_d",25)
VJ.AddConVar("vj_gfl2_p90_d",30)

-- SG
VJ.AddConVar("vj_gfl2_spas12_d",40)
VJ.AddConVar("vj_gfl2_vepr_12_d",25)
VJ.AddConVar("vj_gfl2_aa12_d",35)
VJ.AddConVar("vj_gfl2_hawk_type97_d",45)
VJ.AddConVar("vj_gfl2_m1_super90_d",40)
VJ.AddConVar("vj_gfl2_dp12_d",30)

-- HG
VJ.AddConVar("vj_gfl2_m1895_revolver_d",75)
VJ.AddConVar("vj_gfl2_taurus_curve_d",15)
VJ.AddConVar("vj_gfl2_aps_d",15)
VJ.AddConVar("vj_gfl2_cz75_d",20)
VJ.AddConVar("vj_gfl2_pa15_d",15)
VJ.AddConVar("vj_gfl2_mk23_d",70)
VJ.AddConVar("vj_gfl2_welrod_gun_d",70)

-- MG
VJ.AddConVar("vj_gfl2_galil_arm_d",40)
VJ.AddConVar("vj_gfl2_ls26_d",50)
VJ.AddConVar("vj_gfl2_pkp_sp_d",75)
VJ.AddConVar("vj_gfl2_lewis_gun_d",35)

-- Other
VJ.AddConVar("vj_gfl2_sextans_paradeus_cannon_d",250)

VJ.AddConVar("vj_gfl2_arges_smg_d",35)
VJ.AddConVar("vj_gfl2_steropes_rifle_d",250)
VJ.AddConVar("vj_gfl2_brontes_shotgun_d",20)
VJ.AddConVar("vj_gfl2_surtr_weapon1_d",45)
VJ.AddConVar("vj_gfl2_surtr_weapon2_d",15)

-- Menu --
local AddConvars = {}
AddConvars["vj_gfl2_drop_magazines"] = 1 -- Drop magazines?
AddConvars["vj_gfl2_magazineremovetime"] = 15 -- Magazine remove time.
AddConvars["vj_gfl2_death_expressions"] = 1 -- Death expressions?
AddConvars["vj_gfl2_death_fingerpose"] = 1 -- Death finger pose?
AddConvars["vj_gfl2_npc_random_bodygroups"] = 1 -- Random bodygroup for SNPCs?
AddConvars["vj_gfl2_npc_shield_multipler"] = 1 -- Shield multipler.
AddConvars["vj_gfl2_npc_shield_radius_multipler"] = 1 -- Shield radius multipler.
AddConvars["vj_gfl2_npc_shield"] = 1 -- Enable shield.
AddConvars["vj_gfl2_npc_shield_ricochet"] = 1 -- Shield can ricochet bullets.
AddConvars["vj_gfl2_npc_shield_ricochet_chance"] = 10 -- Shield ricochet chance.
AddConvars["vj_gfl2_npc_shield_ricochet_damage_scale"] = 0.25 -- Shield ricochet bullets damage scale.
AddConvars["vj_gfl2_npc_shield_exceed_maxhealth"] = 0 -- Shield can exceed max health.
AddConvars["vj_gfl2_npc_element_electric_enabled"] = 1 -- Enable electric effects.
AddConvars["vj_gfl2_npc_element_electric_damage_multipler"] = 1 -- Electric damage multipler.
AddConvars["vj_gfl2_npc_element_electric_radius_multipler"] = 1 -- Electric radius multipler.
AddConvars["vj_gfl2_npc_element_freezing_enabled"] = 1 -- Enable freezing effects.
AddConvars["vj_gfl2_npc_element_freezing_radius_multipler"] = 1 -- Freezing radius multipler.
AddConvars["vj_gfl2_npc_element_fire_enabled"] = 1 -- Enable fire effects.
AddConvars["vj_gfl2_npc_element_acid_enabled"] = 1 -- Enable acid effects.
AddConvars["vj_gfl2_npc_element_acid_time_multipler"] = 1 -- Acid time multipler.
AddConvars["vj_gfl2_npc_element_acid_damage_multipler"] = 0.1 -- Acid damage multipler.
AddConvars["vj_gfl2_npc_element_water_enabled"] = 1 -- Enable water effects.
AddConvars["vj_gfl2_npc_element_water_hp_reduce_rate"] = 0.01 -- Enable water effects.
AddConvars["vj_gfl2_infinite_ammo"] = 0 -- Infinite ammo.
AddConvars["vj_gfl2_bullet_damage_multipler"] = 1 -- Bullet multiplier.
AddConvars["vj_gfl2_speed_modifier"] = 1 -- Speed modifier.
AddConvars["vj_gfl2_animation_speed_modifier"] = 1 -- Animation modifier.
AddConvars["vj_gfl2_npc_find_cover_on_reload"] = 1 -- Find cover on reload.
AddConvars["vj_gfl2_npc_use_pose_parameter_movement"] = 0 -- Use pose parameter movement.
AddConvars["vj_gfl2_npc_charolic_ignite_target"] = 1 -- Charolic ignite targets.
AddConvars["vj_gfl2_npc_leva_hacking"] = 1 -- Leva hacking.
AddConvars["vj_gfl2_npc_golyat_damage_friendly"] = 1 -- Golyat deals damage to all NPCs.
AddConvars["vj_gfl2_npc_deichgraf_missile_count"] = 6 -- How many missiles to launch in a roll.
AddConvars["vj_gfl2_npc_voice_language"] = "jp" -- Voice language.
AddConvars["vj_gfl2_npc_drop_weapon_on_death"] = 0 -- Drop weapon on death.
AddConvars["vj_gfl2_npc_drop_item_on_death"] = 0 -- Drop weapon on death.
AddConvars["vj_gfl2_npc_mechty_default_powerup"] = 0 -- Drop weapon on death.

for k, v in pairs(AddConvars) do
	if !ConVarExists( k ) then CreateConVar( k, v, {FCVAR_ARCHIVE} ) end
end

VJ.AddClientConVar("vj_gfl2_draw_shield", 1, "Draw Shield.")
VJ.AddClientConVar("vj_gfl2_attachment_draw_laser", 1, "Draw Laser.")
VJ.AddClientConVar("vj_gfl2_draw_bullets", 1, "Draw Bullets.")

if CLIENT then
	hook.Add( "PopulateToolMenu", "VJ_ADDTOMENU_GFL2", function()
		spawnmenu.AddToolMenuOption( "DrVrej", "SNPC Configures", "Girls' Frontline 2: Exilium", "#vj_gfl2_snpcs.settings.Title", "", "", function(Panel) 
			if game.SinglePlayer() or LocalPlayer():IsAdmin() then
				Panel:Help("#vjbase.menu.general.admin.only")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.DropMagazines", "vj_gfl2_drop_magazines")
				Panel:ControlHelp("#vj_gfl2_snpcs.settings.DropMagazines.Desc")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.MagazineRemoveTimer", "vj_gfl2_magazineremovetime", 5, 60, 0)
				Panel:ControlHelp("#vj_gfl2_snpcs.settings.MagazineRemoveTimer.Desc")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.DropWeapon", "vj_gfl2_npc_drop_weapon_on_death")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.DropItem", "vj_gfl2_npc_drop_item_on_death")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.DeathExpressions", "vj_gfl2_death_expressions")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.DeathFingerPose", "vj_gfl2_death_fingerpose")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_RandomBodygroups", "vj_gfl2_npc_random_bodygroups")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.InfiniteAmmo", "vj_gfl2_infinite_ammo")
				--Panel:NumSlider("#vj_gfl2_snpcs.settings.BulletDamageMultipler", "vj_gfl2_bullet_damage_multipler", 0, 1, 2)
				Panel:CheckBox("#vj_gfl2_snpcs.settings.FindCoverOnReload", "vj_gfl2_npc_find_cover_on_reload")
				--Panel:CheckBox("#vj_gfl2_snpcs.settings.UsePoseParameterMovement", "vj_gfl2_npc_use_pose_parameter_movement")
				Panel:Help("#vj_gfl2_snpcs.settings.NPC_Shield.Title")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Shield", "vj_gfl2_npc_shield")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Shield_ExceedMaxHealth", "vj_gfl2_npc_shield_exceed_maxhealth")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_ShieldMultipler", "vj_gfl2_npc_shield_multipler", 0, 5, 2)
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_ShieldRadiusMultipler", "vj_gfl2_npc_shield_radius_multipler", 0, 5, 2)
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Shield_RicochetBullets", "vj_gfl2_npc_shield_ricochet")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Shield_RicochetBullets_Chance", "vj_gfl2_npc_shield_ricochet_chance", 0, 100, 0)
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Shield_RicochetBullets_DamageScale", "vj_gfl2_npc_shield_ricochet_damage_scale", 0, 5, 2)
				Panel:Help("#vj_gfl2_snpcs.settings.NPC_Element.Title")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Element.ElectricEnabled", "vj_gfl2_npc_element_electric_enabled")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Element.ElectricDamageMultipler", "vj_gfl2_npc_element_electric_damage_multipler", 0, 5, 2)
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Element.ElectricRadiusMultipler", "vj_gfl2_npc_element_electric_radius_multipler", 0, 5, 2)
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Element.FreezingEnabled", "vj_gfl2_npc_element_freezing_enabled")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Element.FreezingRadiusMultipler", "vj_gfl2_npc_element_freezing_radius_multipler", 0, 5, 2)
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Element.FireEnabled", "vj_gfl2_npc_element_fire_enabled")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Element.AcidEnabled", "vj_gfl2_npc_element_acid_enabled")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Element.AcidDamageMultipler", "vj_gfl2_npc_element_acid_damage_multipler", 0, 1, 2)
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Element.AcidTimeMultipler", "vj_gfl2_npc_element_acid_time_multipler", 0, 5, 0)
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Element.WaterEnabled", "vj_gfl2_npc_element_water_enabled")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Element.WaterHP_ReduceRate", "vj_gfl2_npc_element_water_hp_reduce_rate", 0, 1, 2)
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_SpeedModifier", "vj_gfl2_speed_modifier")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_AnimationSpeedModifier", "vj_gfl2_animation_speed_modifier")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Leva_Hacking", "vj_gfl2_npc_leva_hacking")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Mechty_Default_Powerup", "vj_gfl2_npc_mechty_default_powerup")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Charolic_Ignite_Target", "vj_gfl2_npc_charolic_ignite_target")
				Panel:CheckBox("#vj_gfl2_snpcs.settings.NPC_Golyat_Damage_Friendly", "vj_gfl2_npc_golyat_damage_friendly")
				Panel:NumSlider("#vj_gfl2_snpcs.settings.NPC_Deichgraf.Missile_Count", "vj_gfl2_npc_deichgraf_missile_count", 1, 12, 0)
				local GFL2_VOICE_LANGUAGE = Panel:ComboBox("#vj_gfl2_snpcs.settings.NPC_VoiceLanguage", "vj_gfl2_npc_voice_language")
				--GFL2_VOICE_LANGUAGE:AddChoice("English", "en", false, "flags16/us.png")
				--GFL2_VOICE_LANGUAGE:AddChoice("简体中文", "cn", false, "flags16/cn.png")
				GFL2_VOICE_LANGUAGE:AddChoice("日本語", "jp", false, "flags16/jp.png")
			else
				Panel:Help("#vjbase.menu.general.admin.not")
				Panel:ControlHelp("#vjbase.menu.general.admin.only")
			end
			Panel:Help("")
			Panel:Help("#vjbase.menu.settings.client.label")
			Panel:CheckBox("#vj_gfl2_snpcs.settings.DrawShield", "vj_gfl2_draw_shield")
			Panel:CheckBox("#vj_gfl2_snpcs.settings.Attachment_DrawLaser", "vj_gfl2_attachment_draw_laser")
			Panel:CheckBox("#vj_gfl2_snpcs.settings.DrawBullets", "vj_gfl2_draw_bullets")
		end)
	end)

	net.Receive( "GFL2_DollInfo", function( len, ply )
		local Entity = net.ReadEntity()
		local DollName = string.format(language.GetPhrase("vj_gfl2_snpcs.Name"),Entity.PrintName)
		local DollSquad = string.format(language.GetPhrase("vj_gfl2_snpcs.Affiliation"),language.GetPhrase(Entity.SquadName))
		local DollModel = string.format(language.GetPhrase("vj_gfl2_snpcs.BodyModel"),Entity.BodyModel)
		local DollWeapon = string.format(language.GetPhrase("vj_gfl2_snpcs.ImprintID"),language.GetPhrase(Entity:GetActiveWeapon().PrintName))

		hook.Add( "HUDPaint", "VJ_GFL2_Controller_HUD", function()
			if IsValid(Entity) then
				surface.SetFont("DermaLarge")
				local padX = 20
				local padY = 5
				local PosX = 0.1
				local PosY = 0.1
				local Text = DollName.."\n"..DollSquad.."\n"..DollModel.."\n"..DollWeapon
				local tW, tH = surface.GetTextSize( Text )
				surface.SetDrawColor( 0, 0, 0, 100 )
				surface.DrawRect( ScrW() * PosX - (tW+padX * 2)/2, ScrH() * PosY, tW + padX * 2, tH + padY * 2 )
				draw.DrawText(Text, "DermaLarge", ScrW() * PosX, ScrH() * PosY, color_white, 1)
	
				local PosX = 0.9
				local PosY = 0.9
				local Text = Entity:GetActiveWeapon().PrintName.."\n"..Entity:GetActiveWeapon():Clip1().."|"..Entity:GetActiveWeapon():GetMaxClip1()
				local tW, tH = surface.GetTextSize( Text )
				surface.DrawRect( ScrW() * PosX - (tW+padX * 2)/2, ScrH() * PosY, tW + padX * 2, tH + padY * 2 )
				draw.DrawText(Text, "DermaLarge", ScrW() * PosX, ScrH() * PosY, color_white, 1)

				local PosX = 0.1
				local PosY = 0.9
				local Text = "#Valve_Hud_HEALTH".."\n"..Entity:Health().."|"..Entity:GetMaxHealth()
				local tW, tH = surface.GetTextSize( Text )
				surface.DrawRect( ScrW() * PosX - (tW+padX * 2)/2, ScrH() * PosY, tW + padX * 2, tH + padY * 2 )
				draw.DrawText(Text, "DermaLarge", ScrW() * PosX, ScrH() * PosY, color_white, 1)
			end
		end )
	end )

	net.Receive( "GFL2_DollInfo_End", function( len, ply )
		hook.Remove("HUDPaint", "VJ_GFL2_Controller_HUD")
	end)

	net.Receive( "GFL2_DollDestoryed", function( len, ply )
		local Entity = net.ReadEntity()
		chat.AddText(string.format(language.GetPhrase("vj_gfl2_snpcs.Destoryed"),Entity.PrintName))
	end)
end
