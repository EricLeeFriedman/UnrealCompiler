target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?t@Plain@@2QBHB" = dso_local constant [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$StringRef@D@@QEAA@PEBDI@Z"(ptr %v32, ptr null, i32 0)
  %t1 = call ptr @"??0?$StringRef@_W@@QEAA@PEB_WI@Z"(ptr %v33, ptr @.str.0, i32 2)
  %t2 = load ptr, ptr %v32, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp eq i32 %t6, 0
  %t8 = getelementptr inbounds i8, ptr %v33, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul i32 %t9, 10
  %t11 = zext i1 %t7 to i32
  %t12 = add i32 %t11, %t10
  %t13 = sext i32 2 to i64
  %t14 = getelementptr inbounds i8, ptr @"?table@?$StringRef@D@@2QBDB", i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = mul nsw i32 %t16, 100
  %t18 = add i32 %t12, %t17
  %t19 = trunc i64 12 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add i32 %t18, %t20
  %t22 = trunc i64 16 to i32
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add i32 %t21, %t23
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr @"?t@Plain@@2QBHB", i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10000000
  %t30 = add i32 %t24, %t29
  ret i32 %t30
}

define linkonce_odr dso_local ptr @"??0?$StringRef@D@@QEAA@PEBDI@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v16, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ %t4, %L1 ], [ @"?emptyString@?$StringRef@D@@0QBDB", %L2 ]
  store ptr %t5, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load i32, ptr %v17, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$StringRef@D@@QEAA@PEBDI@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$StringRef@_W@@QEAA@PEB_WI@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v16, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ %t4, %L1 ], [ @"?emptyString@?$StringRef@_W@@0QB_WB", %L2 ]
  store ptr %t5, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load i32, ptr %v17, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$StringRef@_W@@QEAA@PEB_WI@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 120, i16 121, i16 0], align 2

$"?table@?$StringRef@D@@2QBDB" = comdat any

@"?table@?$StringRef@D@@2QBDB" = linkonce_odr dso_local constant [3 x i8] c"\01\02\03", comdat, align 1

$"?emptyString@?$StringRef@D@@0QBDB" = comdat any

@"?emptyString@?$StringRef@D@@0QBDB" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?emptyString@?$StringRef@_W@@0QB_WB" = comdat any

@"?emptyString@?$StringRef@_W@@0QB_WB" = linkonce_odr dso_local constant [2 x i8] c"\00\00", comdat, align 2

