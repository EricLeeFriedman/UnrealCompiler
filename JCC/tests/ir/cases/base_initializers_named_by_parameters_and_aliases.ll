target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca [16 x i8], align 8
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [8 x i8], align 8
  store i32 3, ptr %v48, align 4
  %t0 = call ptr @"??0?$Uniq@HU?$Del@H@@@@QEAA@XZ"(ptr %v49)
  %t1 = call ptr @"??0?$Uniq@HU?$Del@H@@@@QEAA@PEAHH@Z"(ptr %v50, ptr %v48, i32 20)
  %t2 = call ptr @"??0?$Atom@H@@QEAA@H@Z"(ptr %v51, i32 500)
  %t3 = call ptr @"??0?$Atom@PEAH@@QEAA@PEAH@Z"(ptr %v52, ptr %v48)
  %t4 = call i32 @"?get@?$Uniq@HU?$Del@H@@@@QEBAHXZ"(ptr %v49)
  %t5 = call i32 @"?get@?$Uniq@HU?$Del@H@@@@QEBAHXZ"(ptr %v50)
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr %v50, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v51, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %v52, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v49, i64 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = icmp eq ptr %t18, null
  br i1 %t19, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t20 = phi i32 [ 10000, %L1 ], [ 0, %L2 ]
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0?$Uniq@HU?$Del@H@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Del@H@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr null, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Uniq@HU?$Del@H@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Uniq@HU?$Del@H@@@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = call ptr @"??0?$Del@H@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %v26, align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Uniq@HU?$Del@H@@@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Atom@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v45, align 4
  %t2 = call ptr @"??0?$Base@H@N@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Atom@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Atom@PEAH@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = call ptr @"??0?$Base@PEAH@N@@QEAA@PEAH@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Atom@PEAH@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Uniq@HU?$Del@H@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Uniq@HU?$Del@H@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Del@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Del@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Del@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0?$Del@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@H@N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Base@H@N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@PEAH@N@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Base@PEAH@N@@QEAA@PEAH@Z" = comdat any

