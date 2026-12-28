target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Err@@3UFDecl@@B" = comdat any

@"?Err@@3UFDecl@@B" = linkonce_odr dso_local constant [4 x i8] c"\06\00\00\00", comdat, align 4

$"?Other@@3UFDecl@@B" = comdat any

@"?Other@@3UFDecl@@B" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

$"?PErr@@3UFPDecl@@B" = comdat any

@"?PErr@@3UFPDecl@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 4, ptr %v64, align 4
  %t0 = call i32 @"??$h@$MH04@@YAHXZ"()
  %t1 = call i32 @"??$g@$2UFDecl@@H05@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$g2@$2UFDecl@@H08@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 4 to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?get@?$S@$2UFDecl@@H08@@@SAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$h@$2UFDecl@@H05@@@YA?AUFDecl@@XZ"()
  store i32 %t12, ptr %m0, align 4
  %t13 = load i32, ptr %m0, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = call ptr @"??$Get@$2UFPDecl@@@@FError@@QEBAPEBUFP@@XZ"(ptr %v64)
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  %t19 = call ptr @"??$Get@UFP@@@FError@@QEBAPEBUFP@@XZ"(ptr %v64)
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$h@$MH04@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$h@$MH04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$2UFDecl@@H05@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2UFDecl@@H05@@", align 4
  ret i32 %t0
}

$"??$g@$2UFDecl@@H05@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g2@$2UFDecl@@H08@@@YAHXZ"() comdat {
L0:
  %v26 = alloca i32, align 4
  %t0 = load i32, ptr @"??__N2UFDecl@@H08@@", align 4
  store i32 %t0, ptr %v26, align 4
  %t1 = load i32, ptr %v26, align 4
  ret i32 %t1
}

$"??$g2@$2UFDecl@@H08@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$S@$2UFDecl@@H08@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2UFDecl@@H08@@", align 4
  ret i32 %t0
}

$"?get@?$S@$2UFDecl@@H08@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2UFDecl@@H05@@@YA?AUFDecl@@XZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"??__N2UFDecl@@H05@@", i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$h@$2UFDecl@@H05@@@YA?AUFDecl@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$2UFPDecl@@@@FError@@QEBAPEBUFP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@UFP@@@FError@@QEBAPEBUFP@@XZ"(ptr %t0)
  ret ptr %t1
}

$"??$Get@$2UFPDecl@@@@FError@@QEBAPEBUFP@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@UFP@@@FError@@QEBAPEBUFP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@UFP@@@FError@@QEBAPEBUFP@@XZ" = comdat any

$"??__N2UFDecl@@H05@@" = comdat any

@"??__N2UFDecl@@H05@@" = linkonce_odr dso_local constant [4 x i8] c"\06\00\00\00", comdat, align 4

$"??__N2UFDecl@@H08@@" = comdat any

@"??__N2UFDecl@@H08@@" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

