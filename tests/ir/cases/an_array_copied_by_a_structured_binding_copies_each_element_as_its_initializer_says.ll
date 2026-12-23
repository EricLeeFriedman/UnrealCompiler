target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?counted@@YAHXZ"()
  %t1 = call i32 @"?copied@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?moves@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?constness@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?members@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"?counted@@YAHXZ"() {
L0:
  %v47 = alloca [6 x [1 x i8]], align 1
  %v48 = alloca [6 x [1 x i8]], align 1
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %t0 = call ptr @"??0I@@QEAA@XZ"(ptr %v47)
  %t1 = getelementptr inbounds i8, ptr %v47, i64 1
  %t2 = call ptr @"??0I@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v47, i64 2
  %t4 = call ptr @"??0I@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v47, i64 3
  %t6 = call ptr @"??0I@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v47, i64 4
  %t8 = call ptr @"??0I@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %v47, i64 5
  %t10 = call ptr @"??0I@@QEAA@XZ"(ptr %t9)
  %t11 = call ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %v48, ptr %v47)
  %t12 = getelementptr inbounds i8, ptr %v48, i64 1
  %t13 = getelementptr inbounds i8, ptr %v47, i64 1
  %t14 = call ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %t12, ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %v48, i64 2
  %t16 = getelementptr inbounds i8, ptr %v47, i64 2
  %t17 = call ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %t15, ptr %t16)
  %t18 = getelementptr inbounds i8, ptr %v48, i64 3
  %t19 = getelementptr inbounds i8, ptr %v47, i64 3
  %t20 = call ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %t18, ptr %t19)
  %t21 = getelementptr inbounds i8, ptr %v48, i64 4
  %t22 = getelementptr inbounds i8, ptr %v47, i64 4
  %t23 = call ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %t21, ptr %t22)
  %t24 = getelementptr inbounds i8, ptr %v48, i64 5
  %t25 = getelementptr inbounds i8, ptr %v47, i64 5
  %t26 = call ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %t24, ptr %t25)
  store ptr %v48, ptr %v49, align 8
  %t27 = getelementptr inbounds i8, ptr %v48, i64 1
  store ptr %t27, ptr %v50, align 8
  %t28 = getelementptr inbounds i8, ptr %v48, i64 2
  store ptr %t28, ptr %v51, align 8
  %t29 = getelementptr inbounds i8, ptr %v48, i64 3
  store ptr %t29, ptr %v52, align 8
  %t30 = getelementptr inbounds i8, ptr %v48, i64 4
  store ptr %t30, ptr %v53, align 8
  %t31 = getelementptr inbounds i8, ptr %v48, i64 5
  store ptr %t31, ptr %v54, align 8
  %t32 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t32
}

define internal i32 @"?copied@@YAHXZ"() {
L0:
  %v56 = alloca [2 x [4 x i8]], align 4
  %v57 = alloca [2 x [4 x i8]], align 4
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v56, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v56, i64 4
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %v57, ptr %v56)
  %t4 = getelementptr inbounds i8, ptr %v57, i64 4
  %t5 = getelementptr inbounds i8, ptr %v56, i64 4
  %t6 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  store ptr %v57, ptr %v58, align 8
  %t7 = getelementptr inbounds i8, ptr %v57, i64 4
  store ptr %t7, ptr %v59, align 8
  %t8 = load ptr, ptr %v58, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load ptr, ptr %v59, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define internal i32 @"?moves@@YAHXZ"() {
L0:
  %v61 = alloca [2 x [4 x i8]], align 4
  %v62 = alloca [2 x [4 x i8]], align 4
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v61, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v61, i64 4
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = call ptr @"??$moved@$$BY01UM@@@@YA$$QEAY01UM@@AEAY01U0@@Z"(ptr %v61)
  %t4 = call ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %v62, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v62, i64 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  %t7 = call ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %t5, ptr %t6)
  store ptr %v62, ptr %v63, align 8
  %t8 = getelementptr inbounds i8, ptr %v62, i64 4
  store ptr %t8, ptr %v64, align 8
  %t9 = load ptr, ptr %v63, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v64, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v61, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define internal i32 @"?constness@@YAHXZ"() {
L0:
  %v66 = alloca [2 x [4 x i8]], align 4
  %v67 = alloca [2 x [4 x i8]], align 4
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca [2 x [4 x i8]], align 4
  %v71 = alloca [2 x [4 x i8]], align 4
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0N@@QEAA@H@Z"(ptr %v66, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v66, i64 4
  %t2 = call ptr @"??0N@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = call ptr @"??0N@@QEAA@AEAU0@@Z"(ptr %v67, ptr %v66)
  %t4 = getelementptr inbounds i8, ptr %v67, i64 4
  %t5 = getelementptr inbounds i8, ptr %v66, i64 4
  %t6 = call ptr @"??0N@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  store ptr %v67, ptr %v68, align 8
  %t7 = getelementptr inbounds i8, ptr %v67, i64 4
  store ptr %t7, ptr %v69, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  %t8 = call ptr @"??0N@@QEAA@H@Z"(ptr %v70, i32 1)
  %t9 = getelementptr inbounds i8, ptr %v70, i64 4
  %t10 = call ptr @"??0N@@QEAA@H@Z"(ptr %t9, i32 2)
  %t11 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %v71, ptr %v70)
  %t12 = getelementptr inbounds i8, ptr %v71, i64 4
  %t13 = getelementptr inbounds i8, ptr %v70, i64 4
  %t14 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %t12, ptr %t13)
  store ptr %v71, ptr %v72, align 8
  %t15 = getelementptr inbounds i8, ptr %v71, i64 4
  store ptr %t15, ptr %v73, align 8
  %t16 = load ptr, ptr %v68, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = load ptr, ptr %v69, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t18, %t21
  %t23 = load ptr, ptr %v72, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t22, %t25
  %t27 = load ptr, ptr %v73, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define internal i32 @"?members@@YAHXZ"() {
L0:
  %v75 = alloca [3 x [4 x i8]], align 4
  %v76 = alloca [3 x [4 x i8]], align 4
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca [3 x [4 x i8]], align 4
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v75, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v75, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %v75, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = call ptr @"??0M@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = call ptr @"??$moved@$$BY02UD@@@@YA$$QEAY02UD@@AEAY02U0@@Z"(ptr %v75)
  %t6 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %v76, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v76, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %v76, i64 8
  %t11 = getelementptr inbounds i8, ptr %t5, i64 8
  %t12 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %t10, ptr %t11)
  store ptr %v76, ptr %v77, align 8
  %t13 = getelementptr inbounds i8, ptr %v76, i64 4
  store ptr %t13, ptr %v78, align 8
  %t14 = getelementptr inbounds i8, ptr %v76, i64 8
  store ptr %t14, ptr %v79, align 8
  %t15 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %v80, ptr %v75)
  %t16 = getelementptr inbounds i8, ptr %v80, i64 4
  %t17 = getelementptr inbounds i8, ptr %v75, i64 4
  %t18 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %t16, ptr %t17)
  %t19 = getelementptr inbounds i8, ptr %v80, i64 8
  %t20 = getelementptr inbounds i8, ptr %v75, i64 8
  %t21 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %t19, ptr %t20)
  store ptr %v80, ptr %v81, align 8
  %t22 = getelementptr inbounds i8, ptr %v80, i64 4
  store ptr %t22, ptr %v82, align 8
  %t23 = getelementptr inbounds i8, ptr %v80, i64 8
  store ptr %t23, ptr %v83, align 8
  %t24 = load ptr, ptr %v77, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = load ptr, ptr %v78, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr %v79, align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = load ptr, ptr %v81, align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0I@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0I@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UI@@@I@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?h@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?h@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UI@@@I@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$moved@$$BY01UM@@@@YA$$QEAY01UM@@AEAY01U0@@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  ret ptr %t0
}

$"??$moved@$$BY01UM@@@@YA$$QEAY01UM@@AEAY01U0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = sub nsw i32 0, 1
  %t6 = load ptr, ptr %v28, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0M@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$moved@$$BY02UD@@@@YA$$QEAY02UD@@AEAY02U0@@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  ret ptr %t0
}

$"??$moved@$$BY02UD@@@@YA$$QEAY02UD@@AEAY02U0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other)
  ret ptr %this
}

$"??0D@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

