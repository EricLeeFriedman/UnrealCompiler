target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Name@@3VAS@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\FF\03\FE\FF\FF\87\FE\FF\FF\07", align 8

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 4, i1 false)
  store i8 46, ptr %m1, align 1
  %t0 = getelementptr inbounds i8, ptr %m1, i64 1
  store i8 91, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %m1, i64 2
  store i8 93, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %m1, i64 3
  store i8 0, ptr %t2, align 1
  %t3 = call ptr @"??$?0D$03@AS@@QEAA@AEAY03$$CBD@Z"(ptr %m0, ptr %m1)
  call void @"??UAS@@QEBA?AV0@V0@@Z"(ptr @"?Name@@3VAS@@B", ptr sret([16 x i8]) align 8 @"?Path@@3VAS@@B", ptr %m0)
  ret void
}

@"?Path@@3VAS@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Name@@3VAS@@B", i8 97)
  %t1 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Name@@3VAS@@B", i8 95)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Name@@3VAS@@B", i8 46)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Path@@3VAS@@B", i8 46)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  %t14 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Path@@3VAS@@B", i8 91)
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 16
  %t17 = add nsw i32 %t13, %t16
  %t18 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Path@@3VAS@@B", i8 45)
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 32
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??$?0D$03@AS@@QEAA@AEAY03$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v24, align 8
  call void @"??$StringToBitset@D$03@AS@@CA?AUInitData@0@AEAY03$$CBD@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t1)
  %t2 = call ptr @"??0AS@@AEAA@UInitData@0@@Z"(ptr %t0, ptr %m0)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0D$03@AS@@QEAA@AEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local void @"??UAS@@QEBA?AV0@V0@@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = or i64 %t1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i64, ptr %t6, align 8
  %t8 = load ptr, ptr %v29, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = or i64 %t7, %t10
  %t12 = call ptr @"??0AS@@AEAA@_K0@Z"(ptr %ret, i64 %t4, i64 %t11)
  ret void
}

$"??UAS@@QEBA?AV0@V0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v27, align 1
  %t2 = call i32 @"?ToUnsigned@?$TChar@D@@SAID@Z"(i8 %t1)
  %t3 = call i64 @"?TestImpl@AS@@AEBA_KI@Z"(ptr %t0, i32 %t2)
  %t4 = icmp ne i64 %t3, 0
  %t5 = xor i1 %t4, true
  %t6 = xor i1 %t5, true
  ret i1 %t6
}

$"?Contains@AS@@QEBA_ND@Z" = comdat any

define linkonce_odr dso_local void @"??$StringToBitset@D$03@AS@@CA?AUInitData@0@AEAY03$$CBD@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  %v58 = alloca [16 x i8], align 8
  %v59 = alloca i32, align 4
  store ptr %a0, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 16, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v58, align 8
  %t1 = getelementptr inbounds i8, ptr %v58, i64 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  store i32 0, ptr %v59, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v59, align 4
  %t4 = sub nsw i32 4, 1
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v42, align 8
  %t7 = load i32, ptr %v59, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = call i32 @"?ToUnsigned@?$TChar@D@@SAID@Z"(i8 %t10)
  call void @"?SetImpl@AS@@CAXAEAUInitData@1@I@Z"(ptr %v58, i32 %t11)
  br label %L3
L3:
  %t12 = load i32, ptr %v59, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v59, align 4
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v58, i64 16, i1 false)
  ret void
}

$"??$StringToBitset@D$03@AS@@CA?AUInitData@0@AEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0AS@@AEAA@UInitData@0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i64, ptr %t2, align 8
  store i64 %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v45, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i64, ptr %t6, align 8
  store i64 %t7, ptr %t4, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0AS@@AEAA@UInitData@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0AS@@AEAA@_K0@Z"(ptr %this, i64 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i64, align 8
  %v48 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v47, align 8
  store i64 %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v47, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v48, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0AS@@AEAA@_K0@Z" = comdat any

define linkonce_odr dso_local i32 @"?ToUnsigned@?$TChar@D@@SAID@Z"(i8 %a0) comdat {
L0:
  %v18 = alloca i8, align 1
  store i8 %a0, ptr %v18, align 1
  %t0 = load i8, ptr %v18, align 1
  %t1 = zext i8 %t0 to i32
  ret i32 %t1
}

$"?ToUnsigned@?$TChar@D@@SAID@Z" = comdat any

define linkonce_odr dso_local i64 @"?TestImpl@AS@@AEBA_KI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v55 = alloca i64, align 8
  %v56 = alloca i64, align 8
  %v57 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = sext i32 0 to i64
  %t1 = load i32, ptr %v38, align 4
  %t2 = lshr i32 %t1, 6
  %t3 = icmp eq i32 %t2, 0
  %t4 = zext i1 %t3 to i64
  %t5 = sub i64 %t0, %t4
  store i64 %t5, ptr %v55, align 8
  %t6 = sext i32 0 to i64
  %t7 = load i32, ptr %v38, align 4
  %t8 = lshr i32 %t7, 6
  %t9 = icmp eq i32 %t8, 1
  %t10 = zext i1 %t9 to i64
  %t11 = sub i64 %t6, %t10
  store i64 %t11, ptr %v56, align 8
  %t12 = sext i32 1 to i64
  %t13 = load i32, ptr %v38, align 4
  %t14 = and i32 %t13, 63
  %t15 = zext i32 %t14 to i64
  %t16 = shl i64 %t12, %t15
  store i64 %t16, ptr %v57, align 8
  %t17 = load i64, ptr %v57, align 8
  %t18 = load i64, ptr %v55, align 8
  %t19 = and i64 %t17, %t18
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = load i64, ptr %t20, align 8
  %t22 = and i64 %t19, %t21
  %t23 = load i64, ptr %v57, align 8
  %t24 = load i64, ptr %v56, align 8
  %t25 = and i64 %t23, %t24
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  %t28 = load i64, ptr %t27, align 8
  %t29 = and i64 %t25, %t28
  %t30 = or i64 %t22, %t29
  ret i64 %t30
}

$"?TestImpl@AS@@AEBA_KI@Z" = comdat any

define linkonce_odr dso_local void @"?SetImpl@AS@@CAXAEAUInitData@1@I@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v52 = alloca i64, align 8
  %v53 = alloca i64, align 8
  %v54 = alloca i64, align 8
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = sext i32 0 to i64
  %t1 = load i32, ptr %v36, align 4
  %t2 = lshr i32 %t1, 6
  %t3 = icmp eq i32 %t2, 0
  %t4 = zext i1 %t3 to i64
  %t5 = sub i64 %t0, %t4
  store i64 %t5, ptr %v52, align 8
  %t6 = sext i32 0 to i64
  %t7 = load i32, ptr %v36, align 4
  %t8 = lshr i32 %t7, 6
  %t9 = icmp eq i32 %t8, 1
  %t10 = zext i1 %t9 to i64
  %t11 = sub i64 %t6, %t10
  store i64 %t11, ptr %v53, align 8
  %t12 = sext i32 1 to i64
  %t13 = load i32, ptr %v36, align 4
  %t14 = and i32 %t13, 63
  %t15 = trunc i32 %t14 to i8
  %t16 = zext i8 %t15 to i64
  %t17 = shl i64 %t12, %t16
  store i64 %t17, ptr %v54, align 8
  %t18 = load i64, ptr %v54, align 8
  %t19 = load i64, ptr %v52, align 8
  %t20 = and i64 %t18, %t19
  %t21 = load ptr, ptr %v35, align 8
  %t22 = load i64, ptr %t21, align 8
  %t23 = or i64 %t22, %t20
  store i64 %t23, ptr %t21, align 8
  %t24 = load i64, ptr %v54, align 8
  %t25 = load i64, ptr %v53, align 8
  %t26 = and i64 %t24, %t25
  %t27 = load ptr, ptr %v35, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  %t29 = load i64, ptr %t28, align 8
  %t30 = or i64 %t29, %t26
  store i64 %t30, ptr %t28, align 8
  ret void
}

$"?SetImpl@AS@@CAXAEAUInitData@1@I@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

