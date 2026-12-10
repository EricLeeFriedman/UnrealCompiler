target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?Flip@@YA_NPEBD_N@Z"(ptr @.str.0, i1 zeroext true)
  %t1 = call zeroext i1 @"?Flip@@YA_NPEBD_N@Z"(ptr @.str.1, i1 zeroext true)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

define internal zeroext i1 @"?Flip@@YA_NPEBD_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i8, align 1
  %v23 = alloca [8 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v21, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v23, i8 0, i64 8, i1 false)
  %t1 = load ptr, ptr %v20, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  store i8 %t4, ptr %v23, align 1
  %t5 = getelementptr inbounds i8, ptr %v23, i64 1
  %t6 = trunc i32 0 to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = load i8, ptr %v21, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = call zeroext i1 @"?Toggle@Ch@@SA_NPEBD_N@Z"(ptr %v23, i1 zeroext %t8)
  ret i1 %t9
}

define linkonce_odr dso_local zeroext i1 @"?Toggle@Ch@@SA_NPEBD_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i8, align 1
  store ptr %a0, ptr %v17, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v18, align 1
  %t1 = load ptr, ptr %v17, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = sext i8 97 to i32
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i8, ptr %v18, align 1
  %t9 = trunc i8 %t8 to i1
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  ret i1 %t10
}

$"?Toggle@Ch@@SA_NPEBD_N@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

