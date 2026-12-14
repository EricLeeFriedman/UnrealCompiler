target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?rf@@YAMPEBM@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

define dso_local double @"?rd@@YANPEBN@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca float, align 4
  %v20 = alloca float, align 4
  store float 0x3FD3333340000000, ptr %v19, align 4
  store float 0x3FE6666660000000, ptr %v20, align 4
  %t0 = call float @"?rf@@YAMPEBM@Z"(ptr @.str.0)
  %t1 = load atomic volatile float, ptr %v19 acquire, align 4
  %t2 = fcmp oeq float %t0, %t1
  %t3 = call double @"?rd@@YANPEBN@Z"(ptr @.str.1)
  %t4 = load atomic volatile float, ptr %v20 acquire, align 4
  %t5 = fpext float %t4 to double
  %t6 = fcmp oeq double %t3, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = zext i1 %t2 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = call double @"?rd@@YANPEBN@Z"(ptr @.str.2)
  %t12 = fcmp oeq double %t11, 0x4000000000000000
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

@.str.0 = private unnamed_addr constant [4 x i8] c"\9A\99\99>", align 4

@.str.1 = private unnamed_addr constant [8 x i8] c"\00\00\00`ff\E6?", align 8

@.str.2 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\00\00\00@", align 8

