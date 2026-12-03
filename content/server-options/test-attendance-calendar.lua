-- Checks client/System/CheckAttendance.lub with a faked os.date: lua5.1 test-attendance-calendar.lua client/System/CheckAttendance.lub
local cases = { {2026,12,"20261201 20261231"}, {2027,2,"20270201 20270228"}, {2028,2,"20280201 20280229"},
  {2100,2,"21000201 21000228"}, {2000,2,"20000201 20000229"}, {2027,4,"20270401 20270430"}, {2035,1,"20350101 20350131"} }
local fails = 0
for _, c in ipairs(cases) do
  local got
  InsertCheckAttendanceConfig = function(_, a, b) got = a .. " " .. b; return true end
  InsertCheckAttendanceReward = function() return true end
  os.date = function() return { year = c[1], month = c[2], day = 15 } end
  dofile(arg[1]); assert(main())
  print(got == c[3] and "ok  " or "FAIL", c[1], c[2], got); if got ~= c[3] then fails = fails + 1 end
end
os.exit(fails)
