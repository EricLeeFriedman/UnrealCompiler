target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$c1@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$c2@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$c3@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$c4@_N@@YAH_N@Z"(i1 zeroext true)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$c5@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$c6@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$c7@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$c8@_N@@YAH_N@Z"(i1 zeroext true)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$c9@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$c9@$$T@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$c9@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$d1@_N@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$d1@H@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t12)
  ret void
}

define linkonce_odr dso_local i32 @"??$c1@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c1@_N@@YAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v86, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$c2@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c2@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c3@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@_N@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v42 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v42, align 1
  ret i32 1
}

$"??$c4@_N@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c5@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c5@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c6@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c6@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c7@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c7@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c8@_N@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v65 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v65, align 1
  ret i32 1
}

$"??$c8@_N@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c9@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c9@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c9@$$T@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c9@$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c9@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$c9@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d1@_N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  ret i32 1
}

$"??$d1@_N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  ret i32 2
}

$"??$d1@H@@YAHH@Z" = comdat any

