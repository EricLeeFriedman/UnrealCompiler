target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Plain@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Get@?$Inner@UFStat_Y@?1??Plain@@YAHXZ@$00@@QEBAHXZ"(ptr @"static.45.0")
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v80 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v80, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v80, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"?Plain@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v80, i64 1, i1 false)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"??$A5@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t6)
  %t8 = add nsw i32 %t5, %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v80, i64 1, i1 false)
  %t9 = load i8, ptr %m3, align 1
  %t10 = call i32 @"??$A6@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t9)
  %t11 = add nsw i32 %t8, %t10
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %v80, i64 1, i1 false)
  %t12 = load i8, ptr %m4, align 1
  %t13 = call i32 @"??$A7@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t12)
  %t14 = add nsw i32 %t11, %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %v80, i64 1, i1 false)
  %t15 = load i8, ptr %m5, align 1
  %t16 = call i32 @"??$A8@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t15)
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"?Get@?$Inner@UFStat_Y@?1??Plain@@YAHXZ@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?Value@FStat_Y@?1??Plain@@YAHXZ@SAHXZ"()
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Get@?$Inner@UFStat_Y@?1??Plain@@YAHXZ@$00@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  %t0 = call i32 @"?Get@?$Inner@UFStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@$00@@QEBAHXZ"(ptr @"?StatPtr@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@4U?$Holder@UFStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@@@A")
  %t1 = call i32 @"lambda.0"(ptr %v32)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A5@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v47 = alloca [1 x i8], align 1
  %v54 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v47, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v47)
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$A5@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A6@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v56 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  store i8 %a0, ptr %v56, align 1
  store i32 3, ptr %v62, align 4
  %t0 = call i32 @"lambda.0"(ptr %v56)
  %t1 = load i32, ptr %v62, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$A6@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A7@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v64 = alloca [1 x i8], align 1
  %v70 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v64, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v64)
  %t1 = load i32, ptr %v70, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$A7@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A8@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v72 = alloca [1 x i8], align 1
  %v78 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v72, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v72)
  %t1 = load i32, ptr %v78, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$A8@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Value@FStat_Y@?1??Plain@@YAHXZ@SAHXZ"() comdat {
L0:
  ret i32 6
}

$"?Value@FStat_Y@?1??Plain@@YAHXZ@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Inner@UFStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?Value@FStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@SAHXZ"()
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Get@?$Inner@UFStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@$00@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Value@FStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?Value@FStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@SAHXZ" = comdat any

@"static.45.0" = internal global [8 x i8] zeroinitializer, align 8

$"?StatPtr@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@4U?$Holder@UFStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@@@A" = comdat any

@"?StatPtr@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@4U?$Holder@UFStat_X@?1???$TDispatch@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z@@@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

