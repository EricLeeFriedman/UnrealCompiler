target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?table@Inner@@2UTable@@B" = dso_local constant <{ [8 x i8], ptr, [8 x i8], ptr, [32 x i8] }> <{ [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @"?MiniParse@Parser@@SAPEBDH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"?Fast@Parser@@SAPEBDH@Z", [32 x i8] c"\0D\00\00\00\00\00\08\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?table@Outer@@2UTable@@B" = dso_local constant <{ [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ [8 x i8] c"\10\00\00\00\00\00\00\00", ptr @"?MiniParse@Parser@@SAPEBDH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"?Fast@Parser@@SAPEBDH@Z", [8 x i8] c"\15\00\01\00\00\00\0C\00", ptr @"?table@Inner@@2UTable@@B", [16 x i8] c"\00\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %v77 = alloca ptr, align 8
  store ptr @"?table@Outer@@2UTable@@B", ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v77, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 40
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t1, %t9
  %t11 = load ptr, ptr %v77, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 40
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t10, %t17
  %t19 = load ptr, ptr %v77, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 16
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  %t25 = load i64, ptr %t24, align 8
  %t26 = sext i32 255 to i64
  %t27 = and i64 %t25, %t26
  %t28 = trunc i64 %t27 to i32
  %t29 = mul nsw i32 %t28, 10000
  %t30 = add nsw i32 %t18, %t29
  %t31 = load ptr, ptr %v77, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 8
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 16
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = load ptr, ptr %t35, align 8
  %t37 = call ptr %t36(i32 0)
  %t38 = sext i32 0 to i64
  %t39 = getelementptr inbounds i8, ptr %t37, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  %t42 = sext i8 109 to i32
  %t43 = icmp eq i32 %t41, %t42
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 1000000
  %t46 = add nsw i32 %t30, %t45
  ret i32 %t46
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"?MiniParse@Parser@@SAPEBDH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret ptr @.str.0
}

$"?MiniParse@Parser@@SAPEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"?Fast@Parser@@SAPEBDH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  ret ptr @.str.1
}

$"?Fast@Parser@@SAPEBDH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [5 x i8] c"mini\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"fast\00", align 1

