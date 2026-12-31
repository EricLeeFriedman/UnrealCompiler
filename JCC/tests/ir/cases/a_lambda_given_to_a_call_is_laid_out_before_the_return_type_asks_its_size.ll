target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v60, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v59, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v59, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v67, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v61, align 8
  store i32 %t7, ptr %t8, align 4
  ret i32 0
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  store i32 %a0, ptr %v69, align 4
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [24 x i8], align 8
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [8 x i8], align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca [8 x i8], align 4
  %v64 = alloca [1 x i8], align 1
  store i32 7, ptr %v59, align 4
  store i32 3, ptr %v60, align 4
  store i32 0, ptr %v61, align 4
  %t0 = load i32, ptr %v59, align 4
  store i32 %t0, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$?RV<lambda_1>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_1>@?1??run@@YAHXZ@@@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr sret([8 x i8]) align 4 %v62, i32 %t1)
  %t2 = call i32 @"lambda.0"(ptr %v62, i32 0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr %v62, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v61, align 4
  %t7 = load i32, ptr %v59, align 4
  store i32 %t7, ptr %m4, align 4
  %t8 = getelementptr inbounds i8, ptr %m4, i64 4
  %t9 = load i32, ptr %v60, align 4
  store i32 %t9, ptr %t8, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m4, i64 8, i1 false)
  %t10 = load i64, ptr %m3, align 4
  %t11 = call i8 @"??$size_of@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$sized@V<lambda_2>@?1??run@@YAHXZ@$07@@V<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %t10)
  store i8 %t11, ptr %v64, align 1
  %t12 = load i32, ptr %v61, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 8
  store i32 %t14, ptr %v61, align 4
  %t15 = load i32, ptr %v61, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = load i32, ptr %v60, align 4
  store i32 %t17, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %m7, i64 4, i1 false)
  %t18 = load i32, ptr %m6, align 4
  call void @"??$?RV<lambda_3>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_3>@?1??run@@YAHXZ@@@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %m5, ptr sret([8 x i8]) align 4 %m8, i32 %t18)
  %t19 = call i32 @"lambda.2"(ptr %m8, i32 0)
  %t20 = add nsw i32 %t16, %t19
  store i32 %t20, ptr %v61, align 4
  call void @"??1?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %m8)
  store ptr %v61, ptr %m11, align 8
  %t21 = getelementptr inbounds i8, ptr %m11, i64 8
  %t22 = load i32, ptr %v59, align 4
  store i32 %t22, ptr %t21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m11, i64 16, i1 false)
  call void @"??$?RV<lambda_4>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_4>@?1??run@@YAHXZ@@@V<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %m9, ptr sret([24 x i8]) align 8 %m12, ptr %m10)
  %t23 = call i32 @"lambda.3"(ptr %m12, i32 1)
  call void @"??1?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %m12)
  %t24 = load i32, ptr %v59, align 4
  store i32 %t24, ptr %m15, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m14, ptr align 4 %m15, i64 4, i1 false)
  %t25 = load i32, ptr %m14, align 4
  call void @"??$?RV<lambda_5>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_5>@?1??run@@YAHXZ@@@V<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %m13, ptr sret([8 x i8]) align 4 %m16, i32 %t25)
  %t26 = call i32 @"lambda.4"(ptr %m16, i32 0)
  %t27 = icmp eq i32 %t26, 8
  call void @"??1?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %m16)
  br i1 %t27, label %L1, label %L2
L1:
  %t28 = load i32, ptr %v61, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v61, align 4
  br label %L2
L2:
  %t30 = load i32, ptr %v61, align 4
  %t31 = load i32, ptr %v60, align 4
  store i32 %t31, ptr %m19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 %m19, i64 4, i1 false)
  %t32 = load i32, ptr %m18, align 4
  call void @"??$?RV<lambda_6>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_6>@?1??run@@YAHXZ@@@V<lambda_6>@?1??run@@YAHXZ@@Z"(ptr %m17, ptr sret([8 x i8]) align 4 %m20, i32 %t32)
  %t33 = call i32 @"lambda.5"(ptr %m20, i32 0)
  %t34 = add nsw i32 %t30, %t33
  call void @"??1?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %m20)
  call void @"??1?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v62)
  ret i32 %t34
}

define linkonce_odr dso_local void @"??$?RV<lambda_1>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_1>@?1??run@@YAHXZ@@@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v45, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$view@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 %t0)
  ret void
}

$"??$?RV<lambda_1>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_1>@?1??run@@YAHXZ@@@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$size_of@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$sized@V<lambda_2>@?1??run@@YAHXZ@$07@@V<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v55 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v55, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$size_of@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$sized@V<lambda_2>@?1??run@@YAHXZ@$07@@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$?RV<lambda_3>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_3>@?1??run@@YAHXZ@@@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v45, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$view@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 %t0)
  ret void
}

$"??$?RV<lambda_3>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_3>@?1??run@@YAHXZ@@@V<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$?RV<lambda_4>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_4>@?1??run@@YAHXZ@@@V<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = call ptr @"??0?$view@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@V<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"??$?RV<lambda_4>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_4>@?1??run@@YAHXZ@@@V<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$?RV<lambda_5>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_5>@?1??run@@YAHXZ@@@V<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v45, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$view@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@V<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 %t0)
  ret void
}

$"??$?RV<lambda_5>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_5>@?1??run@@YAHXZ@@@V<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$?RV<lambda_6>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_6>@?1??run@@YAHXZ@@@V<lambda_6>@?1??run@@YAHXZ@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v45, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$view@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@V<lambda_6>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 %t0)
  ret void
}

$"??$?RV<lambda_6>@?1??run@@YAHXZ@@maker@@QEBA?AU?$view@V<lambda_6>@?1??run@@YAHXZ@@@V<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$view@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr %v40)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$box@U?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$view@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$view@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr %v40)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$box@U?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$view@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$view@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@V<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call ptr @"??0?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr %t1)
  %t3 = call ptr @"??0?$box@U?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@@Z"(ptr %t0, ptr %m0)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$view@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@V<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$view@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@V<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr %v40)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$box@U?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$view@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@V<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$view@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@V<lambda_6>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_6>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr %v40)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$box@U?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$view@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@V<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$box@U?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v28, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  call void @"??1?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v28)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$box@U?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_1>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$box@U?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v28, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  call void @"??1?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v28)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$box@U?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_3>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 16, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$box@U?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 1, ptr %t3, align 4
  call void @"??1?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %a0)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$box@U?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_4>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$box@U?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v28, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  call void @"??1?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v28)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$box@U?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_5>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_6>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@AEBV<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$box@U?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v28, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  call void @"??1?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v28)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$box@U?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@$0A@@@QEAA@U?$wrap@V<lambda_6>@?1??run@@YAHXZ@@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

