target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca i32, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 1
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0Q@@QEAA@U?$initializer_list@UQ@@@std@@@Z"(ptr %v39, ptr %m2)
  store ptr %m4, ptr %m3, align 8
  %t3 = getelementptr inbounds i8, ptr %m3, i64 8
  %t4 = getelementptr inbounds i8, ptr %m4, i64 1
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t5 = call ptr @"??0Q@@QEAA@U?$initializer_list@UQ@@@std@@@Z"(ptr %v40, ptr %m5)
  %t6 = load i32, ptr @"?h@@3HA", align 4
  store i32 %t6, ptr %v41, align 4
  %t7 = call ptr @"??0A@@QEAA@H@Z"(ptr %m6, i32 10)
  %t8 = call ptr @"??0A@@QEAA@H@Z"(ptr %m7, i32 11)
  call void @"??HA@@QEBA?AU0@AEBU0@@Z"(ptr %m6, ptr sret([4 x i8]) align 4 %m8, ptr %m7)
  call void @"??1A@@QEAA@XZ"(ptr %m7)
  call void @"??1A@@QEAA@XZ"(ptr %m6)
  call void @"??1A@@QEAA@XZ"(ptr %m8)
  %t9 = load i32, ptr @"?h@@3HA", align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v41, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Q@@QEAA@U?$initializer_list@UQ@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?h@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?h@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Q@@QEAA@U?$initializer_list@UQ@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?h@@3HA", align 4
  %t4 = mul nsw i32 %t3, 13
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?h@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??HA@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %ret, i32 %t4)
  ret void
}

$"??HA@@QEBA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 13
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?h@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

