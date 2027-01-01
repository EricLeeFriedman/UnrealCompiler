target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3UC@@A" = internal global [4 x i8] c"\07\00\00\00", align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"?rg@@YAAEAUC@@XZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %m0, align 4
  %t4 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = call ptr @"?rg@@YAAEAUC@@XZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v20)
  ret i32 %t0
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %t0 = call ptr @"?rg@@YAAEAUC@@XZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v23 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  %t0 = call ptr @"?rg@@YAAEAUC@@XZ"()
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr %m0, align 4
  %t0 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t0
}

define internal i64 @"lambda.3"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 4, ptr %m0, align 8
  %t0 = call i64 @"lambda.3"(ptr %m0)
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = call ptr @"?rg@@YAAEAUC@@XZ"()
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr %m0, align 4
  %t0 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  ret i32 1
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?f@C@@QEAAHXZ", ptr %m0, align 8
  %t0 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  ret i32 1
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = icmp eq i32 0, -1
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %m0, align 1
  %t2 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  ret i32 1
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"?rg@@YAAEAUC@@XZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  store ptr %t2, ptr %m0, align 8
  %t3 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  store i32 0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v35, align 4
  %t4 = load i32, ptr %v35, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v35, align 4
  %t8 = load i32, ptr %v35, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v35, align 4
  %t12 = load i32, ptr %v35, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v35, align 4
  %t16 = load i32, ptr %v35, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v35, align 4
  %t20 = load i32, ptr %v35, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v35, align 4
  %t24 = load i32, ptr %v35, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_h@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v35, align 4
  %t28 = load i32, ptr %v35, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_i@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v35, align 4
  %t32 = load i32, ptr %v35, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_j@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v35, align 4
  %t36 = load i32, ptr %v35, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define internal ptr @"?rg@@YAAEAUC@@XZ"() {
L0:
  ret ptr @"?g@@3UC@@A"
}

define linkonce_odr dso_local i32 @"?f@C@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?f@C@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

