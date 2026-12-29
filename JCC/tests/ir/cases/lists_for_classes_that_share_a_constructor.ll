target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?q@n0@@YAHJ@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  ret i32 1
}

define dso_local i32 @"?q@n0@@YAHAEBUC1@1@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 2
}

define dso_local i32 @"?q@n0@@YAHAEBUC0@1@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 3
}

define dso_local i32 @"?q@n0@@YAH$$QEAUC0@1@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 4
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C0@n0@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t1 = call i32 @"?q@n0@@YAH$$QEAUC0@1@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?q@n1@@YAHAEBUC1@1@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 2
}

define dso_local i32 @"?q@n1@@YAH$$QEAUC0@1@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C0@n1@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t1 = call i32 @"?q@n1@@YAH$$QEAUC0@1@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?q@n2@@YAHAEBUC1@1@@Z"(ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 2
}

define dso_local i32 @"?q@n2@@YAH$$QEAUC0@1@@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  ret i32 3
}

define dso_local i32 @"?w@n2@@YAHAEBUC2@1@@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  ret i32 5
}

define dso_local i32 @"?w@n2@@YAH$$QEAUC0@1@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  ret i32 6
}

define dso_local i32 @"?u@n2@@YAHAEBUC1@1@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  ret i32 7
}

define dso_local i32 @"?u@n2@@YAH$$QEAUC2@1@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  ret i32 8
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C0@n2@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t1 = call i32 @"?q@n2@@YAH$$QEAUC0@1@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call ptr @"??0C0@n2@@QEAA@NN@Z"(ptr %m1, double 0x3FF8000000000000, double 0x4004000000000000)
  %t4 = call i32 @"?w@n2@@YAH$$QEAUC0@1@@Z"(ptr %m1)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call ptr @"??0C1@n2@@QEAA@HN@Z"(ptr %m2, i32 1, double 0x4004000000000000)
  %t8 = call i32 @"?u@n2@@YAH$$QEAUC2@1@@Z"(ptr %m2)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?q@n3@@YAHAEBUC1@1@@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  ret i32 2
}

define dso_local i32 @"?q@n3@@YAH$$QEAUC0@1@@Z"(ptr %a0) {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  ret i32 3
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C0@n3@@QEAA@HH@Z"(ptr %m0, i32 1, i32 5)
  %t1 = call i32 @"?q@n3@@YAH$$QEAUC0@1@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?q@n4@@YAHAEBUC1@1@@Z"(ptr %a0) {
L0:
  %v104 = alloca ptr, align 8
  store ptr %a0, ptr %v104, align 8
  ret i32 2
}

define dso_local i32 @"?q@n4@@YAH$$QEAU?$C0@H@1@@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  ret i32 3
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$C0@H@n4@@QEAA@HH@Z"(ptr %m0, i32 1, i32 2)
  %t1 = call i32 @"?q@n4@@YAH$$QEAU?$C0@H@1@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v110 = alloca [5 x i32], align 4
  %v111 = alloca i32, align 4
  %v112 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 20, i1 false)
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  store i32 %t0, ptr %v110, align 4
  %t1 = getelementptr inbounds i8, ptr %v110, i64 4
  %t2 = call i32 @"?run@n1@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v110, i64 8
  %t4 = call i32 @"?run@n2@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v110, i64 12
  %t6 = call i32 @"?run@n3@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v110, i64 16
  %t8 = call i32 @"?run@n4@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  store i32 0, ptr %v111, align 4
  store ptr %v110, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %v110, i64 20
  store ptr %t9, ptr %m1, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = load ptr, ptr %m1, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v112, align 4
  %t15 = load i32, ptr %v111, align 4
  %t16 = mul i32 %t15, 31
  %t17 = load i32, ptr %v112, align 4
  %t18 = add i32 %t16, %t17
  store i32 %t18, ptr %v111, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = load i32, ptr %v111, align 4
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0C0@n0@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v16, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C0@n0@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n1@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v34, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v35, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C0@n1@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n2@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C0@n2@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n2@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca double, align 8
  %v53 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v52, align 8
  store double %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C0@n2@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C1@n2@@QEAA@HN@Z"(ptr %this, i32 %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v59 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  store double %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0C0@n2@@QEAA@HH@Z"(ptr %t0, i32 1, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C1@n2@@QEAA@HN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n3@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v81, align 4
  store i32 %a1, ptr %v82, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v81, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C0@n3@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$C0@H@n4@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca i32, align 4
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v98, align 4
  store i32 %a1, ptr %v99, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v98, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$C0@H@n4@@QEAA@HH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

