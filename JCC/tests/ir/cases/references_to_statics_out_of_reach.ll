target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gp@@3UP@@B" = internal constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr @"static.18.0", align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr @"static.18.0", ptr %v19, align 8
  store ptr @"lambda.0.invoke", ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr @"static.24.1", align 4
  %t1 = load i32, ptr %v28, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr @"static.24.1", ptr %v25, align 8
  store ptr @"lambda.1.invoke", ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr @"static.30.2", align 4
  %t1 = load i32, ptr %v34, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr @"static.30.2", ptr %v31, align 8
  store ptr @"lambda.2.invoke", ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"static.36.3", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v40, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr @"static.36.3", ptr %v37, align 8
  store ptr @"lambda.3.invoke", ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  store ptr @"static.42.4", ptr %v43, align 8
  %t0 = call i32 @"?m@L@?1??c_4@@YAHXZ@QEAAHXZ"(ptr %m0)
  %t1 = call ptr @"?q@L@?1??c_4@@YAHXZ@QEAAPEBUP@@XZ"(ptr %m1)
  %t2 = icmp eq ptr %t1, @"static.42.4"
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.str.0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load i32, ptr %v52, align 4
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr @.str.0, ptr %v49, align 8
  store ptr @"lambda.4.invoke", ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = call i32 @"?m@L@?1??c_5@@YAHXZ@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr getelementptr inbounds (i8, ptr @"?gp@@3UP@@B", i64 4), align 4
  %t1 = load i32, ptr %v61, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr @"?gp@@3UP@@B", ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store ptr %t1, ptr %v58, align 8
  store ptr @"lambda.5.invoke", ptr %v60, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = call i32 @"?m@L@?1??c_6@@YAHXZ@QEAAHXZ"(ptr %m1)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ft@H@@YAHXZ"()
  %t1 = call i32 @"??$ft@D@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca i32, align 4
  store i32 0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v73, align 4
  %t4 = load i32, ptr %v73, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v73, align 4
  %t8 = load i32, ptr %v73, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v73, align 4
  %t12 = load i32, ptr %v73, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v73, align 4
  %t16 = load i32, ptr %v73, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v73, align 4
  %t20 = load i32, ptr %v73, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v73, align 4
  %t24 = load i32, ptr %v73, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v73, align 4
  %t28 = load i32, ptr %v73, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v73, align 4
  %t32 = load i32, ptr %v73, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define internal i32 @"?m@L@?1??c_4@@YAHXZ@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.42.4", align 4
  %t1 = call i32 @"?sum@P@@QEBAHXZ"(ptr @"static.42.4")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal ptr @"?q@L@?1??c_4@@YAHXZ@QEAAPEBUP@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"static.42.4"
}

define internal i32 @"?m@L@?1??c_5@@YAHXZ@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.0, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

define internal i32 @"?m@L@?1??c_6@@YAHXZ@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr getelementptr inbounds (i8, ptr @"?gp@@3UP@@B", i64 4), align 4
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @.const.11, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  ret i32 %t5
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @.const.11, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$ft@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v68 = alloca [3 x i32], align 4
  %v69 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 12, i1 false)
  store i32 3, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v68, i64 8
  store i32 5, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v69, ptr align 1 %m0, i64 1, i1 false)
  %t2 = call i32 @"lambda.7"(ptr %v69, i32 1)
  %t3 = call i32 @"lambda.8"(ptr %v69, i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i64 1 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$ft@H@@YAHXZ" = comdat any

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.const.12, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  ret i32 %t5
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.const.12, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$ft@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v68 = alloca [3 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v68, i8 0, i64 3, i1 false)
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v68, align 1
  %t1 = getelementptr inbounds i8, ptr %v68, i64 1
  %t2 = trunc i32 4 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v68, i64 2
  %t4 = trunc i32 5 to i8
  store i8 %t4, ptr %t3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v69, ptr align 1 %m0, i64 1, i1 false)
  %t5 = call i32 @"lambda.10"(ptr %v69, i32 1)
  %t6 = call i32 @"lambda.11"(ptr %v69, i32 2)
  %t7 = add nsw i32 %t5, %t6
  %t8 = trunc i64 1 to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$ft@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@P@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@P@@QEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@"static.18.0" = internal constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.24.1" = internal constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.30.2" = internal constant i32 3, align 4

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.36.3" = internal constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.42.4" = internal constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

define internal i32 @"lambda.4.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.4"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.5.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.5"(ptr null, i32 %a0)
  ret i32 %r
}

@.const.11 = private unnamed_addr constant [12 x i8] c"\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@.const.12 = private unnamed_addr constant [3 x i8] c"\03\04\05", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

