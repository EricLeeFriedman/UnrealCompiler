target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?begin_of@@3Ubegin_fn@@B" = comdat any

@"?begin_of@@3Ubegin_fn@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca [1 x i8], align 1
  store i32 0, ptr %v38, align 4
  %t0 = call i32 @"??$pick@H@@YAHAEAH@Z"(ptr %v38)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$pick@Uwith_b@@@@YAHAEAUwith_b@@@Z"(ptr %v39)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$?RAEAUwith_b@@@begin_fn@@QEBAHAEAUwith_b@@@Z"(ptr @"?begin_of@@3Ubegin_fn@@B", ptr %v39)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$pick@H@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 2
}

$"??$pick@H@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@Uwith_b@@@@YAHAEAUwith_b@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 1
}

$"??$pick@Uwith_b@@@@YAHAEAUwith_b@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RAEAUwith_b@@@begin_fn@@QEBAHAEAUwith_b@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call i32 @"?b@with_b@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$?RAEAUwith_b@@@begin_fn@@QEBAHAEAUwith_b@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?b@with_b@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?b@with_b@@QEAAHXZ" = comdat any

