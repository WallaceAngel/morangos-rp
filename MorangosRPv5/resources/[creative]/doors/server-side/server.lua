-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("doors",cRP)
vTASKBAR = Tunnel.getInterface("taskbar")
-----------------------------------------------------------------------------------------------------------------------------------------
-- DOORS
-----------------------------------------------------------------------------------------------------------------------------------------
GlobalState["Doors"] = {
	[1] = { ["x"] = -947.41, ["y"] = -2067.98, ["z"] = 9.51, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true, ["other"] = 2 },
	[2] = { ["x"] = -948.02, ["y"] = -2067.33, ["z"] = 9.51, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true, ["other"] = 1 },
	[3] = { ["x"] = -925.97, ["y"] = -2035.3, ["z"] = 9.41, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true, ["other"] = 4 },
	[4] = { ["x"] = -926.85, ["y"] = -2034.57, ["z"] = 9.41, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true, ["other"] = 3 },
	[5] = { ["x"] = -954.83, ["y"] = -2057.62, ["z"] = 9.41, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true, ["other"] = 6 },
	[6] = { ["x"] = -953.94, ["y"] = -2058.39, ["z"] = 9.41, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true, ["other"] = 5 },
	[7] = { ["x"] = -953.78, ["y"] = -2044.16, ["z"] = 9.51, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[8] = { ["x"] = -944.0, ["y"] = -2044.89, ["z"] = 9.41, ["hash"] = 855881614, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[9] = { ["x"] = -938.61, ["y"] = -2038.23, ["z"] = 9.41, ["hash"] = 855881614, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[10] = { ["x"] = -932.0, ["y"] = -2044.68, ["z"] = 9.41, ["hash"] = -806761221, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[11] = { ["x"] = -937.95, ["y"] = -2048.51, ["z"] = 6.1, ["hash"] = -806761221, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[12] = { ["x"] = -939.32, ["y"] = -2045.28, ["z"] = 6.1, ["hash"] = -806761221, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[13] = { ["x"] = -945.65, ["y"] = -2039.11, ["z"] = 6.1, ["hash"] = -806761221, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[14] = { ["x"] = -952.54, ["y"] = -2053.94, ["z"] = 9.41, ["hash"] = -806761221, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
    [15] = { ["x"] = -959.73, ["y"] = -2052.63, ["z"] = 9.41, ["hash"] = -1291439697, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[16] = { ["x"] = -955.87, ["y"] = -2049.02, ["z"] = 9.41, ["hash"] = -1291439697, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },	
	[17] = { ["x"] = -953.17, ["y"] = -2051.6, ["z"] = 9.41, ["hash"] = -1291439697, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },		
	[18] = { ["x"] = -913.15, ["y"] = -2030.45, ["z"] = 9.41, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },
	[19] = { ["x"] = -920.14, ["y"] = -2018.08, ["z"] = 9.4, ["hash"] = 1307986194, ["lock"] = true, ["text"] = true, ["distance"] = 5, ["press"] = 1.5, ["perm"] = "Police", ["sound"] = true },

	[21] = { x = 1846.049, y = 2604.733, z = 45.579, hash = 741314661, lock = true, text = true, distance = 30, press = 10, perm = "Emergency" },
	[22] = { x = 1819.475, y = 2604.743, z = 45.577, hash = 741314661, lock = true, text = true, distance = 30, press = 10, perm = "Emergency" },
	[23] = { x = 1720.73, y = 2566.92, z = 45.56, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 24 },
	[24] = { x = 1752.8, y = 2567.06, z = 45.56, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 23 },
	[25] = { x = 1752.8, y = 2591.21, z = 21,45, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 26 },
	[26] = { x = 1799.27, y = 2616.35, z = 45.58, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 25 },
	[27] = { x = 1796.87, y = 2596.69, z = 45.66, hash = -1156020871, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[28] = { x = 1790.96, y = 2593.63, z = 46.03, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },--porta da chave
	[31] = { x = 1716.26, y = 2487.58, z = 45.81, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[32] = { x = 1703.57, y = 2476.04, z = 45.81, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[33] = { x = 1692.69, y = 2450.92, z = 45.6, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 34 },
	[34] = { x = 1693.35, y = 2449.75, z = 45.6, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 33  },
	[35] = { x = 1692.2, y = 2468.91, z = 45.68, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 36  },
	[36] = { x = 1693.36, y = 2468.58, z = 45.6, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 35 },
	[37] = { x = 1682.23, y = 2476.03, z = 45.81, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[38] = { x = 1669.47, y = 2487.3, z = 45.81, hash = -1033001619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },

	[39] = { x = 381.24, y = -1593.56, z = 30.04, hash = 618295057, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 40 },
	[40] = { x = 380.44, y = -1592.8, z = 30.04, hash = 1670919150, lock = true, text = true, distance = 10, press = 2, perm = "Police", other = 39 },


	[41] = { x = -444.45, y = 6007.71, z = 27.75, hash = -594854737, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[42] = { x = -442.98, y = 6011.80, z = 27.75, hash = -594854737, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[43] = { x = -445.12, y = 6012.14, z = 27.75, hash = -594854737, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[44] = { x = -448.08, y = 6015.12, z = 27.75, hash = -594854737, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[45] = { x = -445.60, y = 6017.56, z = 27.75, hash = -594854737, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[46] = { x = -442.63, y = 6014.60, z = 27.75, hash = -594854737, lock = true, text = true, distance = 10, press = 2, perm = "Police" },

	[51] = { x = 370.17, y = -1606.45, z = 30.25, hash = -674638964, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[52] = { x = 367.29, y = -1604.14, z = 30.25, hash = -674638964, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[53] = { x = 374.00, y = -1597.64, z = 25.75, hash = -674638964, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[54] = { x = 376.83, y = -1599.97, z = 25.75, hash = -674638964, lock = true, text = true, distance = 10, press = 2, perm = "Police" },

	[61] = { x = 1849.02, y = 3693.30, z = 34.37, hash = -1491332605, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[62] = { x = 1851.94, y = 3694.98, z = 34.37, hash = -1491332605, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[63] = { x = 1856.33, y = 3696.54, z = 34.37, hash = -1491332605, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[64] = { x = 1853.76, y = 3699.85, z = 34.37, hash = -2002725619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },
	[65] = { x = 1847.24, y = 3688.46, z = 34.37, hash = -2002725619, lock = true, text = true, distance = 10, press = 2, perm = "Police" },


	[71] = { x = 308.03, y = -597.30, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[72] = { x = 308.20, y = -570.00, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[73] = { x = 337.25, y = -580.58, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[74] = { x = 341.87, y = -582.25, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[75] = { x = 347.87, y = -584.44, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[76] = { x = 340.13, y = -587.07, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[77] = { x = 361.60, y = -589.44, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[78] = { x = 359.86, y = -594.25, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[79] = { x = 351.75, y = -595.23, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[80] = { x = 350.39, y = -598.99, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[81] = { x = 345.96, y = -596.25, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[82] = { x = 347.32, y = -592.49, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[83] = { x = 355.68, y = -584.45, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[84] = { x = 357.04, y = -580.70, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	[85] = { x = 304.40, y = -571.45, z = 43.39, hash = 854291622, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic" },
	--PORTAS DO HOSPITAL
	--[86] = { x = 303.60, y = -581.75, z = 43.39, hash = -434783486, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 87 },
	--[87] = { x = 304.39, y = -582.05, z = 43.39, hash = -1700911976, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 86 },
	[88] = { x = 325.03, y = -589.55, z = 43.39, hash = -434783486, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 89 },
	[89] = { x = 325.81, y = -589.84, z = 43.39, hash = -1700911976, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 88 },
	[90] = { x = 312.80, y = -571.67, z = 43.39, hash = -434783486, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 91 },
	[91] = { x = 313.58, y = -571.95, z = 43.39, hash = -1700911976, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 90 },
	[92] = { x = 318.64, y = -574.08, z = 43.39, hash = -434783486, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 93 },
	[93] = { x = 319.31, y = -574.31, z = 43.39, hash = -1700911976, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 92 },
	[94] = { x = 324.04, y = -575.76, z = 43.39, hash = -434783486, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 95 },
	[95] = { x = 324.83, y = -576.04, z = 43.39, hash = -1700911976, lock = true, text = true, distance = 10, press = 2, perm = "Paramedic", other = 94 },

	[101] = { x = -1646.20, y = -1069.72, z = 13.85, hash = 855881614, lock = true, text = true, distance = 10, press = 2, perm = "Arcade" },
	
	[102] = { x = 407.35, y = -17.47, z = 91.93, hash = -973354389, lock = true, text = true, distance = 10, press = 2, perm = "Callisto" },
	[103] = { x = 390.85, y = 0.18, z = 91.93, hash = 607720026, lock = true, text = true, distance = 10, press = 2, perm = "Callisto", other = 104 },
	[104] = { x = 391.46, y = 1.24, z = 91.93, hash = 607720026, lock = true, text = true, distance = 10, press = 2, perm = "Callisto", other = 103 },
	[105] = { x = 354.15, y = 18.76, z = 84.77, hash = -1140189596, lock = true, text = true, distance = 30, press = 15, perm = "Callisto" },
	
	[106] = { x = 828.85, y = -2333.88, z = 30.33, hash = -1007367639, lock = true, text = true, distance = 10, press = 2, perm = "Marabunta" },
	[107] = { x = 822.86, y = -2338.31, z = 30.46, hash = -1046695423, lock = true, text = true, distance = 10, press = 2, perm = "Marabunta" },
	[108] = { x = 819.06, y = -2348.78, z = 30.33, hash = -733653166, lock = true, text = true, distance = 10, press = 2, perm = "Marabunta" },

	[115] = { x = -582.98, y = 228.51, z = 79.43, hash = -612979079, lock = true, text = true, distance = 10, press = 2, perm = "Anonymous" },
	
	[116] = { x = -231.74, y = -1324.29, z = 30.89, hash = 2020635579, lock = true, text = true, distance = 10, press = 2, perm = "Bennys" },
	
	[117] = { x = 926.95, y = 48.24, z = 81.11, hash = 21324050, lock = true, text = true, distance = 10, press = 2, perm = "Cassino", other = 118 },
	[118] = { x = 927.67, y = 48.91, z = 81.08, hash = 21324050, lock = true, text = true, distance = 10, press = 2, perm = "Cassino", other = 117 },


	--MANSAO PERALTA
	[119] = { x = -1611.45, y = 76.86, z = 61.57, hash = -2125423493, lock = true, text = true, distance = 30, press = 15, perm = "Tokyo" },
	[120] = { x = -1537.10, y = 119.89, z = 56.78, hash = 39269536, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[121] = { x = -1535.85, y = 108.52, z = 56.78, hash = 39269536, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[122] = { x = -1537.37, y = 125.91, z = 56.78, hash = 39269536, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[123] = { x = -1500.96, y = 103.73, z = 55.67, hash = 346577218, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[124] = { x = -1522.69, y = 143.19, z = 55.65, hash = 653721055, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[125] = { x = -1536.46, y = 131.06, z = 57.36, hash = 346577218, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[126] = { x = -1538.51, y = 151.92, z = 60.61, hash = -844182700, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[127] = { x = -1536.73, y = 98.48, z = 56.78, hash = 653721055, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[128] = { x = -1544.98, y = 103.79, z = 56.77, hash = 2094128832, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[129] = { x = -1541.67, y = 91.53, z = 57.95, hash = 653721055, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[130] = { x = -1546.37, y = 89.36, z = 61.32, hash = -538349623, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[131] = { x = -1534.9, y = 79.86, z = 56.75, hash = -112388600, lock = true, text = true, distance = 30, press = 2, perm = "Tokyo" },
	[132] = { x = -1528.21, y = 78.27, z = 56.75, hash = -112388600, lock = true, text = true, distance = 30, press = 2, perm = "Tokyo" },
	[133] = { x = -1524.09, y = 78.88, z = 56.75, hash = -112388600, lock = true, text = true, distance = 30, press = 2, perm = "Tokyo" },
	[134] = { x = -1579.06, y = 152.89, z = 58.67, hash = -1859471240, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[135] = { x = -1434.48, y = 235.57, z = 59.97, hash = -1859471240, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[136] = { x = -1461.66, y = 65.78, z = 52.93, hash = -1859471240, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[137] = { x = -1468.82, y = 68.72, z = 53.3, hash = -2125423493, lock = true, text = true, distance = 30, press = 15, perm = "Tokyo" },
	[138] = { x = -1541.65, y = 91.64, z = 53.9, hash = -267022307, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[139] = { x = -1549.49, y = 91.19, z = 53.87, hash = 464151082, lock = true, text = true, distance = 10, press = 2, perm = "Tokyo" },
	[140] = { x = -1554.64, y = 88.08, z = 53.87, hash = 913989592, lock = true, text = true, distance = 5, press = 2, perm = "Tokyo" },
	[141] = { x = -1555.17, y = 85.84, z = 53.87, hash = 913989592, lock = true, text = true, distance = 5, press = 2, perm = "Tokyo" },
	[142] = { x = -1549.55, y = 88.42, z = 53.87, hash = 464151082, lock = true, text = true, distance = 5, press = 2, perm = "Tokyo" },
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- DOORSSTATISTICS
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.doorsStatistics(doorNumber,doorStatus)
	local Doors = GlobalState["Doors"]

	Doors[doorNumber]["lock"] = doorStatus

	if Doors[doorNumber]["other"] ~= nil then
		local doorSecond = Doors[doorNumber]["other"]
		Doors[doorSecond]["lock"] = doorStatus
	end

	GlobalState["Doors"] = Doors
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- DOORSPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.doorsPermission(doorNumber)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if GlobalState["Doors"][doorNumber]["perm"] ~= nil then
			if vRP.hasGroup(user_id,GlobalState["Doors"][doorNumber]["perm"]) then
				return true
			else
				local consultItem = vRP.getInventoryItemAmount(user_id,"lockpick2")
				if consultItem[1] >= 1 then
					if math.random(100) >= 50 then
						vRP.removeInventoryItem(user_id,consultItem[2],1,true)
						vRP.generateItem(user_id,"brokenpick",1,false)
					end

					local taskResult = vTASKBAR.taskDoors(source)
					if taskResult then
						return true
					end
				end
			end
		end
	end

	return false
end