target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?count@@YAHPEAUN@@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v15, align 8
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v15, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v17, align 4
  br label %L3
L3:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %v15, align 8
  br label %L1
L4:
  %t6 = load i32, ptr %v17, align 4
  ret i32 %t6
}

define dso_local i32 @"?is_null@@YAHPEAUN@@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [16 x i8], align 8
  %v22 = alloca [16 x i8], align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v21, i8 0, i64 16, i1 false)
  store ptr null, ptr %v21, align 8
  %t0 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 16, i1 false)
  store ptr %v21, ptr %v22, align 8
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  store i32 2, ptr %t1, align 4
  store ptr null, ptr %v23, align 8
  store i64 0, ptr %v24, align 8
  %t2 = call i32 @"?count@@YAHPEAUN@@@Z"(ptr %v22)
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v23, align 8
  %t5 = call i32 @"?is_null@@YAHPEAUN@@@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"?is_null@@YAHPEAUN@@@Z"(ptr %v22)
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i64, ptr %v24, align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

