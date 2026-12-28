target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = dso_local global i32 0, align 4

@"?store@@3PAUStr@@A" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.1 }>, align 16

@"?cfg@@3UCfg@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?G@@3PEAUCfg@@EA" = dso_local global <{ ptr }> <{ ptr @"?cfg@@3UCfg@@A" }>, align 8

define dso_local i32 @"?loop@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  store i32 0, ptr %v33, align 4
  %t0 = load ptr, ptr @"?G@@3PEAUCfg@@EA", align 8
  call void @"?Get@Cfg@@QEAA?AUArr@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %m0)
  %t1 = call ptr @"?begin@Arr@@QEBAPEAUStr@@XZ"(ptr %m0)
  store ptr %t1, ptr %m1, align 8
  %t2 = call ptr @"?end@Arr@@QEBAPEAUStr@@XZ"(ptr %m0)
  store ptr %t2, ptr %m2, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m1, align 8
  %t4 = load ptr, ptr %m2, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m1, align 8
  store ptr %t6, ptr %v34, align 8
  %t7 = load i32, ptr @"?live@@3HA", align 4
  %t8 = icmp eq i32 %t7, 1
  %t9 = load ptr, ptr %v34, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = icmp ne ptr %t11, null
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = zext i1 %t8 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = load i32, ptr %v33, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v33, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m1, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 16
  store ptr %t20, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1Arr@@QEAA@XZ"(ptr %m0)
  %t21 = load i32, ptr %v33, align 4
  %t22 = load i32, ptr @"?live@@3HA", align 4
  %t23 = icmp eq i32 %t22, 0
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 100
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define dso_local i32 @"?early@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %t0 = load ptr, ptr @"?G@@3PEAUCfg@@EA", align 8
  call void @"?Get@Cfg@@QEAA?AUArr@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %m0)
  %t1 = call ptr @"?begin@Arr@@QEBAPEAUStr@@XZ"(ptr %m0)
  store ptr %t1, ptr %m1, align 8
  %t2 = call ptr @"?end@Arr@@QEBAPEAUStr@@XZ"(ptr %m0)
  store ptr %t2, ptr %m2, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m1, align 8
  %t4 = load ptr, ptr %m2, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m1, align 8
  store ptr %t6, ptr %v36, align 8
  %t7 = load ptr, ptr %v36, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load i32, ptr @"?live@@3HA", align 4
  call void @"??1Arr@@QEAA@XZ"(ptr %m0)
  ret i32 %t11
L6:
  br label %L3
L3:
  %t12 = load ptr, ptr %m1, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  store ptr %t13, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1Arr@@QEAA@XZ"(ptr %m0)
  %t14 = sub nsw i32 0, 1
  ret i32 %t14
}

define dso_local i32 @"?after@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %t0 = load ptr, ptr @"?G@@3PEAUCfg@@EA", align 8
  call void @"?Get@Cfg@@QEAA?AUArr@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %m0)
  %t1 = call ptr @"?begin@Arr@@QEBAPEAUStr@@XZ"(ptr %m0)
  store ptr %t1, ptr %m1, align 8
  %t2 = call ptr @"?end@Arr@@QEBAPEAUStr@@XZ"(ptr %m0)
  store ptr %t2, ptr %m2, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m1, align 8
  %t4 = load ptr, ptr %m2, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m1, align 8
  store ptr %t6, ptr %v38, align 8
  %t7 = load ptr, ptr %v38, align 8
  br label %L4
L3:
  %t8 = load ptr, ptr %m1, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 16
  store ptr %t9, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1Arr@@QEAA@XZ"(ptr %m0)
  %t10 = load i32, ptr @"?live@@3HA", align 4
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?loop@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?early@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?after@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?live@@3HA", align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"?Get@Cfg@@QEAA?AUArr@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Arr@@QEAA@PEAUStr@@H@Z"(ptr %ret, ptr @"?store@@3PAUStr@@A", i32 2)
  ret void
}

$"?Get@Cfg@@QEAA?AUArr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Arr@@QEBAPEAUStr@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@Arr@@QEBAPEAUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Arr@@QEBAPEAUStr@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  ret ptr %t7
}

$"?end@Arr@@QEBAPEAUStr@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Arr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@PEAUStr@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v21, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr @"?live@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?live@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Arr@@QEAA@PEAUStr@@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i16] [i16 97, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 98, i16 0], align 2

