target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum@@3HA" = dso_local global i32 0, align 4

@"?g@@3HA" = dso_local global i32 43, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"?add@@YAHPEBD@Z"(ptr @.str.0)
  ret i32 %t0
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr @"?g4@@3HA", align 4
  ret void
}

@"?g4@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = call i32 @"?add@@YAHPEBD@Z"(ptr @.str.1)
  ret i32 %t0
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.2"(ptr %m0, i32 3)
  store i32 %t0, ptr @"?g5@@3HA", align 4
  ret void
}

@"?g5@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?add@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 5, ptr %v16, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v14, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  %t8 = add i32 %t4, %t7
  store i32 %t8, ptr %v16, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %v14, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v14, align 8
  br label %L1
L4:
  %t11 = load i32, ptr @"?sum@@3HA", align 4
  %t12 = mul i32 %t11, 7
  %t13 = load i32, ptr %v16, align 4
  %t14 = add i32 %t12, %t13
  %t15 = urem i32 %t14, 100003
  store i32 %t15, ptr @"?sum@@3HA", align 4
  ret i32 1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %t0 = trunc i64 51 to i32
  ret i32 %t0
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 5111, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

define dso_local i32 @"?f3@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  %v38 = alloca i8, align 1
  store i32 %a0, ptr %v36, align 4
  store i8 97, ptr %v38, align 1
  %t0 = load i8, ptr %v38, align 1
  %t1 = sext i8 %t0 to i32
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %t0 = call i32 @"?add@@YAHPEBD@Z"(ptr @.str.2)
  %t1 = trunc i64 52 to i32
  ret i32 %t1
}

define dso_local i32 @"?f4@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load atomic i32, ptr @"static.41.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.41.0.guard")
  %t4 = load atomic i32, ptr @"static.41.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v41 = getelementptr inbounds i8, ptr @"static.41.0", i64 0
  %t6 = call i32 @"lambda.4"(ptr %m0)
  store i32 %t6, ptr %v41, align 4
  call void @_Init_thread_footer(ptr @"static.41.0.guard")
  br label %L3
L3:
  %t7 = load i32, ptr @"static.41.0", align 4
  ret i32 %t7
}

define internal i32 @"lambda.6"(ptr %closure, i64 %a0) {
L0:
  %v45 = alloca i64, align 8
  store i64 %a0, ptr %v45, align 8
  %t0 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.3)
  ret i32 %t0
}

define internal i32 @"lambda.8"(ptr %closure, float %a0) {
L0:
  %v47 = alloca float, align 4
  store float %a0, ptr %v47, align 4
  %t0 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.4)
  ret i32 %t0
}

define dso_local i32 @"?f5@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = call i32 @"lambda.6"(ptr %m0, i64 3)
  store i32 %t0, ptr %v44, align 4
  %t1 = call i32 @"lambda.8"(ptr %m1, float 0x400C000000000000)
  store i32 %t1, ptr %v46, align 4
  %t2 = load i32, ptr %v44, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr %v46, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %t0 = trunc i64 46 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [13 x i32], align 4
  %v57 = alloca i32, align 4
  %t0 = call i32 @"lambda.9"(ptr %m0)
  store i32 %t0, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 52, i1 false)
  %t1 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t1, ptr %v56, align 4
  %t2 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 42, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v56, i64 8
  store i32 76, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v56, i64 12
  %t5 = load i32, ptr @"?g4@@3HA", align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v56, i64 16
  %t7 = load i32, ptr @"?g5@@3HA", align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v56, i64 20
  %t9 = load i32, ptr %v55, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v56, i64 24
  store i32 46, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v56, i64 28
  %t12 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v56, i64 32
  %t14 = call i32 @"?f2@@YAHH@Z"(i32 1)
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v56, i64 36
  %t16 = call i32 @"?f3@@YAHH@Z"(i32 1)
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v56, i64 40
  %t18 = call i32 @"?f4@@YAHH@Z"(i32 1)
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v56, i64 44
  %t20 = call i32 @"?f5@@YAHH@Z"(i32 1)
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v56, i64 48
  %t22 = call i32 @"??$f6@H@@YAHH@Z"(i32 1)
  store i32 %t22, ptr %t21, align 4
  store ptr %v56, ptr %m1, align 8
  %t23 = getelementptr inbounds i8, ptr %v56, i64 52
  store ptr %t23, ptr %m2, align 8
  br label %L1
L1:
  %t24 = load ptr, ptr %m1, align 8
  %t25 = load ptr, ptr %m2, align 8
  %t26 = icmp ne ptr %t24, %t25
  br i1 %t26, label %L2, label %L4
L2:
  %t27 = load ptr, ptr %m1, align 8
  %t28 = load i32, ptr %t27, align 4
  store i32 %t28, ptr %v57, align 4
  %t29 = load i32, ptr @"?sum@@3HA", align 4
  %t30 = mul i32 %t29, 7
  %t31 = load i32, ptr %v57, align 4
  %t32 = add i32 %t30, %t31
  %t33 = urem i32 %t32, 100003
  store i32 %t33, ptr @"?sum@@3HA", align 4
  br label %L3
L3:
  %t34 = load ptr, ptr %m1, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  store ptr %t35, ptr %m1, align 8
  br label %L1
L4:
  %t36 = load i32, ptr @"?sum@@3HA", align 4
  ret i32 %t36
}

define linkonce_odr dso_local i32 @"?len@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v19, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v19, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v19, align 4
  ret i32 %t8
}

$"?len@@YAHPEBD@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %t0 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.5)
  ret i32 %t0
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$f6@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 51, ptr %v52, align 4
  %t0 = call i32 @"lambda.10"(ptr %m0)
  store i32 %t0, ptr %v53, align 4
  %t1 = load i32, ptr %v52, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr %v53, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$f6@H@@YAHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [43 x i8] c"auto (anonymous class)::operator()() const\00", align 1

@.str.1 = private unnamed_addr constant [62 x i8] c"auto (anonymous class)::operator()(auto) const [x:auto = int]\00", align 1

@.str.2 = private unnamed_addr constant [52 x i8] c"auto f4(int)::(anonymous class)::operator()() const\00", align 1

@.str.3 = private unnamed_addr constant [86 x i8] c"auto f5(int)::(anonymous class)::operator()(auto) const [x:auto = unsigned long long]\00", align 1

@.str.4 = private unnamed_addr constant [73 x i8] c"auto f5(int)::(anonymous class)::operator()(auto) const [x:auto = float]\00", align 1

@.str.5 = private unnamed_addr constant [85 x i8] c"auto f6(int)::(anonymous class)::operator()()::(anonymous class)::operator()() const\00", align 1

@"static.41.0" = internal global i32 0, align 4

@"static.41.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

