target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 1
}


!1073741824 = !{!"/DEFAULTLIB:kernel32.lib"}
!1073741825 = !{!"/DEFAULTLIB:user32.lib"}
!1073741826 = !{!"/alternatename:_x=_y"}
!1073741827 = !{!"/FAILIFMISMATCH:\22_MSC_VER=1900\22"}
!1073741828 = !{!"/DEFAULTLIB:kernel32.lib"}
!llvm.linker.options = !{!1073741824, !1073741825, !1073741826, !1073741827, !1073741828}
