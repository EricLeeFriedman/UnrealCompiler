target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, i64 %a0) {
L0:
  %v181 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v181, align 8
  call void @"??Rpromise@@QEAAXH@Z"(ptr %v181, i32 5)
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v179 = alloca ptr, align 8
  store ptr %a0, ptr %v179, align 8
  %t0 = load ptr, ptr %v179, align 8
  call void @"??Rpromise@@QEAAXH@Z"(ptr %t0, i32 5)
  ret void
}

define internal void @"lambda.2"(ptr %closure, i64 %a0) {
L0:
  %v178 = alloca ptr, align 8
  %v183 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v178, align 8
  store i64 %a0, ptr %v183, align 8
  %t0 = load ptr, ptr %v178, align 8
  call void @"lambda.3"(ptr %t0, ptr %v183)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %v178 = alloca [1 x i8], align 1
  %v180 = alloca [1 x i8], align 1
  %v182 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v178, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v180, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v178, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v182, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v178, i64 1, i1 false)
  %t0 = load i8, ptr %m3, align 1
  %t1 = call i32 @"??$conv_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %v178, i64 1, i1 false)
  %t2 = load i8, ptr %m4, align 1
  %t3 = call i32 @"??$acc_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %v178, i64 1, i1 false)
  %t6 = load i8, ptr %m5, align 1
  %t7 = call i32 @"??$inv_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v178, i64 1, i1 false)
  %t10 = load i8, ptr %m6, align 1
  %t11 = call i32 @"??$inv2_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t10)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %v178, i64 1, i1 false)
  %t14 = load i8, ptr %m7, align 1
  %t15 = call i32 @"??$inv3_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t14)
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %v180, i64 1, i1 false)
  %t18 = load i8, ptr %m8, align 1
  %t19 = call i32 @"??$conv_of@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i8 %t18)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m9, ptr align 1 %v180, i64 1, i1 false)
  %t20 = load i8, ptr %m9, align 1
  %t21 = call i32 @"??$acc_of@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i8 %t20)
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m10, ptr align 1 %v182, i64 1, i1 false)
  %t24 = load i8, ptr %m10, align 1
  %t25 = call i32 @"??$conv_of@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i8 %t24)
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t23, %t26
  %t28 = mul nsw i32 %t27, 100000
  %t29 = add nsw i32 %t17, %t28
  ret i32 %t29
}

define linkonce_odr dso_local void @"??Rpromise@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v115 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"??Rpromise@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$conv_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v155 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v155, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$conv_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$acc_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v159 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v159, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$acc_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inv_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v166 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v166, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$inv_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inv2_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v170 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v170, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$inv2_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inv3_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v174 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v174, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$inv3_of@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$conv_of@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v155 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v155, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$conv_of@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$acc_of@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v159 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v159, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$acc_of@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$conv_of@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v155 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v155, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$conv_of@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

