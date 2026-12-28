target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$05@Checked@@QEAA@AEAY05$$CBD@Z"(ptr %m0, ptr @.str.0)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"?Length@@YAHUChecked@@@Z"(i64 %t1)
  store i32 %t2, ptr %v40, align 4
  %t3 = call ptr @"??$?0$03@Checked@@QEAA@AEAY03$$CBD@Z"(ptr %m1, ptr @.str.1)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"?Length@@YAHUChecked@@@Z"(i64 %t4)
  store i32 %t5, ptr %v41, align 4
  %t6 = call ptr @"??0Doubled@@QEAA@H@Z"(ptr %v42, i32 21)
  %t7 = load i32, ptr %v40, align 4
  %t8 = icmp eq i32 %t7, 5
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i32, ptr %v41, align 4
  %t10 = icmp eq i32 %t9, 3
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = load i32, ptr %v42, align 4
  %t13 = icmp eq i32 %t12, 42
  br label %L4
L4:
  %t14 = phi i1 [ false, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t15 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0$05@Checked@@QEAA@AEAY05$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$05@Checked@@QEAA@AEAY05$$CBD@Z" = comdat any

define internal i32 @"?Length@@YAHUChecked@@@Z"(i64 %a0) {
L0:
  %v36 = alloca [8 x i8], align 8
  %v38 = alloca i32, align 4
  store i64 %a0, ptr %v36, align 8
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %v38, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v38, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v38, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v38, align 4
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$?0$03@Checked@@QEAA@AEAY03$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$03@Checked@@QEAA@AEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Doubled@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Doubled@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

