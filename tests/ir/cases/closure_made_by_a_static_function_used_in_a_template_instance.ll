target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@H@inst@@SAHXZ"()
  ret i32 %t0
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v18 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %v23, align 4
  %t4 = load i32, ptr %v24, align 4
  %t5 = icmp eq i32 %t3, %t4
  ret i1 %t5
}

define linkonce_odr dso_local void @"?make_counter@inst@@SA@AEAH@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"?make_counter@inst@@SA@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@inst@@SAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  call void @"?make_counter@inst@@SA@AEAH@Z"(ptr sret([8 x i8]) align 8 %m1, ptr %v25)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$use@V<lambda_1>@?0??make_counter@inst@@SA@AEAH@Z@@@YAHV<lambda_1>@?0??make_counter@inst@@SA@AEAH@Z@H@Z"(i64 %t0, i32 3)
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$call@H@inst@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$use@V<lambda_1>@?0??make_counter@inst@@SA@AEAH@Z@@@YAHV<lambda_1>@?0??make_counter@inst@@SA@AEAH@Z@H@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  %v13 = alloca i32, align 4
  store i64 %a0, ptr %v12, align 8
  store i32 %a1, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v13, align 4
  %t2 = call zeroext i1 @"lambda.0"(ptr %v12, i32 %t0, i32 %t1)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$use@V<lambda_1>@?0??make_counter@inst@@SA@AEAH@Z@@@YAHV<lambda_1>@?0??make_counter@inst@@SA@AEAH@Z@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

