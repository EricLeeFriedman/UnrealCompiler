target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$Eq@_NW4<unnamed-enum-GameThreadOnly>@?$Tr@UX@@@@@@YAH_NW4<unnamed-enum-GameThreadOnly>@?$Tr@UX@@@@@Z"(i1 zeroext true, i32 0)
  %t1 = call i32 @"??$Eq@HW4<unnamed-enum-Flag>@Y@@@@YAHHW4<unnamed-enum-Flag>@Y@@@Z"(i32 2, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$Eq@HW4<unnamed-enum-Global>@?A0x74C3D617@@@@YAHHW4<unnamed-enum-Global>@?A0x74C3D617@@@Z"(i32 3, i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$Eq@HW4<unnamed-enum-InN>@?A0x74C3D617@N@@@@YAHHW4<unnamed-enum-InN>@?A0x74C3D617@N@@@Z"(i32 4, i32 4)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$Eq@_NW4<unnamed-enum-GameThreadOnly>@?$Tr@UX@@@@@@YAH_NW4<unnamed-enum-GameThreadOnly>@?$Tr@UX@@@@@Z"(i1 zeroext %a0, i32 %a1) comdat {
L0:
  %v31 = alloca i8, align 1
  %v32 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v31, align 1
  store i32 %a1, ptr %v32, align 4
  %t1 = load i8, ptr %v31, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v32, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = icmp eq i32 %t4, %t3
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

$"??$Eq@_NW4<unnamed-enum-GameThreadOnly>@?$Tr@UX@@@@@@YAH_NW4<unnamed-enum-GameThreadOnly>@?$Tr@UX@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Eq@HW4<unnamed-enum-Flag>@Y@@@@YAHHW4<unnamed-enum-Flag>@Y@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr %v32, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$Eq@HW4<unnamed-enum-Flag>@Y@@@@YAHHW4<unnamed-enum-Flag>@Y@@@Z" = comdat any

define internal i32 @"??$Eq@HW4<unnamed-enum-Global>@?A0x74C3D617@@@@YAHHW4<unnamed-enum-Global>@?A0x74C3D617@@@Z"(i32 %a0, i32 %a1) {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr %v32, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define internal i32 @"??$Eq@HW4<unnamed-enum-InN>@?A0x74C3D617@N@@@@YAHHW4<unnamed-enum-InN>@?A0x74C3D617@N@@@Z"(i32 %a0, i32 %a1) {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr %v32, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

