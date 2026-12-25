target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHUD@@@Z"(i32 %a0) {
L0:
  %v23 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 0, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %v32)
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %v31, ptr sret([4 x i8]) align 4 %v33)
  store i32 0, ptr %v34, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %v34, ptr sret([4 x i8]) align 4 %v35)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %v36)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 0, ptr %m3, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %m3, ptr sret([4 x i8]) align 4 %m2)
  %t0 = load i32, ptr %m2, align 4
  %t1 = call ptr @"??0W@@QEAA@UD@@@Z"(ptr %v37, i32 %t0)
  store i32 0, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 0, ptr %m5, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %m4, i64 4, i1 false)
  %t2 = load i32, ptr %v32, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v35, align 4
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v36, align 4
  %t10 = mul nsw i32 %t9, 16
  %t11 = add nsw i32 %t8, %t10
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 0, ptr %m7, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %m7, ptr sret([4 x i8]) align 4 %m6)
  %t12 = load i32, ptr %m6, align 4
  %t13 = call i32 @"?take@@YAHUD@@@Z"(i32 %t12)
  %t14 = mul nsw i32 %t13, 64
  %t15 = add nsw i32 %t11, %t14
  %t16 = load i32, ptr %v37, align 4
  %t17 = mul nsw i32 %t16, 128
  %t18 = add nsw i32 %t15, %t17
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  store i32 0, ptr %m9, align 4
  call void @"??BB@@QEBA?AUD@@XZ"(ptr %m9, ptr sret([4 x i8]) align 4 %m8)
  %t19 = load i32, ptr %m8, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local void @"??BB@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??BM@@QEGBA?AUD@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %v22)
  store i32 1, ptr %v22, align 4
  ret void
}

$"??BB@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@UD@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v28, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0W@@QEAA@UD@@@Z" = comdat any

define linkonce_odr dso_local void @"??BM@@QEGBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??BM@@QEGBA?AUD@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

