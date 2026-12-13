target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  %v23 = alloca [8 x i8], align 8
  store i32 1, ptr %v22, align 4
  store ptr %v22, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @"??$push@V<lambda_1>@?0??run@@YAHXZ@@@YAXV<lambda_1>@?0??run@@YAHXZ@@Z"(i64 %t0)
  store ptr %v22, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t1 = load i64, ptr %m2, align 8
  call void @"??$push@V<lambda_2>@?0??run@@YAHXZ@@@YAXV<lambda_2>@?0??run@@YAHXZ@@Z"(i64 %t1)
  store ptr %v22, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v23, ptr align 8 %m4, i64 8, i1 false)
  %t2 = load i32, ptr %v22, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"??$give@V<lambda_3>@?0??run@@YAHXZ@@@YAHPEAV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %v23, i32 4)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$push@V<lambda_1>@?0??run@@YAHXZ@@@YAXV<lambda_1>@?0??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  store i64 %a0, ptr %v12, align 8
  store ptr %v12, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  call void @"lambda.1"(ptr %t0)
  call void @"lambda.1"(ptr %v12)
  ret void
}

$"??$push@V<lambda_1>@?0??run@@YAHXZ@@@YAXV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$push@V<lambda_2>@?0??run@@YAHXZ@@@YAXV<lambda_2>@?0??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  store i64 %a0, ptr %v12, align 8
  store ptr %v12, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  call void @"lambda.2"(ptr %t0)
  call void @"lambda.2"(ptr %v12)
  ret void
}

$"??$push@V<lambda_2>@?0??run@@YAHXZ@@@YAXV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$give@V<lambda_3>@?0??run@@YAHXZ@@@YAHPEAV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %v18, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %v17, align 8
  %t4 = load i32, ptr %v18, align 4
  %t5 = call i32 @"lambda.0"(ptr %t3, i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$give@V<lambda_3>@?0??run@@YAHXZ@@@YAHPEAV<lambda_3>@?0??run@@YAHXZ@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

