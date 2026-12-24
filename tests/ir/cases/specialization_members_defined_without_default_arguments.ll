target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@?$D@UB@@X@@2HA" = dso_local global [4 x i8] c"\03\00\00\00", align 4

@"?s@?$D@UA@@X@@2HA" = dso_local global [4 x i8] c"\04\00\00\00", align 4

define dso_local i32 @"?h@?$D@UA@@X@@SAIH@Z"(i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?g@?$D@UA@@X@@SAIH@Z"(i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?h@?$D@UB@@X@@SAIH@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?g@?$D@UB@@X@@SAIH@Z"(i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

define dso_local void @"?m@?$D@UB@@X@@QEAAXXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?s@?$D@UB@@X@@2HA", align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

define dso_local i32 @"?h@?$D@HX@@SAIH@Z"(i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?g@?$D@HX@@SAIH@Z"(i32 %a0) {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = add nsw i32 %t0, 6
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca [4 x i8], align 4
  call void @"?m@?$D@UB@@X@@QEAAXXZ"(ptr %v71)
  %t0 = call i32 @"?h@?$D@DX@@SAIH@Z"(i32 0)
  %t1 = call i32 @"?h@?$D@UA@@X@@SAIH@Z"(i32 1)
  %t2 = mul i32 %t1, 10
  %t3 = add i32 %t0, %t2
  %t4 = call i32 @"?g@?$D@UA@@X@@SAIH@Z"(i32 0)
  %t5 = mul i32 %t4, 100
  %t6 = add i32 %t3, %t5
  %t7 = call i32 @"?h@?$D@UB@@X@@SAIH@Z"(i32 1)
  %t8 = mul i32 %t7, 1000
  %t9 = add i32 %t6, %t8
  %t10 = call i32 @"?g@?$D@UB@@X@@SAIH@Z"(i32 0)
  %t11 = mul i32 %t10, 10000
  %t12 = add i32 %t9, %t11
  %t13 = call i32 @"?h@?$D@HX@@SAIH@Z"(i32 0)
  %t14 = mul i32 %t13, 100000
  %t15 = add i32 %t12, %t14
  %t16 = call i32 @"?g@?$D@HX@@SAIH@Z"(i32 0)
  %t17 = mul i32 %t16, 1000000
  %t18 = add i32 %t15, %t17
  %t19 = load i32, ptr @"?s@?$D@UA@@X@@2HA", align 4
  %t20 = add i32 %t18, %t19
  %t21 = load i32, ptr %v71, align 4
  %t22 = add i32 %t20, %t21
  ret i32 %t22
}

define linkonce_odr dso_local i32 @"?h@?$D@DX@@SAIH@Z"(i32 %a0) comdat {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = add nsw i32 %t0, 9
  ret i32 %t1
}

$"?h@?$D@DX@@SAIH@Z" = comdat any

