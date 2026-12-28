target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?register_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?natives@@3V?$SA@P6AHH@Z$0PP@@@A" = dso_local global <{ ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr }> <{ ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z", ptr @"?undefined@Obj@@SAHH@Z" }>, align 8

@"?sums@@3V?$SA@H$02@@A" = dso_local global [12 x i8] c"\06\00\00\00\06\00\00\00\06\00\00\00", align 4

@"?ones@@3V?$SA@H$01@@A" = dso_local global [8 x i8] c"\09\00\00\00\09\00\00\00", align 4

define dso_local i32 @"?register_early@@YAHXZ"() {
L0:
  %t0 = sext i32 7 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?natives@@3V?$SA@P6AHH@Z$0PP@@@A", i64 %t1
  store ptr @"?doubled@Obj@@SAHH@Z", ptr %t2, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100000
  %t2 = sext i32 7 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr @"?natives@@3V?$SA@P6AHH@Z$0PP@@@A", i64 %t3
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(i32 10)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t1, %t7
  %t9 = sext i32 254 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr @"?natives@@3V?$SA@P6AHH@Z$0PP@@@A", i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(i32 3)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t8, %t14
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?sums@@3V?$SA@H$02@@A", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t15, %t20
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr @"?ones@@3V?$SA@H$01@@A", i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define linkonce_odr dso_local i32 @"?undefined@Obj@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  ret i32 %t0
}

$"?undefined@Obj@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?doubled@Obj@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

$"?doubled@Obj@@SAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

