target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport void @"?OnThread@PromiseUtil@@SA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$make@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@@YA?AU?$box@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t1)
  ret void
}

define dso_local void @"?Twice@PromiseUtil@@SA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) noinline {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$make@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@@YA?AU?$box@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t1)
  ret void
}

define dso_local i32 @"?plus_one@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  %t4 = mul nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  call void @"?OnThread@PromiseUtil@@SA@H@Z"(ptr sret([4 x i8]) align 4 %v35, i32 4)
  call void @"?Twice@PromiseUtil@@SA@H@Z"(ptr sret([4 x i8]) align 4 %v36, i32 5)
  %t0 = call i32 @"lambda.2"(ptr %v35, ptr @"?plus_one@@YAHH@Z")
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.3"(ptr %v36, ptr @"?plus_one@@YAHH@Z")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@@YA?AU?$box@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v17, i64 4, i1 false)
  ret void
}

$"??$make@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@@YA?AU?$box@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@@V<lambda_1>@?1??OnThread@PromiseUtil@@SA@H@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@@YA?AU?$box@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v17, i64 4, i1 false)
  ret void
}

$"??$make@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@@YA?AU?$box@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@@V<lambda_1>@?1??Twice@PromiseUtil@@SA@H@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

