target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?len@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %v13, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v13, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v13, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v13, align 4
  ret i32 %t8
}

define dso_local i32 @"?wlen@@YAHPEB_W@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = icmp ne i16 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v16, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v16, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v16, align 4
  ret i32 %t9
}

define dso_local i32 @"?free_fn@@YAHXZ"() {
L0:
  %t0 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.0)
  %t1 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run0@@YAHXZ"() {
L0:
  %v24 = alloca [1 x i8], align 1
  %t0 = call i32 @"?name@Cls@NS@@QEAAHXZ"(ptr %v24)
  %t1 = call i32 @"?free_fn@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10000
  %t3 = add nsw i32 %t0, %t2
  call void @"??1Cls@NS@@QEAA@XZ"(ptr %v24)
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.2)
  ret i32 %t0
}

define dso_local i32 @"?in_lambda@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run0@@YAHXZ"()
  %t1 = call i32 @"?in_lambda@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?name@Cls@NS@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.3)
  %t1 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.4)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?name@Cls@NS@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Cls@NS@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Cls@NS@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [8 x i8] c"free_fn\00", align 1

@.str.1 = private unnamed_addr constant [8 x i8] c"free_fn\00", align 1

@.str.2 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"name\00", align 1

@.str.4 = private unnamed_addr constant [14 x i8] c"NS::Cls::name\00", align 1

