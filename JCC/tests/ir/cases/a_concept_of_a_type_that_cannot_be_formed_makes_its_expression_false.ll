target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %t0 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t21)
  store ptr null, ptr %v73, align 8
  store ptr null, ptr %v74, align 8
  %t22 = load ptr, ptr %v73, align 8
  %t23 = call i32 @"??$chosen@UHas@@@@YAHPEAUHas@@@Z"(ptr %t22)
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = load ptr, ptr %v74, align 8
  %t25 = call i32 (...) @"??$chosen@UHasNot@@@@YAHZZ"(ptr %t24)
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = load ptr, ptr %v73, align 8
  %t27 = call i32 @"??$body@UHas@@@@YAHPEAUHas@@@Z"(ptr %t26)
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = load ptr, ptr %v74, align 8
  %t29 = call i32 @"??$body@UHasNot@@@@YAHPEAUHasNot@@@Z"(ptr %t28)
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t30
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v70, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$chosen@UHas@@@@YAHPEAUHas@@@Z"(ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  ret i32 1
}

$"??$chosen@UHas@@@@YAHPEAUHas@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UHasNot@@@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$chosen@UHasNot@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$body@UHas@@@@YAHPEAUHas@@@Z"(ptr %a0) comdat {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  ret i32 2
}

$"??$body@UHas@@@@YAHPEAUHas@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$body@UHasNot@@@@YAHPEAUHasNot@@@Z"(ptr %a0) comdat {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  ret i32 2
}

$"??$body@UHasNot@@@@YAHPEAUHasNot@@@Z" = comdat any

