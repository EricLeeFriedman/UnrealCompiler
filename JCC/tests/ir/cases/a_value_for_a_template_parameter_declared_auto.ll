target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?target@@YAXH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$g@$1?target@@YAXH@Z@@YAXXZ"()
  call void @"??$g@$1?st@S@@SAXH@Z@@YAXXZ"()
  call void @"??$h@$MP6AXH@Z1?target@@YAXH@Z@@YAXH@Z"(i32 2)
  call void @"??$h@$MP6AXH@Z1?st@S@@SAXH@Z@@YAXH@Z"(i32 3)
  %t0 = call i32 @"??$f@$MH02@@YAHXZ"()
  %t1 = call i32 @"??$f@$MW4E@@00@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@$MD0GD@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$f@$M_N00@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$f@$MI06@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$f@$M_J0?1@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$two@$MH00$MP6AXH@Z1?target@@YAXH@Z@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"??$g@$1?target@@YAXH@Z@@YAXXZ"() comdat {
L0:
  call void @"?target@@YAXH@Z"(i32 1)
  ret void
}

$"??$g@$1?target@@YAXH@Z@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$g@$1?st@S@@SAXH@Z@@YAXXZ"() comdat {
L0:
  call void @"?st@S@@SAXH@Z"(i32 1)
  ret void
}

$"??$g@$1?st@S@@SAXH@Z@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$h@$MP6AXH@Z1?target@@YAXH@Z@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  call void @"?target@@YAXH@Z"(i32 %t0)
  ret void
}

$"??$h@$MP6AXH@Z1?target@@YAXH@Z@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$h@$MP6AXH@Z1?st@S@@SAXH@Z@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  call void @"?st@S@@SAXH@Z"(i32 %t0)
  ret void
}

$"??$h@$MP6AXH@Z1?st@S@@SAXH@Z@@YAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$MH02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$f@$MH02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$MW4E@@00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@$MW4E@@00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$MD0GD@@@YAHXZ"() comdat {
L0:
  %t0 = sext i8 99 to i32
  ret i32 %t0
}

$"??$f@$MD0GD@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$M_N00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@$M_N00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$MI06@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$f@$MI06@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$M_J0?1@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 18446744073709551614 to i32
  ret i32 %t0
}

$"??$f@$M_J0?1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$two@$MH00$MP6AXH@Z1?target@@YAXH@Z@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$two@$MH00$MP6AXH@Z1?target@@YAXH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"?st@S@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret void
}

$"?st@S@@SAXH@Z" = comdat any

