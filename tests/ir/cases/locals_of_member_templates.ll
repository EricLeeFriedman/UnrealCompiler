target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [20 x i8], align 1
  %v87 = alloca [16 x i8], align 8
  %t0 = call ptr @"??$?0_J@?$D@H@@QEAA@_J@Z"(ptr %v84, i64 5)
  call void @llvm.memset.p0.i64(ptr align 1 %v86, i8 0, i64 20, i1 false)
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %v86, align 1
  %t2 = call ptr @"??$?0AEAY0BE@E@?$View@EH@@QEAA@AEAY0BE@E@Z"(ptr %v87, ptr %v86)
  %t3 = call i32 @"??$f@_J@?$A@H@@QEAAH_J@Z"(ptr %v81, i64 1)
  %t4 = call i32 @"??$f@H@B@@QEAAHH@Z"(ptr %v82, i32 1)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 2 to i64
  %t8 = call i32 @"?f@?$C@_J@@QEAAH_J@Z"(ptr %v83, i64 %t7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v84, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$f@_J@?$F@H@@QEAAH_J@Z"(ptr %v85, i64 3)
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v87, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100000
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v87, align 8
  %t22 = sext i32 0 to i64
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  %t24 = load i8, ptr %t23, align 1
  %t25 = zext i8 %t24 to i32
  %t26 = add nsw i32 %t20, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??$?0_J@?$D@H@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i64, align 8
  %v46 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v42, align 8
  store i64 %t2, ptr %v46, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0_J@?$D@H@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAY0BE@E@?$View@EH@@QEAA@AEAY0BE@E@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v78 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v75, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %v75, align 8
  %t4 = call ptr @"??$fw@AEAY0BE@E@@YAAEAY0BE@EAEAY0BE@E@Z"(ptr %t3)
  %t5 = call i64 @"??$num@E$0BE@@@YA_KAEAY0BE@$$CBE@Z"(ptr %t4)
  store i64 %t5, ptr %v78, align 8
  %t6 = load i64, ptr %v78, align 8
  %t7 = sext i32 1000 to i64
  %t8 = icmp ugt i64 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = sub nsw i32 0, 1
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 %t9, ptr %t11, align 4
  br label %L2
L2:
  %t12 = load i64, ptr %v78, align 8
  %t13 = trunc i64 %t12 to i32
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  store i32 %t13, ptr %t15, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??$?0AEAY0BE@E@?$View@EH@@QEAA@AEAY0BE@E@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@_J@?$A@H@@QEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i64, align 8
  %v19 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load i64, ptr %v16, align 8
  store i64 %t0, ptr %v19, align 8
  ret i32 1
L1:
  ret i32 2
}

$"??$f@_J@?$A@H@@QEAAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@B@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %v27, align 4
  ret i32 2
}

$"??$f@H@B@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$C@_J@@QEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i64, align 8
  %v35 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = load i64, ptr %v33, align 8
  store i64 %t0, ptr %v35, align 8
  ret i32 1
L1:
  ret i32 2
}

$"?f@?$C@_J@@QEAAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@_J@?$F@H@@QEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i64, align 8
  %v56 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v53, align 8
  %t0 = load i64, ptr %v53, align 8
  store i64 %t0, ptr %v56, align 8
  ret i32 1
L1:
  ret i32 2
}

$"??$f@_J@?$F@H@@QEAAH_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@AEAY0BE@E@@YAAEAY0BE@EAEAY0BE@E@Z"(ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  ret ptr %t0
}

$"??$fw@AEAY0BE@E@@YAAEAY0BE@EAEAY0BE@E@Z" = comdat any

define linkonce_odr dso_local i64 @"??$num@E$0BE@@@YA_KAEAY0BE@$$CBE@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = sext i32 20 to i64
  ret i64 %t0
}

$"??$num@E$0BE@@@YA_KAEAY0BE@$$CBE@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

