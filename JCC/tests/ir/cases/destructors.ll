target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_value@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?log_value@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log_value@@3HA", align 4
  ret void
}

define dso_local i32 @"?scopes@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 0, ptr @"?log_value@@3HA", align 4
  %t0 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v46, i32 1)
  %t1 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v47, i32 2)
  %t2 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v48, i32 3)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v48)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v47)
  %t3 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v49, i32 4)
  %t4 = load i32, ptr @"?log_value@@3HA", align 4
  call void @"??1Tracker@@QEAA@XZ"(ptr %v49)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v46)
  ret i32 %t4
}

define dso_local i32 @"?after_scopes@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  %t0 = call i32 @"?scopes@@YAHXZ"()
  store i32 %t0, ptr %v51, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr @"?log_value@@3HA", align 4
  %t4 = srem i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?loops@@YAHXZ"() {
L0:
  %v53 = alloca i32, align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  store i32 0, ptr @"?log_value@@3HA", align 4
  store i32 1, ptr %v53, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v53, align 4
  %t1 = icmp slt i32 %t0, 6
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v53, align 4
  %t3 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v54, i32 %t2)
  %t4 = load i32, ptr %v53, align 4
  %t5 = icmp eq i32 %t4, 2
  br i1 %t5, label %L5, label %L6
L5:
  call void @"??1Tracker@@QEAA@XZ"(ptr %v54)
  br label %L3
L6:
  %t6 = load i32, ptr %v53, align 4
  %t7 = icmp eq i32 %t6, 4
  br i1 %t7, label %L7, label %L8
L7:
  call void @"??1Tracker@@QEAA@XZ"(ptr %v54)
  br label %L4
L8:
  %t8 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v55, i32 9)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v55)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v54)
  br label %L3
L3:
  %t9 = load i32, ptr %v53, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v53, align 4
  br label %L1
L4:
  %t11 = load i32, ptr @"?log_value@@3HA", align 4
  ret i32 %t11
}

define dso_local i32 @"?early@@YAHH@Z"(i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v56, align 4
  store i32 0, ptr @"?log_value@@3HA", align 4
  %t0 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v58, i32 1)
  %t1 = load i32, ptr %v56, align 4
  %t2 = icmp sgt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v59, i32 2)
  %t4 = load i32, ptr %v56, align 4
  %t5 = icmp sgt i32 %t4, 1
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr @"?log_value@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 5
  call void @"??1Tracker@@QEAA@XZ"(ptr %v59)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v58)
  ret i32 %t8
L4:
  %t9 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v60, i32 3)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v60)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v59)
  br label %L2
L2:
  %t10 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v61, i32 4)
  %t11 = load i32, ptr @"?log_value@@3HA", align 4
  call void @"??1Tracker@@QEAA@XZ"(ptr %v61)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v58)
  ret i32 %t11
}

define dso_local i32 @"?after_early@@YAHH@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = call i32 @"?early@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr %v64, align 4
  %t2 = load i32, ptr %v64, align 4
  %t3 = srem i32 %t2, 1000
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?log_value@@3HA", align 4
  %t6 = srem i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local void @"?make@@YA?AUTracker@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local void @"?pass@@YA?AUTracker@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call ptr @"??0Tracker@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  call void @"??1Tracker@@QEAA@XZ"(ptr %a0)
  ret void
}

define dso_local i32 @"?by_value@@YAHUTracker@@@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"?get@Tracker@@QEBAHXZ"(ptr %t0)
  call void @"??1Tracker@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

define dso_local i32 @"?temporaries@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v72 = alloca i32, align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca ptr, align 8
  store i32 0, ptr @"?log_value@@3HA", align 4
  call void @"?make@@YA?AUTracker@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 5)
  %t0 = call i32 @"?get@Tracker@@QEBAHXZ"(ptr %m0)
  %t1 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %m1, i32 6)
  %t2 = call i32 @"?by_value@@YAHUTracker@@@Z"(ptr %m1)
  %t3 = add nsw i32 %t0, %t2
  call void @"?make@@YA?AUTracker@@H@Z"(ptr sret([4 x i8]) align 4 %m2, i32 7)
  %t4 = call i32 @"?by_value@@YAHUTracker@@@Z"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v72, align 4
  call void @"??1Tracker@@QEAA@XZ"(ptr %m0)
  call void @"?note@@YAXH@Z"(i32 0)
  call void @"?make@@YA?AUTracker@@H@Z"(ptr sret([4 x i8]) align 4 %v73, i32 1)
  call void @"?make@@YA?AUTracker@@H@Z"(ptr sret([4 x i8]) align 4 %m3, i32 2)
  store ptr %m3, ptr %v74, align 8
  call void @"?note@@YAXH@Z"(i32 0)
  %t6 = load i32, ptr %v72, align 4
  %t7 = load ptr, ptr %v74, align 8
  %t8 = call i32 @"?get@Tracker@@QEBAHXZ"(ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?get@Tracker@@QEBAHXZ"(ptr %v73)
  %t11 = add nsw i32 %t9, %t10
  call void @"??1Tracker@@QEAA@XZ"(ptr %m3)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v73)
  ret i32 %t11
}

define dso_local i32 @"?members@@YAHXZ"() {
L0:
  %v76 = alloca [12 x i8], align 4
  %v77 = alloca [8 x i8], align 4
  %v78 = alloca [8 x i8], align 4
  store i32 0, ptr @"?log_value@@3HA", align 4
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v76)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v77, i32 5)
  %t2 = getelementptr inbounds i8, ptr %v77, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = call ptr @"??0Tracker@@QEAA@AEBU0@@Z"(ptr %v78, ptr %v77)
  %t4 = getelementptr inbounds i8, ptr %v78, i64 4
  %t5 = getelementptr inbounds i8, ptr %v77, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = call ptr @"??4Tracker@@QEAAAEAU0@AEBU0@@Z"(ptr %v78, ptr %v77)
  %t8 = getelementptr inbounds i8, ptr %v78, i64 4
  %t9 = getelementptr inbounds i8, ptr %v77, i64 4
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  call void @"?note@@YAXH@Z"(i32 0)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v78)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v77)
  %t11 = getelementptr inbounds i8, ptr %v76, i64 8
  call void @"??1Tracker@@QEAA@XZ"(ptr %t11)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v76)
  %t12 = load i32, ptr @"?log_value@@3HA", align 4
  ret i32 %t12
}

define dso_local i32 @"?inherited@@YAHXZ"() {
L0:
  %v80 = alloca [8 x i8], align 4
  store i32 0, ptr @"?log_value@@3HA", align 4
  %t0 = call ptr @"??0Derived@@QEAA@XZ"(ptr %v80)
  call void @"?note@@YAXH@Z"(i32 0)
  call void @"??1Derived@@QEAA@XZ"(ptr %v80)
  %t1 = load i32, ptr @"?log_value@@3HA", align 4
  ret i32 %t1
}

define dso_local i32 @"?switched@@YAHH@Z"(i32 %a0) {
L0:
  %v81 = alloca i32, align 4
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v81, align 4
  store i32 0, ptr @"?log_value@@3HA", align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v81, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = load i32, ptr %v81, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v83, i32 %t3)
  %t5 = load i32, ptr %v81, align 4
  switch i32 %t5, label %L7 [
    i32 0, label %L5
    i32 1, label %L6
  ]
L5:
  %t6 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v84, i32 5)
  %t7 = load i32, ptr %v81, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v81, align 4
  call void @"??1Tracker@@QEAA@XZ"(ptr %v84)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v83)
  br label %L1
L6:
  %t9 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %v85, i32 6)
  %t10 = load i32, ptr %v81, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v81, align 4
  call void @"??1Tracker@@QEAA@XZ"(ptr %v85)
  br label %L4
L7:
  %t12 = load i32, ptr %v81, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v81, align 4
  br label %L4
L4:
  call void @"?note@@YAXH@Z"(i32 0)
  call void @"??1Tracker@@QEAA@XZ"(ptr %v83)
  br label %L1
L3:
  %t14 = load i32, ptr @"?log_value@@3HA", align 4
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  %v88 = alloca [4 x i8], align 4
  %t0 = call i32 @"?after_scopes@@YAHXZ"()
  %t1 = srem i32 %t0, 100000
  %t2 = call i32 @"?loops@@YAHXZ"()
  %t3 = srem i32 %t2, 100000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?after_early@@YAHH@Z"(i32 0)
  %t6 = srem i32 %t5, 100000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?after_early@@YAHH@Z"(i32 1)
  %t9 = srem i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?after_early@@YAHH@Z"(i32 2)
  %t12 = srem i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v87, align 4
  %t14 = call i32 @"?temporaries@@YAHXZ"()
  %t15 = srem i32 %t14, 1000
  %t16 = load i32, ptr %v87, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v87, align 4
  %t18 = load i32, ptr @"?log_value@@3HA", align 4
  %t19 = srem i32 %t18, 100000
  %t20 = call i32 @"?members@@YAHXZ"()
  %t21 = srem i32 %t20, 100000
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?inherited@@YAHXZ"()
  %t24 = srem i32 %t23, 100000
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?switched@@YAHH@Z"(i32 0)
  %t27 = srem i32 %t26, 100000
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr %v87, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v87, align 4
  %t31 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %m0, i32 3)
  call void @"?pass@@YA?AUTracker@@U1@@Z"(ptr sret([4 x i8]) align 4 %v88, ptr %m0)
  %t32 = load i32, ptr %v87, align 4
  %t33 = call i32 @"?get@Tracker@@QEBAHXZ"(ptr %v88)
  %t34 = add nsw i32 %t32, %t33
  %t35 = load i32, ptr @"?log_value@@3HA", align 4
  %t36 = srem i32 %t35, 1000
  %t37 = add nsw i32 %t34, %t36
  call void @"??1Tracker@@QEAA@XZ"(ptr %v88)
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0Tracker@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Tracker@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Tracker@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Tracker@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Tracker@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?note@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Tracker@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Tracker@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Tracker@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %t1, i32 1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %t4, i32 2)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Tracker@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Tracker@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %t3, i32 4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 99
  br i1 %t3, label %L2, label %L3
L2:
  br label %L1
L3:
  call void @"?note@@YAXH@Z"(i32 7)
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  call void @"??1Tracker@@QEAA@XZ"(ptr %t5)
  call void @"??1Base@@QEAA@XZ"(ptr %t4)
  ret void
}

$"??1Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Tracker@@QEAA@H@Z"(ptr %t1, i32 3)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 8)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??1Tracker@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1Base@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

