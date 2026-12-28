target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, float %a0) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca float, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v32, align 8
  store float %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, float %a0) {
L0:
  %v34 = alloca float, align 4
  store float %a0, ptr %v34, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v30 = alloca [2 x float], align 4
  %v31 = alloca [2 x [4 x i8]], align 4
  %v32 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v30, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v30, i64 %t4
  call void @"?Destroy@?$RF@M@@SAXPEBM0@Z"(ptr %v30, ptr %t5)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v31, i64 %t7
  call void @"?Destroy@?$RF@UU@@@@SAXPEBUU@@0@Z"(ptr %v31, ptr %t8)
  store i32 0, ptr %v32, align 4
  store ptr %v32, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t9 = load i64, ptr %m0, align 8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v30, i64 %t11
  call void @"??$for_each_@PEAMV<lambda_1>@?1??run@@YAHXZ@@@YA?AV<lambda_1>@?1??run@@YAHXZ@PEAM0V0?1??1@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %m2, ptr %v30, ptr %t12, i64 %t9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t13 = load i8, ptr %m3, align 1
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v30, i64 %t15
  %t17 = call i8 @"??$for_each_@PEAMV<lambda_2>@?1??run@@YAHXZ@@@YA?AV<lambda_2>@?1??run@@YAHXZ@PEAM0V0?1??1@YAHXZ@@Z"(ptr %v30, ptr %t16, i8 %t13)
  store i8 %t17, ptr %m5, align 1
  %t18 = load i32, ptr %v32, align 4
  ret i32 %t18
}

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret void
}

define linkonce_odr dso_local void @"?Destroy@?$RF@M@@SAXPEBM0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i8 @"??$for_each_@PEBMV<lambda_1>@?1??Destroy@?$RF@M@@SAXPEBM0@Z@@@YA?AV<lambda_1>@?1??Destroy@?$RF@M@@SAXPEBM0@Z@00V0?1??12@SAX00@Z@@Z"(ptr %t2, ptr %t1, i8 %t0)
  store i8 %t3, ptr %m2, align 1
  ret void
}

$"?Destroy@?$RF@M@@SAXPEBM0@Z" = comdat any

define internal void @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret void
}

define linkonce_odr dso_local void @"?Destroy@?$RF@UU@@@@SAXPEBUU@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i8 @"??$for_each_@PEBUU@@V<lambda_1>@?1??Destroy@?$RF@UU@@@@SAXPEBU1@0@Z@@@YA?AV<lambda_1>@?1??Destroy@?$RF@UU@@@@SAXPEBUU@@0@Z@00V0?1??12@SAX00@Z@@Z"(ptr %t2, ptr %t1, i8 %t0)
  store i8 %t3, ptr %m2, align 1
  ret void
}

$"?Destroy@?$RF@UU@@@@SAXPEBUU@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$for_each_@PEAMV<lambda_1>@?1??run@@YAHXZ@@@YA?AV<lambda_1>@?1??run@@YAHXZ@PEAM0V0?1??1@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  store i64 %a2, ptr %v15, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = load float, ptr %t3, align 4
  call void @"lambda.0"(ptr %v15, float %t4)
  br label %L3
L3:
  %t5 = load ptr, ptr %v13, align 8
  %t6 = mul i64 1, 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  store ptr %t7, ptr %v13, align 8
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v15, i64 8, i1 false)
  ret void
}

$"??$for_each_@PEAMV<lambda_1>@?1??run@@YAHXZ@@@YA?AV<lambda_1>@?1??run@@YAHXZ@PEAM0V0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$for_each_@PEAMV<lambda_2>@?1??run@@YAHXZ@@@YA?AV<lambda_2>@?1??run@@YAHXZ@PEAM0V0?1??1@YAHXZ@@Z"(ptr %a0, ptr %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  store i8 %a2, ptr %v15, align 1
  br label %L1
L1:
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = load float, ptr %t3, align 4
  call void @"lambda.1"(ptr %v15, float %t4)
  br label %L3
L3:
  %t5 = load ptr, ptr %v13, align 8
  %t6 = mul i64 1, 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  store ptr %t7, ptr %v13, align 8
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v15, i64 1, i1 false)
  %t8 = load i8, ptr %m0, align 1
  ret i8 %t8
}

$"??$for_each_@PEAMV<lambda_2>@?1??run@@YAHXZ@@@YA?AV<lambda_2>@?1??run@@YAHXZ@PEAM0V0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$for_each_@PEBMV<lambda_1>@?1??Destroy@?$RF@M@@SAXPEBM0@Z@@@YA?AV<lambda_1>@?1??Destroy@?$RF@M@@SAXPEBM0@Z@00V0?1??12@SAX00@Z@@Z"(ptr %a0, ptr %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  store i8 %a2, ptr %v15, align 1
  br label %L1
L1:
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v13, align 8
  call void @"lambda.2"(ptr %v15, ptr %t3)
  br label %L3
L3:
  %t4 = load ptr, ptr %v13, align 8
  %t5 = mul i64 1, 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store ptr %t6, ptr %v13, align 8
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v15, i64 1, i1 false)
  %t7 = load i8, ptr %m0, align 1
  ret i8 %t7
}

$"??$for_each_@PEBMV<lambda_1>@?1??Destroy@?$RF@M@@SAXPEBM0@Z@@@YA?AV<lambda_1>@?1??Destroy@?$RF@M@@SAXPEBM0@Z@00V0?1??12@SAX00@Z@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$for_each_@PEBUU@@V<lambda_1>@?1??Destroy@?$RF@UU@@@@SAXPEBU1@0@Z@@@YA?AV<lambda_1>@?1??Destroy@?$RF@UU@@@@SAXPEBUU@@0@Z@00V0?1??12@SAX00@Z@@Z"(ptr %a0, ptr %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  store i8 %a2, ptr %v15, align 1
  br label %L1
L1:
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v13, align 8
  call void @"lambda.3"(ptr %v15, ptr %t3)
  br label %L3
L3:
  %t4 = load ptr, ptr %v13, align 8
  %t5 = mul i64 1, 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store ptr %t6, ptr %v13, align 8
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v15, i64 1, i1 false)
  %t7 = load i8, ptr %m0, align 1
  ret i8 %t7
}

$"??$for_each_@PEBUU@@V<lambda_1>@?1??Destroy@?$RF@UU@@@@SAXPEBU1@0@Z@@@YA?AV<lambda_1>@?1??Destroy@?$RF@UU@@@@SAXPEBUU@@0@Z@00V0?1??12@SAX00@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

