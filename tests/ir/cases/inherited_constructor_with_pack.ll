target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v39 = alloca [40 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 40, i1 false)
  store ptr null, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  store ptr null, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v39, i64 16
  store ptr null, ptr %m0, align 8
  %t2 = call ptr @"??$?0$$T@?$Arr@PEAH$01@@QEAA@W4EInPlace@@$$QEA$$T@Z"(ptr %t1, i32 0, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %v39, i64 32
  store i32 7, ptr %m1, align 4
  %t4 = call ptr @"??$?0H@?$Arr@H$01@@QEAA@W4EInPlace@@$$QEAH@Z"(ptr %t3, i32 0, ptr %m1)
  %t5 = getelementptr inbounds i8, ptr %v39, i64 32
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v39, i64 16
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = icmp eq ptr %t14, null
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t17 = add nsw i32 %t9, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$?0$$T@?$Arr@PEAH$01@@QEAA@W4EInPlace@@$$QEA$$T@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v25, align 4
  %t3 = icmp slt i32 %t2, 2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v42, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v25, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  store ptr %t5, ptr %t10, align 8
  br label %L3
L3:
  %t11 = load i32, ptr %v25, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v25, align 4
  br label %L1
L4:
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$?0$$T@?$Arr@PEAH$01@@QEAA@W4EInPlace@@$$QEA$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$Arr@H$01@@QEAA@W4EInPlace@@$$QEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v25, align 4
  %t3 = icmp slt i32 %t2, 2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v42, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v25, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  store i32 %t5, ptr %t10, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v25, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v25, align 4
  br label %L1
L4:
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$?0H@?$Arr@H$01@@QEAA@W4EInPlace@@$$QEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

