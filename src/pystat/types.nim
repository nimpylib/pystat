
when defined(windows):
  type Mode = cushort
elif defined(js):
  type Mode = cint
else:
  from std/posix import Mode
export Mode
