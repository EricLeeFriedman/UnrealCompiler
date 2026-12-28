target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca [2 x i32], align 4
  %v48 = alloca [16 x i8], align 8
  %v49 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  store i32 1, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0?$View@D@@QEAA@PEBD@Z"(ptr %v48, ptr @.str.0)
  %t2 = call ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %v49, ptr @.str.1)
  %t3 = call i32 @"??$length@D@@YAHPEBD@Z"(ptr @.str.2)
  %t4 = call i32 @"??$length@_W@@YAHPEB_W@Z"(ptr @.str.3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$length@H@@YAHPEBH@Z"(ptr %v47)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v48, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v49, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"??$sized@H@@YAHH@Z"(i32 5)
  %t19 = add nsw i32 %t17, %t18
  %t20 = call i32 @"??$sized@I@@YAHI@Z"(i32 7)
  %t21 = add nsw i32 %t19, %t20
  %t22 = trunc i32 9 to i16
  %t23 = call i32 @"??$sized@F@@YAHF@Z"(i16 %t22)
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"??$sized@_J@@YAH_J@Z"(i64 11)
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0?$View@D@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v44, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v44, align 8
  %t5 = call i32 @"??$length@D@@YAHPEBD@Z"(ptr %t4)
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$View@D@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v44, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v44, align 8
  %t5 = call i32 @"??$length@_W@@YAHPEB_W@Z"(ptr %t4)
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$View@_W@@QEAA@PEB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$length@D@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 0, ptr %v25, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L3:
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %v25, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load i32, ptr %v25, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v25, align 4
  br label %L3
L5:
  br label %L2
L2:
  %t10 = load i32, ptr %v25, align 4
  ret i32 %t10
}

$"??$length@D@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$length@_W@@YAHPEB_W@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 0, ptr %v25, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L3:
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %v25, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 2
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i16, ptr %t6, align 2
  %t8 = icmp ne i16 %t7, 0
  br i1 %t8, label %L4, label %L5
L4:
  %t9 = load i32, ptr %v25, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v25, align 4
  br label %L3
L5:
  br label %L2
L2:
  %t11 = load i32, ptr %v25, align 4
  ret i32 %t11
}

$"??$length@_W@@YAHPEB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$length@H@@YAHPEBH@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$length@H@@YAHPEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$sized@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@I@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$sized@I@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@F@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v35 = alloca i16, align 2
  store i16 %a0, ptr %v35, align 2
  %t0 = load i16, ptr %v35, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"??$sized@F@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v35 = alloca i64, align 8
  store i64 %a0, ptr %v35, align 8
  %t0 = load i64, ptr %v35, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"??$sized@_J@@YAH_J@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [7 x i16] [i16 119, i16 105, i16 100, i16 101, i16 33, i16 33, i16 0], align 2

@.str.2 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.3 = private unnamed_addr constant [3 x i16] [i16 100, i16 101, i16 0], align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

