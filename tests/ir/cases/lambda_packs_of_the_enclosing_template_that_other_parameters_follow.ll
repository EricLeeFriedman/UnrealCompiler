target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$Box@HJ@@SAHXZ"()
  %t1 = call i32 @"??$go2@H@?$Box@HJ@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?go@?$Box@HJ@@SAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@?0??go@?$Box@HJ@@SAHXZ@@?$Box@HJ@@SAHV<lambda_1>@?0??go@0@SAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

$"?go@?$Box@HJ@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$go2@H@?$Box@HJ@@SAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call3@V<lambda_1>@?0???$go2@H@?$Box@HJ@@SAHXZ@@?$Box@HJ@@SAHV<lambda_1>@?0???$go2@H@0@SAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$go2@H@?$Box@HJ@@SAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?sum2@@YAHHJ@Z"(i32 %t1, i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??go@?$Box@HJ@@SAHXZ@@?$Box@HJ@@SAHV<lambda_1>@?0??go@0@SAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v23 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v23, align 1
  store i32 1, ptr %m0, align 4
  store i32 2, ptr %m1, align 4
  %t0 = call i32 @"lambda.2"(ptr %v23, ptr %m0, ptr %m1)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??go@?$Box@HJ@@SAHXZ@@?$Box@HJ@@SAHV<lambda_1>@?0??go@0@SAHXZ@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  store ptr %a2, ptr %v36, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v36, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"?sum3@@YAHHJH@Z"(i32 %t1, i32 %t3, i32 %t5)
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$call3@V<lambda_1>@?0???$go2@H@?$Box@HJ@@SAHXZ@@?$Box@HJ@@SAHV<lambda_1>@?0???$go2@H@0@SAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  store i32 1, ptr %m0, align 4
  store i32 2, ptr %m1, align 4
  store i32 3, ptr %m2, align 4
  %t0 = call i32 @"lambda.3"(ptr %v27, ptr %m0, ptr %m1, ptr %m2)
  ret i32 %t0
}

$"??$call3@V<lambda_1>@?0???$go2@H@?$Box@HJ@@SAHXZ@@?$Box@HJ@@SAHV<lambda_1>@?0???$go2@H@0@SAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum2@@YAHHJ@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v11 = alloca i32, align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  store i32 %a1, ptr %v12, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?sum2@@YAHHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum3@@YAHHJH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  store i32 %a2, ptr %v16, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v16, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?sum3@@YAHHJH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

