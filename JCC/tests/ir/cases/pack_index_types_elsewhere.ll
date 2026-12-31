target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$sizes@UA@@F@@YAHXZ"()
  %t1 = call i32 @"??$make@UB@@H@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f@?$V@HH@@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i64 16 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$sizes@UA@@F@@YAHXZ"() comdat {
L0:
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca i16, align 2
  %v41 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i16 0, ptr %v40, align 2
  store ptr %v39, ptr %v41, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 4, %t1
  %t3 = sext i32 100 to i64
  %t4 = mul i64 2, %t3
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 8, %t6
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 10000 to i64
  %t10 = mul i64 2, %t9
  %t11 = add i64 %t8, %t10
  %t12 = sext i32 100000 to i64
  %t13 = mul i64 4, %t12
  %t14 = add i64 %t11, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

$"??$sizes@UA@@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$make@UB@@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = trunc i64 4 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 2 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 4 to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$make@UB@@H@@YAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?f@?$V@HH@@SAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 3, ptr %t0, align 4
  store ptr %t0, ptr %v52, align 8
  %t1 = call i32 @"lambda.0"(ptr %v50, i32 2)
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v53, align 4
  %t5 = load ptr, ptr %v52, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t5, i64 4)
  br label %L2
L2:
  %t7 = load i32, ptr %v53, align 4
  ret i32 %t7
}

$"?f@?$V@HH@@SAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

