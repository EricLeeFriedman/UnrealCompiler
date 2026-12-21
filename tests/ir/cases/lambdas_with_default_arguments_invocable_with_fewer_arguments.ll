target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHU?$Ref@$$A6A?AUV@@AEBU1@@Z@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = sitofp i32 5 to double
  store double %t3, ptr %t2, align 8
  call void @"??R?$Ref@$$A6A?AUV@@AEBU1@@Z@@QEBA?AUV@@AEBU1@@Z"(ptr %t0, ptr sret([16 x i8]) align 8 %m1, ptr %m0)
  %t4 = load double, ptr %m1, align 8
  %t5 = fptosi double %t4 to i32
  ret i32 %t5
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v81 = alloca i32, align 4
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  store i32 %a1, ptr %v82, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load i32, ptr %v82, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  store i32 %a1, ptr %v85, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = load i32, ptr %v85, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  store i32 3, ptr %v79, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v80, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v83, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"?Draw@Grid@@QEBAHXZ"(ptr %v79)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$pick@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v80)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$pick@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v83)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??R?$Ref@$$A6A?AUV@@AEBU1@@Z@@QEBA?AUV@@AEBU1@@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %v58, align 8
  call void %t2(ptr sret([16 x i8]) align 8 %m0, ptr %t4, ptr %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??R?$Ref@$$A6A?AUV@@AEBU1@@Z@@QEBA?AUV@@AEBU1@@Z" = comdat any

define internal void @"lambda.2"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, ptr %a0, i1 zeroext %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca i8, align 1
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v77, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t1 = load ptr, ptr %v76, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sitofp i32 %t4 to double
  %t6 = fmul double %t2, %t5
  %t7 = load i8, ptr %v77, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double %t6, %t10
  store double %t11, ptr %ret, align 8
  %t12 = getelementptr inbounds i8, ptr %ret, i64 8
  %t13 = load ptr, ptr %v76, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load double, ptr %t14, align 8
  store double %t15, ptr %t12, align 8
  ret void
}

define linkonce_odr dso_local i32 @"?Draw@Grid@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v75 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v75, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call ptr @"??$?0V<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@?$Ref@$$A6A?AUV@@AEBU1@@Z@@QEAA@AEAV<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@Z"(ptr %m1, ptr %v75)
  %t2 = call i32 @"?use@@YAHU?$Ref@$$A6A?AUV@@AEBU1@@Z@@@Z"(ptr %m1)
  ret i32 %t2
}

$"?Draw@Grid@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  ret i32 2
}

$"??$pick@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 1
}

$"??$pick@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@?$Ref@$$A6A?AUV@@AEBU1@@Z@@QEAA@AEAV<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"??$thunk@V<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@?$Ref@$$A6A?AUV@@AEBU1@@Z@@SA?AUV@@PEAXAEBU1@@Z", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@?$Ref@$$A6A?AUV@@AEBU1@@Z@@QEAA@AEAV<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$thunk@V<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@?$Ref@$$A6A?AUV@@AEBU1@@Z@@SA?AUV@@PEAXAEBU1@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %v51, align 8
  call void @"lambda.2"(ptr %t0, ptr sret([16 x i8]) align 8 %ret, ptr %t1, i1 zeroext true)
  ret void
}

$"??$thunk@V<lambda_1>@?1??Draw@Grid@@QEBAHXZ@@?$Ref@$$A6A?AUV@@AEBU1@@Z@@SA?AUV@@PEAXAEBU1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

