target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v12 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?iota_gen@@3V<lambda_1>@0?A0x74C3D617@@B", ptr align 4 %m0, i64 4, i1 false)
  ret void
}

@"?iota_gen@@3V<lambda_1>@0?A0x74C3D617@@B" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@H@inst@@SAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$call@H@inst@@SAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?iota_gen@@3V<lambda_1>@0?A0x74C3D617@@B", i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$use@V<lambda_1>@iota_gen@?A0x74C3D617@@@@YAHV<lambda_1>@iota_gen@?A0x74C3D617@@@Z"(i32 %t0)
  ret i32 %t1
}

$"??$call@H@inst@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$use@V<lambda_1>@iota_gen@?A0x74C3D617@@@@YAHV<lambda_1>@iota_gen@?A0x74C3D617@@@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = call i32 @"lambda.0"(ptr %v14)
  %t1 = call i32 @"lambda.0"(ptr %v14)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.0"(ptr %v14)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$use@V<lambda_1>@iota_gen@?A0x74C3D617@@@@YAHV<lambda_1>@iota_gen@?A0x74C3D617@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

