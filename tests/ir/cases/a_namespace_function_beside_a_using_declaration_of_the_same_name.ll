target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0F128@sse@trimd@@QEAA@H@Z"(ptr %v45, i32 6)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  call void @"??R?$Relu@UF128@sse@trimd@@@@QEAAXAEAUF128@sse@trimd@@@Z"(ptr %m0, ptr %v45)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0F128@sse@trimd@@QEAA@H@Z"(ptr %v46, i32 3)
  %t2 = getelementptr inbounds i8, ptr %v46, i64 4
  %t3 = call ptr @"??0F128@sse@trimd@@QEAA@H@Z"(ptr %t2, i32 5)
  %t4 = call i64 @"??$andnot@UF128@sse@trimd@@@fallback@trimd@@YA?AU?$T256@UF128@sse@trimd@@@01@AEBU201@0@Z"(ptr %v46, ptr %v46)
  store i64 %t4, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v46, ptr align 4 %m1, i64 8, i1 false)
  %t5 = load i32, ptr %v45, align 4
  %t6 = load i32, ptr %v46, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F128@sse@trimd@@QEAA@H@Z"(ptr %v58, i32 6)
  call void @"?andnot@sse@trimd@@YA?AUF128@12@AEBU312@0@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v58, ptr %v58)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 3, ptr %v59, align 4
  %t1 = call i32 @"?andnot@scalar@trimd2@@YA?AUS@12@AEBU312@0@Z"(ptr %v59, ptr %v59)
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %v58, align 4
  %t3 = load i32, ptr %v59, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run1@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?run2@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0F128@sse@trimd@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0F128@sse@trimd@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??R?$Relu@UF128@sse@trimd@@@@QEAAXAEAUF128@sse@trimd@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v43 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = call ptr @"??0F128@sse@trimd@@QEAA@XZ"(ptr %v43)
  %t1 = load ptr, ptr %v41, align 8
  call void @"?andnot@sse@trimd@@YA?AUF128@12@AEBU312@0@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v43, ptr %t1)
  %t2 = load ptr, ptr %v41, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??R?$Relu@UF128@sse@trimd@@@@QEAAXAEAUF128@sse@trimd@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$andnot@UF128@sse@trimd@@@fallback@trimd@@YA?AU?$T256@UF128@sse@trimd@@@01@AEBU201@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v21, align 8
  call void @"?andnot@sse@trimd@@YA?AUF128@12@AEBU312@0@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %t0, ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v20, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load ptr, ptr %v21, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  call void @"?andnot@sse@trimd@@YA?AUF128@12@AEBU312@0@Z"(ptr sret([4 x i8]) align 4 %t2, ptr %t4, ptr %t6)
  %t7 = load i64, ptr %m0, align 4
  ret i64 %t7
}

$"??$andnot@UF128@sse@trimd@@@fallback@trimd@@YA?AU?$T256@UF128@sse@trimd@@@01@AEBU201@0@Z" = comdat any

define linkonce_odr dso_local void @"?andnot@sse@trimd@@YA?AUF128@12@AEBU312@0@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = xor i32 %t1, -1
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = and i32 %t2, %t4
  %t6 = call ptr @"??0F128@sse@trimd@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

$"?andnot@sse@trimd@@YA?AUF128@12@AEBU312@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?andnot@scalar@trimd2@@YA?AUS@12@AEBU312@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = xor i32 %t1, -1
  %t3 = load ptr, ptr %v53, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = and i32 %t2, %t4
  store i32 %t5, ptr %m0, align 4
  %t6 = load i32, ptr %m0, align 4
  ret i32 %t6
}

$"?andnot@scalar@trimd2@@YA?AUS@12@AEBU312@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F128@sse@trimd@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F128@sse@trimd@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

