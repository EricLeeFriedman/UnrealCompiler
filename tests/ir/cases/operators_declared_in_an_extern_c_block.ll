target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"plain_c"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [8 x i8], align 4
  %v25 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 8, i1 false)
  store i32 1, ptr %v24, align 4
  %t0 = getelementptr inbounds i8, ptr %v24, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  store i32 1, ptr %v25, align 4
  %t1 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = call zeroext i1 @"??8@YA_NAEBUG@@0@Z"(ptr %v24, ptr %v24)
  %t3 = call zeroext i1 @"??9@YA_NAEBUG@@0@Z"(ptr %v24, ptr %v25)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t2 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call i32 @"plain_c"(i32 4)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUG@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v15, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v16, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t7, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  ret i1 %t12
}

$"??8@YA_NAEBUG@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9@YA_NAEBUG@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUG@@0@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9@YA_NAEBUG@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

