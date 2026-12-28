target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?rg@@3A6AHH@ZEA" = dso_local constant ptr @"?g@@YAHH@Z", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?rg@@3A6AHH@ZEA", align 8
  store ptr %t0, ptr @"?pg@@3P6AHH@ZEA", align 8
  ret void
}

@"?pg@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?rg@@3A6AHH@ZEA", align 8
  store ptr %t0, ptr @"?pg2@@3P6AHH@ZEA", align 8
  ret void
}

@"?pg2@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?rpg@@3AEBQ6AHH@ZEB" = dso_local constant ptr @"?pg@@3P6AHH@ZEA", align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?tab@@3PAP6AHH@ZA", i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr @"?rg@@3A6AHH@ZEA", align 8
  store ptr %t0, ptr @"?tab@@3PAP6AHH@ZA", align 8
  %t1 = getelementptr inbounds i8, ptr @"?tab@@3PAP6AHH@ZA", i64 8
  %t2 = load ptr, ptr @"?rg@@3A6AHH@ZEA", align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr @"?tab@@3PAP6AHH@ZA", i64 16
  store ptr @"?g@@YAHH@Z", ptr %t3, align 8
  ret void
}

@"?tab@@3PAP6AHH@ZA" = dso_local global [24 x i8] zeroinitializer, align 16

@"?s@@3US@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.3"() {
L0:
  store ptr @"?h@S@@SAHH@Z", ptr @"?ph@@3P6AHH@ZEA", align 8
  ret void
}

@"?ph@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?rh@@3A6AHH@ZEA" = dso_local constant ptr @"?h@S@@SAHH@Z", align 8

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?pg@@3P6AHH@ZEA", align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr @"?pg2@@3P6AHH@ZEA", align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?rpg@@3AEBQ6AHH@ZEB", align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(i32 1)
  %t8 = add nsw i32 %t4, %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr @"?tab@@3PAP6AHH@ZA", i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(i32 1)
  %t14 = add nsw i32 %t8, %t13
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr @"?tab@@3PAP6AHH@ZA", i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(i32 1)
  %t20 = add nsw i32 %t14, %t19
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"?tab@@3PAP6AHH@ZA", i64 %t22
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(i32 1)
  %t26 = add nsw i32 %t20, %t25
  %t27 = load ptr, ptr @"?ph@@3P6AHH@ZEA", align 8
  %t28 = call i32 %t27(i32 1)
  %t29 = add nsw i32 %t26, %t28
  %t30 = load ptr, ptr @"?rh@@3A6AHH@ZEA", align 8
  %t31 = call i32 %t30(i32 1)
  %t32 = add nsw i32 %t29, %t31
  %t33 = sub nsw i32 %t32, 14
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"?h@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

$"?h@S@@SAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

