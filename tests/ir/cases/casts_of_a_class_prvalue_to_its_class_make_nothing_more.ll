target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca ptr, align 8
  store i64 %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

define dso_local void @"?log@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v15, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local void @"?pair@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v32, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %v35, i32 1)
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %v36, i32 2)
  call void @"?log@@YAXH@Z"(i32 20)
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v37, i32 3)
  call void @"?pair@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 4)
  %t1 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v38, ptr %m0)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"?pair@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 5)
  %t2 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v39, ptr %m1)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  call void @"?log@@YAXH@Z"(i32 21)
  %t3 = call ptr @"??0T@@QEAA@H@Z"(ptr %v40, i32 6)
  %t4 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v41, ptr %v35)
  call void @"?pair@@YA?AUP@@H@Z"(ptr sret([4 x i8]) align 4 %m2, i32 7)
  %t5 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v42, ptr %m2)
  store ptr %v42, ptr %v43, align 8
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  call void @"?log@@YAXH@Z"(i32 22)
  %t6 = call ptr @"??0T@@QEAA@H@Z"(ptr %v42, i32 8)
  store ptr %v42, ptr %v44, align 8
  %t7 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v45, ptr %v36)
  %t8 = load i32, ptr %v37, align 4
  %t9 = load i32, ptr %v38, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v39, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v40, align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = load i32, ptr %v41, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load ptr, ptr %v43, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr %v44, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v45, align 4
  %t24 = add nsw i32 %t22, %t23
  call void @"?log@@YAXH@Z"(i32 %t24)
  call void @"??1T@@QEAA@XZ"(ptr %v45)
  call void @"??1T@@QEAA@XZ"(ptr %v41)
  call void @"??1T@@QEAA@XZ"(ptr %v40)
  call void @"??1T@@QEAA@XZ"(ptr %v39)
  call void @"??1T@@QEAA@XZ"(ptr %v38)
  call void @"??1T@@QEAA@XZ"(ptr %v37)
  call void @"??1T@@QEAA@XZ"(ptr %v36)
  call void @"??1T@@QEAA@XZ"(ptr %v35)
  %t25 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 4, %t1
  call void @"?log@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

