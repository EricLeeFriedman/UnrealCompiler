target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@n@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 1
}

define dso_local i32 @"?f@n@@YAHN@Z"(double %a0) {
L0:
  %v17 = alloca double, align 8
  store double %a0, ptr %v17, align 8
  ret i32 2
}

define dso_local i32 @"?g@n@@YAHD@Z"(i8 %a0) {
L0:
  %v33 = alloca i8, align 1
  store i8 %a0, ptr %v33, align 1
  ret i32 6
}

define dso_local i32 @"?f@w@@YAHUS@@@Z"(i32 %a0) {
L0:
  %v38 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v88 = alloca i32, align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$by_pointer@$1?f@n@@YAHH@Z@@YAHXZ"()
  %t1 = call i32 @"??$by_reference@$1?f@n@@YAHN@Z@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$by_class@$1??$f@US@@@n@@YAHPEAUS@@@Z@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$by_pointer@$1??$g@H@n@@YAHH@Z@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 11
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$by_reference@$1??$g@N@n@@YAHN@Z@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 13
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v88, align 4
  %t13 = load i32, ptr %v88, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = call i32 @"??$by_pointer@$1?s@C@@SAHH@Z@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$by_reference@$1??$s@N@C@@SAHN@Z@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 3
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??$by_auto@$MP6AHN@Z1??$g@N@n@@YAHN@Z@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 5
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr %v88, align 4
  %t23 = call ptr @"??0Both@@QEAA@P6AHH@ZP6AHPEAUS@@H@Z@Z"(ptr %v89, ptr @"??$g@H@n@@YAHH@Z", ptr @"??$g@PEAUS@@H@n@@YAHPEAUS@@H@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 3, ptr %m0, align 4
  %t24 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 4, ptr %t24, align 4
  %t25 = load i64, ptr %m0, align 4
  %t26 = call ptr @"??0Both@@QEAA@P6AHH@ZUPair@@@Z"(ptr %v90, ptr @"?s@C@@SAHH@Z", i64 %t25)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  %t27 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 6, ptr %t27, align 4
  %t28 = load i64, ptr %m1, align 4
  %t29 = call ptr @"??0Both@@QEAA@P6AHH@ZUPair@@@Z"(ptr %v91, ptr @"?f@n@@YAHH@Z", i64 %t28)
  %t30 = call ptr @"??0Refers@@QEAA@A6AHN@Z@Z"(ptr %v92, ptr @"?f@n@@YAHN@Z")
  %t31 = load i32, ptr %v88, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = load i32, ptr %v89, align 4
  %t34 = add nsw i32 %t32, %t33
  %t35 = load i32, ptr %v90, align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr %v91, align 4
  %t39 = mul nsw i32 %t38, 5
  %t40 = add nsw i32 %t37, %t39
  %t41 = load i32, ptr %v92, align 4
  %t42 = mul nsw i32 %t41, 7
  %t43 = add nsw i32 %t40, %t42
  ret i32 %t43
}

define linkonce_odr dso_local i32 @"??$by_pointer@$1?f@n@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"??$by_pointer@$1?f@n@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@$1?f@n@@YAHN@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n@@YAHN@Z"(double 0x3FF8000000000000)
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

$"??$by_reference@$1?f@n@@YAHN@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_class@$1??$f@US@@@n@@YAHPEAUS@@@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@US@@@n@@YAHPEAUS@@@Z"(ptr null)
  %t1 = add nsw i32 %t0, 40
  ret i32 %t1
}

$"??$by_class@$1??$f@US@@@n@@YAHPEAUS@@@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_pointer@$1??$g@H@n@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$g@H@n@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"??$by_pointer@$1??$g@H@n@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@$1??$g@N@n@@YAHN@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$g@N@n@@YAHN@Z"(double 0x3FF8000000000000)
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

$"??$by_reference@$1??$g@N@n@@YAHN@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_pointer@$1?s@C@@SAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?s@C@@SAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"??$by_pointer@$1?s@C@@SAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@$1??$s@N@C@@SAHN@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$s@N@C@@SAHN@Z"(double 0x3FF8000000000000)
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

$"??$by_reference@$1??$s@N@C@@SAHN@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_auto@$MP6AHN@Z1??$g@N@n@@YAHN@Z@@YAHXZ"() comdat {
L0:
  %t0 = sitofp i32 1 to double
  %t1 = call i32 @"??$g@N@n@@YAHN@Z"(double %t0)
  %t2 = add nsw i32 %t1, 60
  ret i32 %t2
}

$"??$by_auto@$MP6AHN@Z1??$g@N@n@@YAHN@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@PEAUS@@H@n@@YAHPEAUS@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  ret i32 5
}

$"??$g@PEAUS@@H@n@@YAHPEAUS@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@n@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 4
}

$"??$g@H@n@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@P6AHH@ZP6AHPEAUS@@H@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  store ptr %a1, ptr %v76, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v75, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = load ptr, ptr %v76, align 8
  %t5 = call i32 %t4(ptr null, i32 2)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Both@@QEAA@P6AHH@ZP6AHPEAUS@@H@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@C@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 9
}

$"?s@C@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@P6AHH@ZUPair@@@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v79 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  store i64 %a1, ptr %v79, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v78, align 8
  %t3 = call i32 %t2(i32 2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v79, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr %v79, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %t1, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Both@@QEAA@P6AHH@ZUPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Refers@@QEAA@A6AHN@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  %t3 = call i32 %t2(double 0x4004000000000000)
  %t4 = add nsw i32 %t3, 500
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Refers@@QEAA@A6AHN@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@@@n@@YAHPEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 3
}

$"??$f@US@@@n@@YAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@n@@YAHN@Z"(double %a0) comdat {
L0:
  %v24 = alloca double, align 8
  store double %a0, ptr %v24, align 8
  ret i32 4
}

$"??$g@N@n@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@N@C@@SAHN@Z"(double %a0) comdat {
L0:
  %v43 = alloca double, align 8
  store double %a0, ptr %v43, align 8
  ret i32 8
}

$"??$s@N@C@@SAHN@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

