target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?assign@@YA_NAEAUBox@@PEBUBag@@PEAH@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v60 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v57, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v58, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %m0, i64 16, i1 false)
  %t3 = load ptr, ptr %v56, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v60, i64 16, i1 false)
  %t4 = call zeroext i1 @"??$Dispatch@V<lambda_1>@?1??assign@@YA_NAEAUBox@@PEBUBag@@PEAH@Z@@Box@@QEBA?A_TV<lambda_1>@?1??assign@@YA_NAEAU0@PEBUBag@@PEAH@Z@@Z"(ptr %t3, ptr %m1)
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca [24 x i8], align 8
  %v67 = alloca i32, align 4
  %v68 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 24, i1 false)
  store i32 0, ptr %v66, align 4
  %t0 = getelementptr inbounds i8, ptr %v66, i64 8
  %t1 = sext i32 4 to i64
  store i64 %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %v66, i64 16
  store double 0x3FE0000000000000, ptr %t2, align 8
  store i32 0, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v68, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v68, i8 0, i64 4, i1 false)
  %t3 = trunc i32 7 to i8
  store i8 %t3, ptr %v68, align 1
  %t4 = getelementptr inbounds i8, ptr %v68, i64 1
  %t5 = trunc i32 0 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = getelementptr inbounds i8, ptr %v68, i64 2
  %t7 = trunc i32 0 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v68, i64 3
  %t9 = trunc i32 0 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = call zeroext i1 @"?assign@@YA_NAEAUBox@@PEBUBag@@PEAH@Z"(ptr %v66, ptr %v68, ptr %v67)
  store i32 1, ptr %v66, align 4
  %t11 = getelementptr inbounds i8, ptr %v66, i64 16
  store double 0x4000000000000000, ptr %t11, align 8
  %t12 = call zeroext i1 @"?assign@@YA_NAEAUBox@@PEBUBag@@PEAH@Z"(ptr %v66, ptr %v68, ptr %v67)
  %t13 = load i32, ptr %v67, align 4
  ret i32 %t13
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v58, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  store ptr %t0, ptr %v63, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call ptr @"?Mem@Bag@@QEBAPEBEXZ"(ptr %t2)
  %t4 = call ptr @"??0?$KeysPtr@EX@@QEAA@PEBE@Z"(ptr %v64, ptr %t3)
  %t5 = load ptr, ptr %v63, align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = getelementptr inbounds i8, ptr %v64, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = zext i8 %t12 to i32
  %t14 = add nsw i32 %t7, %t13
  %t15 = load i8, ptr %v64, align 1
  %t16 = trunc i8 %t15 to i1
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v58, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, %t18
  store i32 %t22, ptr %t20, align 4
  ret i1 true
}

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v58, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  store ptr %t0, ptr %v63, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call ptr @"?Mem@Bag@@QEBAPEBEXZ"(ptr %t2)
  %t4 = call ptr @"??0?$KeysPtr@EX@@QEAA@PEBE@Z"(ptr %v64, ptr %t3)
  %t5 = load ptr, ptr %v63, align 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fptosi double %t6 to i32
  %t8 = getelementptr inbounds i8, ptr %v64, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = zext i8 %t12 to i32
  %t14 = add nsw i32 %t7, %t13
  %t15 = load i8, ptr %v64, align 1
  %t16 = trunc i8 %t15 to i1
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v58, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, %t18
  store i32 %t22, ptr %t20, align 4
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$Dispatch@V<lambda_1>@?1??assign@@YA_NAEAUBox@@PEBUBag@@PEAH@Z@@Box@@QEBA?A_TV<lambda_1>@?1??assign@@YA_NAEAU0@PEBUBag@@PEAH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  switch i32 %t1, label %L3 [
    i32 0, label %L2
  ]
L2:
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = call zeroext i1 @"lambda.1"(ptr %t2, ptr %t4)
  ret i1 %t5
L3:
  %t6 = load ptr, ptr %v53, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = call zeroext i1 @"lambda.2"(ptr %t6, ptr %t8)
  ret i1 %t9
L1:
  unreachable
}

$"??$Dispatch@V<lambda_1>@?1??assign@@YA_NAEAUBox@@PEBUBag@@PEAH@Z@@Box@@QEBA?A_TV<lambda_1>@?1??assign@@YA_NAEAU0@PEBUBag@@PEAH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Mem@Bag@@QEBAPEBEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Mem@Bag@@QEBAPEBEXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$KeysPtr@EX@@QEAA@PEBE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %t0, align 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %v40, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$KeysPtr@EX@@QEAA@PEBE@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

