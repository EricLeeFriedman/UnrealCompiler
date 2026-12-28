target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c_take@PEAH@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$c_take@H@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$c_take@PEAH@@YAHXZ"() comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr @"??$Foo@H@c_names@@YAHAEBQEAH@Z", ptr %v25, align 8
  store ptr null, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call i32 %t0(ptr %v26)
  ret i32 %t1
}

$"??$c_take@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_take@H@@YAHXZ"() comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr @"??$Foo@H@@YAHAEBH@Z", ptr %v25, align 8
  store i32 0, ptr %v26, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call i32 %t0(ptr %v26)
  ret i32 %t1
}

$"??$c_take@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Foo@H@c_names@@YAHAEBQEAH@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 1
}

$"??$Foo@H@c_names@@YAHAEBQEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Foo@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 2
}

$"??$Foo@H@@YAHAEBH@Z" = comdat any

