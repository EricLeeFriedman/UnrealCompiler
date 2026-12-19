target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$foo@$01@@YAXPEAX@Z"(ptr null)
  %t0 = call i32 @"??$foo@$0?0@@YAHPEAX@Z"(ptr null)
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$foo@$01@@YAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret void
}

$"??$foo@$01@@YAXPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$foo@$0?0@@YAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = add nsw i32 4294967295, 8
  ret i32 %t0
}

$"??$foo@$0?0@@YAHPEAX@Z" = comdat any

