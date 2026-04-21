## main test is under pylib/Lib/test/test_stat.nim
import std/unittest

import pystat

suite "pystat":
  test "S_IMODE and S_IFMT split mode bits":
    let mode = S_IFREG or S_IRUSR or S_IWUSR or S_IXUSR or S_IRGRP or S_IROTH
    check S_IMODE(mode) == (S_IRUSR or S_IWUSR or S_IXUSR or S_IRGRP or S_IROTH)
    check S_IFMT(mode) == S_IFREG
    check S_ISREG(mode)
    check not S_ISDIR(mode)

  test "filemode renders regular file permissions":
    let mode = S_IFREG or S_IRUSR or S_IWUSR or S_IXUSR or S_IRGRP or S_IXGRP or S_IROTH or S_IXOTH
    check filemode(mode) == "-rwxr-xr-x"

  test "filemode renders directory permissions":
    let mode = S_IFDIR or S_IRUSR or S_IWUSR or S_IXUSR
    check filemode(mode) == "drwx------"

