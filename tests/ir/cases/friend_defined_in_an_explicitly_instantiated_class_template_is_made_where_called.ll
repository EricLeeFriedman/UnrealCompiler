target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v36 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v36)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"?GetMember@@YAPEQA@@HUFXTag@@@Z"(i8 %t1)
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v36, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, 5
  br i1 %t6, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t7 = load i8, ptr %m1, align 1
  %t8 = call i32 @"?GetMember@@YAPEQA@@HUFYTag@@@Z"(i8 %t7)
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %v36, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp eq i32 %t11, 6
  br label %L2
L2:
  %t13 = phi i1 [ false, %L0 ], [ %t12, %L1 ]
  br i1 %t13, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t14 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 6, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?GetMember@@YAPEQA@@HUFXTag@@@Z"(i8 %a0) comdat {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  ret i32 0
}

$"?GetMember@@YAPEQA@@HUFXTag@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetMember@@YAPEQA@@HUFYTag@@@Z"(i8 %a0) comdat {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  ret i32 4
}

$"?GetMember@@YAPEQA@@HUFYTag@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

