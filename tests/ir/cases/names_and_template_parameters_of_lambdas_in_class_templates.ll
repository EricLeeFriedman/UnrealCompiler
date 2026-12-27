target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

@"?at_file@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr @.str.0 }>, align 8

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v54, align 4
  %t3 = load i32, ptr %v54, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v54, align 4
  %t6 = load i32, ptr %v54, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 3
  store i32 %t8, ptr %v54, align 4
  %t9 = load i32, ptr %v54, align 4
  ret i32 %t9
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %t0 = add nsw i32 5, 1
  ret i32 %t0
}

define internal i64 @"lambda.5"(ptr %closure) {
L0:
  %t0 = sext i32 0 to i64
  %t1 = add i64 1, %t0
  %t2 = add i64 8, %t1
  %t3 = add i64 4, %t2
  %t4 = add i64 1, %t3
  ret i64 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v50 = alloca i32, align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v59 = alloca [8 x i8], align 8
  store i32 0, ptr %v50, align 4
  %t0 = call ptr @"??0?$C@H@@QEAA@XZ"(ptr %v51)
  %t1 = call i32 @"?call@?$C@H@@QEAAHXZ"(ptr %v51)
  %t2 = call i32 @"??B?$C@H@@QEAAHXZ"(ptr %v51)
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v50, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v50, align 4
  call void @"??1?$C@H@@QEAA@XZ"(ptr %v51)
  call void @"??$object_argument@$2UK@@H00H01@@@YAXXZ"()
  call void @"??$object_argument@$MH0?4@@YAXXZ"()
  %t6 = call i32 @"lambda.1"(ptr %m0)
  store i32 %t6, ptr %v52, align 4
  %t7 = call i32 @"lambda.3"(ptr %m1)
  store i32 %t7, ptr %v55, align 4
  %t8 = call i64 @"lambda.5"(ptr %m2)
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %v57, align 4
  store ptr @.str.1, ptr %v59, align 8
  %t10 = call i32 @"?deduced@@YA@XZ"()
  %t11 = mul nsw i32 %t10, 3
  %t12 = load i32, ptr %v52, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr %v55, align 4
  %t15 = mul nsw i32 %t14, 11
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v57, align 4
  %t18 = mul nsw i32 %t17, 13
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr @"?at_file@@3PEBDEB", align 8
  %t21 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t20)
  %t22 = add nsw i32 %t19, %t21
  %t23 = call ptr @"?given@@YAPEBDPEBD@Z"(ptr @.str.2)
  %t24 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t23)
  %t25 = mul nsw i32 %t24, 2
  %t26 = add nsw i32 %t22, %t25
  %t27 = load ptr, ptr %v59, align 8
  %t28 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t27)
  %t29 = mul nsw i32 %t28, 5
  %t30 = add nsw i32 %t26, %t29
  %t31 = load i32, ptr %v50, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v50, align 4
  %t33 = load i32, ptr %v50, align 4
  %t34 = load i32, ptr @"?total@@3HA", align 4
  %t35 = add nsw i32 %t33, %t34
  ret i32 %t35
}

define internal void @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.3)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.4)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?total@@3HA", align 4
  %t7 = load i32, ptr %v38, align 4
  %t8 = load i32, ptr @"?total@@3HA", align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr @"?total@@3HA", align 4
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @"lambda.8"(ptr %m0, i32 2)
  call void @"??1?$C@H@@QEAA@XZ"(ptr %m0)
  ret void
}

define linkonce_odr dso_local ptr @"??0?$C@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @"lambda.6"(ptr %m0)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$C@H@@QEAA@XZ" = comdat any

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i8, align 1
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v42, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i8, ptr %v42, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i64 1 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?call@?$C@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.10"(ptr %v40, i32 7)
  %t2 = trunc i32 2 to i8
  %t3 = call i32 @"lambda.11"(ptr %v40, i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?call@?$C@H@@QEAAHXZ" = comdat any

define internal void @"lambda.12"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.5)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.6)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?total@@3HA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??B?$C@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"lambda.12"(ptr %m0)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??B?$C@H@@QEAAHXZ" = comdat any

define internal void @"lambda.14"(ptr %closure, i32 %a0, i8 %a1) {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i8, align 1
  store i32 %a0, ptr %v61, align 4
  store i8 %a1, ptr %v62, align 1
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.7)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.8)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?total@@3HA", align 4
  %t7 = load i32, ptr %v61, align 4
  %t8 = load i8, ptr %v62, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?total@@3HA", align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr @"?total@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??1?$C@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"lambda.14"(ptr %m0, i32 1, i8 99)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$C@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$object_argument@$2UK@@H00H01@@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.9)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.10)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?total@@3HA", align 4
  ret void
}

$"??$object_argument@$2UK@@H00H01@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$object_argument@$MH0?4@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.11)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.12)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?total@@3HA", align 4
  ret void
}

$"??$object_argument@$MH0?4@@YAXXZ" = comdat any

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  ret i32 4
}

define internal i32 @"lambda.18"(ptr %closure, i32 %a0, i32 %a1, i8 %a2) {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v61 = alloca i8, align 1
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  store i8 %a2, ptr %v61, align 1
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.13)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.14)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?total@@3HA", align 4
  ret i32 0
}

define internal i32 @"?deduced@@YA@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.16"(ptr %v44)
  %t1 = call i32 @"lambda.18"(ptr %m1, i32 1, i32 2, i8 120)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v14, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v12, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v12, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v14, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v14, align 4
  %t11 = urem i32 %t10, 100000
  ret i32 %t11
}

define internal ptr @"?given@@YAPEBDPEBD@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  ret ptr %t0
}

@.str.0 = private unnamed_addr constant [10 x i8] c"top level\00", align 1

@.str.1 = private unnamed_addr constant [10 x i8] c"top level\00", align 1

@.str.2 = private unnamed_addr constant [10 x i8] c"top level\00", align 1

@.str.3 = private unnamed_addr constant [117 x i8] c"auto C<int>::C()::(anonymous class)::operator()()::(anonymous class)::operator()(auto) const [T = int, x:auto = int]\00", align 1

@.str.4 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.5 = private unnamed_addr constant [77 x i8] c"auto C<int>::operator int()::(anonymous class)::operator()() const [T = int]\00", align 1

@.str.6 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.7 = private unnamed_addr constant [96 x i8] c"auto C<int>::~C()::(anonymous class)::operator()(auto...) const [T = int, a:auto = <int, char>]\00", align 1

@.str.8 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.9 = private unnamed_addr constant [37 x i8] c"void object_argument() [V = K{1, 2}]\00", align 1

@.str.10 = private unnamed_addr constant [16 x i8] c"object_argument\00", align 1

@.str.11 = private unnamed_addr constant [32 x i8] c"void object_argument() [V = -5]\00", align 1

@.str.12 = private unnamed_addr constant [16 x i8] c"object_argument\00", align 1

@.str.13 = private unnamed_addr constant [113 x i8] c"auto deduced()::(anonymous class)::operator()(auto, int, auto...) const [auto:1 = unsigned int, auto:2 = <char>]\00", align 1

@.str.14 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

