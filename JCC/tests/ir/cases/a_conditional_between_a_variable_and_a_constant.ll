target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [12 x i8], align 4
  %v31 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  store i32 1, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 9, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 40, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  store i32 2, ptr %v31, align 4
  %t2 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 9, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 50, ptr %t3, align 4
  %t4 = call i32 @"?release@Det@@QEAAIXZ"(ptr %v30)
  %t5 = call i32 @"?release@Det@@QEAAIXZ"(ptr %v31)
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?pick@Det@@QEAAH_N@Z"(ptr %v30, i1 zeroext true)
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?pick@Det@@QEAAH_N@Z"(ptr %v30, i1 zeroext false)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?pick2@Det@@QEAAH_N@Z"(ptr %v31, i1 zeroext true)
  %t15 = mul nsw i32 %t14, 5
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?pick2@Det@@QEAAH_N@Z"(ptr %v31, i1 zeroext false)
  %t18 = mul nsw i32 %t17, 1000000
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"?release@Det@@QEAAIXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v26 = alloca [8 x i8], align 4
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load i32, ptr %v26, align 4
  %t2 = icmp ne i32 %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr %v26, i64 4
  br label %L3
L2:
  store i32 65535, ptr %m0, align 4
  br label %L3
L3:
  %t4 = phi ptr [ %t3, %L1 ], [ %m0, %L2 ]
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v27, align 4
  %t6 = load i32, ptr %v27, align 4
  ret i32 %t6
}

$"?release@Det@@QEAAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?pick@Det@@QEAAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v22, align 1
  %t1 = load i8, ptr %v22, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ %t4, %L1 ], [ @"?Small@Det@@2HB", %L2 ]
  store ptr %t5, ptr %v28, align 8
  %t6 = load ptr, ptr %v28, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"?pick@Det@@QEAAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick2@Det@@QEAAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v24 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v24, align 1
  %t1 = load i8, ptr %v24, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  store i32 3, ptr %m0, align 4
  br label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  br label %L3
L3:
  %t5 = phi ptr [ %m0, %L1 ], [ %t4, %L2 ]
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  ret i32 %t7
}

$"?pick2@Det@@QEAAH_N@Z" = comdat any

$"?Small@Det@@2HB" = comdat any

@"?Small@Det@@2HB" = linkonce_odr dso_local constant i32 3, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

