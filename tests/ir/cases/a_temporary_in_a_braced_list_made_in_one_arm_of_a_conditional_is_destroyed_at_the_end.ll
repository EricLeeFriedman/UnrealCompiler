target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = dso_local global i32 0, align 4

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?Format@@YAHPEBDV?$initializer_list@UArg@@@std@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v43, align 8
  %t5 = call ptr @"?begin@?$initializer_list@UArg@@@std@@QEBAPEBUArg@@XZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?pick@@YAH_NAEBUStr@@H@Z"(i1 zeroext %a0, ptr %a1, i32 %a2) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [48 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %m8 = alloca [8 x i8], align 8
  %v45 = alloca i8, align 1
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v45, align 1
  store ptr %a1, ptr %v46, align 8
  store i32 %a2, ptr %v47, align 4
  %t1 = load i8, ptr %v45, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v47, align 4
  %t4 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %m1, i32 %t3)
  store i8 1, ptr %m2, align 1
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t5, align 8
  %t6 = call i32 @"?Format@@YAHPEBDV?$initializer_list@UArg@@@std@@@Z"(ptr @.str.0, ptr %m0)
  br label %L3
L2:
  %t7 = load ptr, ptr %v46, align 8
  %t8 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %m5, ptr %t7)
  %t9 = call ptr @"??0Arg@@QEAA@UStr@@@Z"(ptr %m4, ptr %m5)
  store i8 1, ptr %m6, align 1
  %t10 = getelementptr inbounds i8, ptr %m4, i64 24
  %t11 = load i32, ptr %v47, align 4
  %t12 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %t10, i32 %t11)
  store i8 1, ptr %m7, align 1
  store ptr %t10, ptr %m8, align 8
  store ptr %m4, ptr %m3, align 8
  %t13 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t13, align 8
  %t14 = call i32 @"?Format@@YAHPEBDV?$initializer_list@UArg@@@std@@@Z"(ptr @.str.1, ptr %m3)
  br label %L3
L3:
  %t15 = phi i32 [ %t6, %L1 ], [ %t14, %L2 ]
  %t16 = load i8, ptr %m7, align 1
  %t17 = icmp ne i8 %t16, 0
  br i1 %t17, label %L4, label %L5
L4:
  %t18 = load ptr, ptr %m8, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  call void @"??1Str@@QEAA@XZ"(ptr %t19)
  store i8 0, ptr %m7, align 1
  br label %L5
L5:
  %t20 = load i8, ptr %m6, align 1
  %t21 = icmp ne i8 %t20, 0
  br i1 %t21, label %L6, label %L7
L6:
  %t22 = getelementptr inbounds i8, ptr %m4, i64 16
  call void @"??1Str@@QEAA@XZ"(ptr %t22)
  store i8 0, ptr %m6, align 1
  br label %L7
L7:
  %t23 = load i8, ptr %m2, align 1
  %t24 = icmp ne i8 %t23, 0
  br i1 %t24, label %L8, label %L9
L8:
  %t25 = getelementptr inbounds i8, ptr %m1, i64 16
  call void @"??1Str@@QEAA@XZ"(ptr %t25)
  store i8 0, ptr %m2, align 1
  br label %L9
L9:
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  %t0 = call ptr @"??0Str@@QEAA@XZ"(ptr %v50)
  %t1 = call i32 @"?pick@@YAH_NAEBUStr@@H@Z"(i1 zeroext true, ptr %v50, i32 3)
  store i32 %t1, ptr %v51, align 4
  %t2 = call i32 @"?pick@@YAH_NAEBUStr@@H@Z"(i1 zeroext false, ptr %v50, i32 4)
  store i32 %t2, ptr %v52, align 4
  %t3 = load i32, ptr %v51, align 4
  %t4 = mul nsw i32 %t3, 100000
  %t5 = load i32, ptr %v52, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?live@@3HA", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?ended@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  call void @"??1Str@@QEAA@XZ"(ptr %v50)
  ret i32 %t12
}

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UArg@@@std@@QEBAPEBUArg@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UArg@@@std@@QEBAPEBUArg@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v38, align 4
  %t4 = sext i32 %t3 to i64
  store i64 %t4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = call ptr @"??0Str@@QEAA@XZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Arg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Str@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@UStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = load ptr, ptr %v40, align 8
  %t6 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  call void @"??1Str@@QEAA@XZ"(ptr %a0)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Arg@@QEAA@UStr@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?live@@3HA", ptr %t1, align 8
  %t2 = load i32, ptr @"?live@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?live@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

