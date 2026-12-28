target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?on_value@@YA@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  call void @"??$make_continuable@HV<lambda_1>@?1??on_value@@YA@H@Z@@@YA?A_P$$QEAV<lambda_1>@?1??on_value@@YA@H@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %m0)
  ret void
}

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$make_continuable@HV<lambda_1>@?1??on_value@@YA@H@Z@@@YA?A_P$$QEAV<lambda_1>@?1??on_value@@YA@H@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 1, ptr %t1, align 4
  ret void
}

$"??$make_continuable@HV<lambda_1>@?1??on_value@@YA@H@Z@@@YA?A_P$$QEAV<lambda_1>@?1??on_value@@YA@H@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$on_thread@H@@YA?A_PH$$QEAH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call ptr @"??$forward@H@@YA$$QEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  call void @"??$make_continuable@HV<lambda_1>@?1???$on_thread@H@@YA?A_PH$$QEAH@Z@@@YA?A_P$$QEAV<lambda_1>@?1???$on_thread@H@@YA?A_PH$$QEAH@Z@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %m0)
  ret void
}

$"??$on_thread@H@@YA?A_PH$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$forward@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$forward@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$make_continuable@HV<lambda_1>@?1???$on_thread@H@@YA?A_PH$$QEAH@Z@@@YA?A_P$$QEAV<lambda_1>@?1???$on_thread@H@@YA?A_PH$$QEAH@Z@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 1, ptr %t1, align 4
  ret void
}

$"??$make_continuable@HV<lambda_1>@?1???$on_thread@H@@YA?A_PH$$QEAH@Z@@@YA?A_P$$QEAV<lambda_1>@?1???$on_thread@H@@YA?A_PH$$QEAH@Z@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"?make_overloaded@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v45, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"?make_overloaded@@YA@H@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v31, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 %t0(i32 %t5)
  ret i32 %t6
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v51 = alloca [12 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  store i32 20, ptr %m0, align 4
  call void @"??$on_thread@H@@YA?A_PH$$QEAH@Z"(ptr sret([12 x i8]) align 4 %v51, i32 1, ptr %m0)
  call void @"?on_value@@YA@H@Z"(ptr sret([8 x i8]) align 4 %v52, i32 3)
  call void @"?make_overloaded@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v53, i32 5)
  %t0 = call i32 @"lambda.3"(ptr %v51, ptr @"?twice@@YAHH@Z")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.4"(ptr %v52, ptr @"?twice@@YAHH@Z")
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.2"(ptr %v53, i32 2)
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr %v51, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v52, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

