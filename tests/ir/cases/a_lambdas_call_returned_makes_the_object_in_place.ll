target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lam@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local void @"?Make@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v24, align 4
  %t1 = call ptr @"??0Var@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  call void @"?Make@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t0)
  ret void
}

define dso_local void @"?A@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  call void @"lambda.0"(ptr @"?lam@@3V<lambda_1>@0?A0x74C3D617@@A", ptr sret([4 x i8]) align 4 %ret, i32 %t0)
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  call void @"?Make@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t0)
  ret void
}

define dso_local void @"?B@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v30, align 4
  call void @"lambda.1"(ptr %v32, ptr sret([4 x i8]) align 4 %ret, i32 %t0)
  ret void
}

define internal void @"lambda.2"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  call void @"?Make@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t0)
  ret void
}

define dso_local void @"?C@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v40 = alloca i32, align 4
  %v42 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %m0, i64 1, i1 false)
  call void @"??$Invoke@AEAV<lambda_1>@?1??C@@YA?AUR@@H@Z@AEAH@@YA?AUR@@AEAV<lambda_1>@?1??C@@YA?AU0@H@Z@AEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %v42, ptr %v40)
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  call void @"?Make@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  call void @"?C@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %v45, i32 3)
  call void @"lambda.3"(ptr %m0, ptr sret([4 x i8]) align 4 %v46, i32 4)
  call void @"?A@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 1)
  %t0 = load i32, ptr %m1, align 4
  call void @"?B@@YA?AUR@@H@Z"(ptr sret([4 x i8]) align 4 %m2, i32 2)
  %t1 = load i32, ptr %m2, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v45, align 4
  %t5 = mul nsw i32 %t4, 1000000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v46, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  call void @"??1Var@@QEAA@XZ"(ptr %m2)
  call void @"??1Var@@QEAA@XZ"(ptr %m1)
  call void @"??1Var@@QEAA@XZ"(ptr %v46)
  call void @"??1Var@@QEAA@XZ"(ptr %v45)
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0Var@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v13, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Var@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$Invoke@AEAV<lambda_1>@?1??C@@YA?AUR@@H@Z@AEAH@@YA?AUR@@AEAV<lambda_1>@?1??C@@YA?AU0@H@Z@AEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"lambda.2"(ptr %t0, ptr sret([4 x i8]) align 4 %ret, i32 %t2)
  ret void
}

$"??$Invoke@AEAV<lambda_1>@?1??C@@YA?AUR@@H@Z@AEAH@@YA?AUR@@AEAV<lambda_1>@?1??C@@YA?AU0@H@Z@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1Var@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Var@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

