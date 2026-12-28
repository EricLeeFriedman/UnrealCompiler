target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kinds@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v76 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v76, i8 0, i64 1, i1 false)
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v76, align 1
  %t1 = load i8, ptr %v76, align 1
  %t2 = trunc i8 %t1 to i1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t3 = zext i1 false to i32
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  %t5 = zext i1 %t2 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 1
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

define dso_local ptr @"??0Heap@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local void @"??1Heap@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 1, ptr %v80, align 4
  %t0 = call i32 @"?parse@S@@YA?AUReply@1@AEAU21@H@Z"(ptr %v80, i32 1)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  store i32 %t1, ptr %v81, align 4
  %t2 = load i32, ptr %v81, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"?parse@S@@YA?AUReply@1@AEAU21@H@Z"(ptr %v80, i32 0)
  store i32 %t4, ptr %m1, align 4
  %t5 = load i32, ptr %m1, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v81, align 4
  %t7 = load i32, ptr %v81, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = call i32 @"?twice@S@@YAHHH@Z"(i32 3, i32 2)
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t10, 2
  %t12 = mul nsw i32 1, 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?kinds@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = call ptr @"??0Heap@@QEAA@XZ"(ptr %m2)
  %t17 = load i32, ptr %m2, align 4
  %t18 = add nsw i32 %t15, %t17
  call void @"??1Heap@@QEAA@XZ"(ptr %m2)
  ret i32 %t18
}

define internal i32 @"?parse@S@@YA?AUReply@1@AEAU21@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %a0, ptr %v62, align 8
  store i32 %a1, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v62, align 8
  %t3 = call ptr @"?fail@S@@YAAEAUReply@1@AEAU21@I@Z"(ptr %t2, i32 5)
  br label %L3
L2:
  %t4 = load ptr, ptr %v62, align 8
  %t5 = call ptr @"?fail@S@@YAAEAUReply@1@AEAU21@I@Z"(ptr %t4, i32 1)
  br label %L3
L3:
  %t6 = phi ptr [ %t3, %L1 ], [ %t5, %L2 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t6, i64 4, i1 false)
  %t7 = load i32, ptr %m0, align 4
  ret i32 %t7
}

define internal i32 @"?twice@S@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal ptr @"?fail@S@@YAAEAUReply@1@AEAU21@I@Z"(ptr %a0, i32 %a1) {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %a0, ptr %v56, align 8
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load ptr, ptr %v56, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v56, align 8
  ret ptr %t4
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

