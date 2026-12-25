target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 0, ptr %v58, align 4
  %t0 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 0, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v58, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call ptr @"??0Visitor2@@QEAA@PEAUTUI@@P6A?AW4Res@@UCursor@@1PEAX@Z2_N4USR@@42@Z"(ptr %v59, ptr null, ptr @"?visit@Finder@@SA?AW4Res@@UCursor@@0PEAX@Z", ptr %v57, i1 zeroext false, i1 zeroext false, i64 %t1, i1 zeroext false, ptr null)
  %t3 = load i32, ptr %v57, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v59, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?visit@Finder@@SA?AW4Res@@UCursor@@0PEAX@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  store ptr %a2, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load ptr, ptr %v53, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 32, i1 false)
  %t2 = load ptr, ptr %v52, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t2, i64 32, i1 false)
  %t3 = call i32 @"?visit@Finder@@QEAA?AW4Res@@UCursor@@0@Z"(ptr %t0, ptr %m1, ptr %m0)
  ret i32 %t3
}

$"?visit@Finder@@SA?AW4Res@@UCursor@@0PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Visitor2@@QEAA@PEAUTUI@@P6A?AW4Res@@UCursor@@1PEAX@Z2_N4USR@@42@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, i1 zeroext %a3, i1 zeroext %a4, i64 %a5, i1 zeroext %a6, ptr %a7) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i8, align 1
  %v40 = alloca i8, align 1
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca i8, align 1
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  store ptr %a2, ptr %v38, align 8
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v39, align 1
  %t1 = zext i1 %a4 to i8
  store i8 %t1, ptr %v40, align 1
  store i64 %a5, ptr %v41, align 4
  %t2 = zext i1 %a6 to i8
  store i8 %t2, ptr %v42, align 1
  store ptr %a7, ptr %v43, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load ptr, ptr %v37, align 8
  %t7 = load ptr, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  store i32 4, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 32, i1 false)
  store i32 3, ptr %m1, align 4
  %t8 = call i32 %t6(ptr %m1, ptr %m0, ptr %t7)
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Visitor2@@QEAA@PEAUTUI@@P6A?AW4Res@@UCursor@@1PEAX@Z2_N4USR@@42@Z" = comdat any

define linkonce_odr dso_local i32 @"?visit@Finder@@QEAA?AW4Res@@UCursor@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  ret i32 1
}

$"?visit@Finder@@QEAA?AW4Res@@UCursor@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

