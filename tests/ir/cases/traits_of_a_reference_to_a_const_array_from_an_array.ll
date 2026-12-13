target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [3 x i32], align 4
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 12, i1 false)
  store i32 1, ptr %v25, align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v25, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??$?0AEAY02H@?$Ref@AEAY02$$CBH@@QEAA@AEAY02H@Z"(ptr %v26, ptr %v25)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t5 = add nsw i32 %t3, %t4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = add nsw i32 %t5, %t6
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t8 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t9 = add nsw i32 %t7, %t8
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t10 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v27, align 4
  %t12 = load i32, ptr %v27, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = load ptr, ptr %v26, align 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$?0AEAY02H@?$Ref@AEAY02$$CBH@@QEAA@AEAY02H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0AEAY02H@?$Ref@AEAY02$$CBH@@QEAA@AEAY02H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

