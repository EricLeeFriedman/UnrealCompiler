target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca i32, align 4
  %v81 = alloca [20 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$Box@H@@QEAA@H@Z"(ptr %v74, i32 5)
  %t1 = call ptr @"??0?$Box@U?$Box@H@@@@QEAA@AEBU?$Box@H@@@Z"(ptr %v75, ptr %v74)
  %t2 = call ptr @"??0?$Box@U?$Box@H@@@@QEAA@AEBU?$Box@H@@@Z"(ptr %v76, ptr %v74)
  %t3 = call ptr @"??0?$Box@U?$Box@U?$Box@H@@@@@@QEAA@AEBU?$Box@U?$Box@H@@@@@Z"(ptr %v77, ptr %v75)
  %t4 = call ptr @"??0?$Kept@H@@QEAA@H@Z"(ptr %v78, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 %v78, i64 4, i1 false)
  %t5 = mul nsw i32 2, 10
  %t6 = add nsw i32 1, %t5
  %t7 = mul nsw i32 2, 100
  %t8 = add nsw i32 %t6, %t7
  %t9 = mul nsw i32 3, 1000
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v75, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v77, align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = load i32, ptr %v79, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v80, align 4
  %t17 = call ptr @"??0Derived@@QEAA@XZ"(ptr %v81)
  %t18 = call ptr @"??0?$View@UDerived@@@@QEAA@AEBUDerived@@@Z"(ptr %v82, ptr %v81)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v83, ptr align 4 %v82, i64 4, i1 false)
  %t19 = load i32, ptr %v80, align 4
  %t20 = mul nsw i32 %t19, 3
  %t21 = load i32, ptr %v82, align 4
  %t22 = add nsw i32 %t20, %t21
  %t23 = load i32, ptr %v83, align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$generic@UDerived@@@@YAHAEBUDerived@@@Z"(ptr %v81)
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v80, align 4
  store i32 1, ptr %v84, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v84, i64 4, i1 false)
  %t27 = load i32, ptr %m0, align 4
  %t28 = call ptr @"??0?$Shy@UFromShy@@@@QEAA@UFromShy@@@Z"(ptr %v85, i32 %t27)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v86, ptr align 4 %v84, i64 4, i1 false)
  %t29 = load i32, ptr %v80, align 4
  %t30 = mul nsw i32 %t29, 3
  %t31 = load i32, ptr %v85, align 4
  %t32 = add nsw i32 %t30, %t31
  %t33 = load i32, ptr %v86, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t32, %t34
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??0?$Box@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@U?$Box@H@@@@QEAA@AEBU?$Box@H@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$Box@U?$Box@H@@@@QEAA@AEBU?$Box@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@U?$Box@U?$Box@H@@@@@@QEAA@AEBU?$Box@U?$Box@H@@@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$Box@U?$Box@U?$Box@H@@@@@@QEAA@AEBU?$Box@U?$Box@H@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Kept@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v39, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Kept@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i8 97, ptr %m0, align 1
  %t1 = call ptr @"??0?$View@D@@QEAA@AEBD@Z"(ptr %t0, ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 16, i1 false)
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 12
  store i32 4, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@UDerived@@@@QEAA@AEBUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 20 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$View@UDerived@@@@QEAA@AEBUDerived@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$generic@UDerived@@@@YAHAEBUDerived@@@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  %v72 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call ptr @"??0?$View@UDerived@@@@QEAA@AEBUDerived@@@Z"(ptr %v72, ptr %t0)
  %t2 = load i32, ptr %v72, align 4
  ret i32 %t2
}

$"??$generic@UDerived@@@@YAHAEBUDerived@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Shy@UFromShy@@@@QEAA@UFromShy@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Shy@UFromShy@@@@QEAA@UFromShy@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@D@@QEAA@AEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$View@D@@QEAA@AEBD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

