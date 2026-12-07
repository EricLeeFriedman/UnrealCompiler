target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run_range@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %v38 = alloca [16 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 16, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 12
  store i32 4, ptr %t2, align 4
  store i32 0, ptr %v39, align 4
  call void @"?all@Holder@@QEBA?AURange@@XZ"(ptr %v38, ptr sret([16 x i8]) align 8 %m0)
  call void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m1)
  call void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m2)
  br label %L1
L1:
  %t3 = call zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = call ptr @"??DIt@@QEBAAEBHXZ"(ptr %m1)
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v40, align 4
  %t6 = load i32, ptr %v40, align 4
  %t7 = load i32, ptr %v39, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v39, align 4
  br label %L3
L3:
  %t9 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 12, i1 false)
  %t10 = getelementptr inbounds i8, ptr %v41, i64 4
  %t11 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 0, ptr %v42, align 4
  %t12 = call ptr @"?begin@Arr@@QEAAPEAUJob@@XZ"(ptr %v41)
  store ptr %t12, ptr %m3, align 8
  %t13 = call ptr @"?end@Arr@@QEAAPEAUJob@@XZ"(ptr %v41)
  store ptr %t13, ptr %m4, align 8
  br label %L5
L5:
  %t14 = load ptr, ptr %m3, align 8
  %t15 = load ptr, ptr %m4, align 8
  %t16 = icmp ne ptr %t14, %t15
  br i1 %t16, label %L6, label %L8
L6:
  %t17 = load ptr, ptr %m3, align 8
  store ptr %t17, ptr %v43, align 8
  %t18 = load i32, ptr %v42, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v42, align 4
  %t20 = load i32, ptr %v42, align 4
  %t21 = load ptr, ptr %v43, align 8
  store i32 %t20, ptr %t21, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m3, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m3, align 8
  br label %L5
L8:
  %t24 = call ptr @"?begin@Arr@@QEAAPEAUJob@@XZ"(ptr %v41)
  store ptr %t24, ptr %m5, align 8
  %t25 = call ptr @"?end@Arr@@QEAAPEAUJob@@XZ"(ptr %v41)
  store ptr %t25, ptr %m6, align 8
  br label %L9
L9:
  %t26 = load ptr, ptr %m5, align 8
  %t27 = load ptr, ptr %m6, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L10, label %L12
L10:
  %t29 = load ptr, ptr %m5, align 8
  store ptr %t29, ptr %v44, align 8
  %t30 = load ptr, ptr %v44, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = load i32, ptr %v39, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v39, align 4
  br label %L11
L11:
  %t35 = load ptr, ptr %m5, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store ptr %t36, ptr %m5, align 8
  br label %L9
L12:
  %t37 = load i32, ptr %v39, align 4
  %t38 = getelementptr inbounds i8, ptr %v41, i64 8
  call void @"??1Job@@QEAA@XZ"(ptr %t38)
  %t39 = getelementptr inbounds i8, ptr %v41, i64 4
  call void @"??1Job@@QEAA@XZ"(ptr %t39)
  call void @"??1Job@@QEAA@XZ"(ptr %v41)
  ret i32 %t37
}

define dso_local i32 @"?helper@N@@YAHH@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = mul nsw i32 %t0, 7
  ret i32 %t1
}

define dso_local i32 @"?user@N@@YAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = call i32 @"?helper@N@@YAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?ext@@YAHH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?caller@@YAHXZ"() {
L0:
  %t0 = call i32 @"?ext@@YAHH@Z"(i32 5)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?user@N@@YAHH@Z"(i32 3)
  %t1 = call i32 @"?caller@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?run_range@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"?all@Holder@@QEBA?AURange@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = sext i32 4 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store ptr %t5, ptr %t1, align 8
  ret void
}

$"?all@Holder@@QEBA?AURange@@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"?begin@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  store ptr %t2, ptr %ret, align 8
  ret void
}

$"?end@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9It@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DIt@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??DIt@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Arr@@QEAAPEAUJob@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@Arr@@QEAAPEAUJob@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Arr@@QEAAPEAUJob@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@Arr@@QEAAPEAUJob@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Job@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Job@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

