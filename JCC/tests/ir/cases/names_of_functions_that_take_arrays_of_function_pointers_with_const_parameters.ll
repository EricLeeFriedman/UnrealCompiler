target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHQEAP6AXQEAH@Z@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?b@@YAHQEAP6AXQEAH@Z@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?c@@YAHQEBQ6AXQEAH@Z@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?d@@YAHQEAP6AXQEAH@Z@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?f@@YAHQEBQ6AHQEAHH@Z@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHQEAY02P6AHQEAH@Z@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?h@@YAHQEAP8S@@EAAXQEAH@ZQEAPEAP6AXP6AX0@Z@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v39, align 8
  %t3 = icmp ne ptr %t2, null
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [3 x ptr], align 8
  %v51 = alloca [3 x ptr], align 8
  %v54 = alloca [2 x ptr], align 8
  %v57 = alloca [3 x ptr], align 8
  %v59 = alloca [2 x [3 x ptr]], align 8
  %v61 = alloca [3 x ptr], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 24, i1 false)
  %t0 = call i32 @"?a@@YAHQEAP6AXQEAH@Z@Z"(ptr %v49)
  %t1 = call i32 @"?b@@YAHQEAP6AXQEAH@Z@Z"(ptr %v49)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?c@@YAHQEBQ6AXQEAH@Z@Z"(ptr %v49)
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?d@@YAHQEAP6AXQEAH@Z@Z"(ptr %v49)
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?f@@YAHQEBQ6AHQEAHH@Z@Z"(ptr %v57)
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?g@@YAHQEAY02P6AHQEAH@Z@Z"(ptr %v59)
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?h@@YAHQEAP8S@@EAAXQEAH@ZQEAPEAP6AXP6AX0@Z@Z@Z"(ptr %v51, ptr %v54)
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$t@H@@YAHQEAP6AHQEAH@ZQEAY02H@Z"(ptr %v61, ptr null)
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$t@H@@YAHQEAP6AHQEAH@ZQEAY02H@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v44, align 8
  %t3 = icmp eq ptr %t2, null
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

$"??$t@H@@YAHQEAP6AHQEAH@ZQEAY02H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

