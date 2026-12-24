target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?one@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  ret void
}

define dso_local void @"?one@n0@@YAXN@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  ret void
}

define dso_local void @"?two@n0@@YAXN@Z"(double %a0) {
L0:
  %v16 = alloca double, align 8
  store double %a0, ptr %v16, align 8
  ret void
}

define dso_local void @"?two@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret void
}

define dso_local void @"?two@n0@@YAXD@Z"(i8 %a0) {
L0:
  %v20 = alloca i8, align 1
  store i8 %a0, ptr %v20, align 1
  ret void
}

define dso_local i32 @"?a@n0@@YAHAEBQ6AXH@Z@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 2
}

define dso_local i32 @"?h@n0@@YAHA6AXH@Z@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 2
}

define dso_local i32 @"?m@n0@@YAH$$QEAP6AXH@Z@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 1
}

define dso_local i32 @"?m@n0@@YAHAEBQ6AXH@Z@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 2
}

define dso_local void @"?quiet@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret void
}

define dso_local void @"?quiet@n0@@YAXN@Z"(double %a0) {
L0:
  %v50 = alloca double, align 8
  store double %a0, ptr %v50, align 8
  ret void
}

define dso_local i32 @"?l@n0@@YAHP6AXH@Z@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  ret i32 1
}

define dso_local i32 @"?l@n0@@YAHP6AXH@_E@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 2
}

define dso_local i32 @"?k@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v79 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v79, align 1
  ret i32 3
}

define dso_local i32 @"?g@n0@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  ret i32 1
}

define dso_local i32 @"?g@n0@@YAH$$QEAD@Z"(ptr %a0) {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  store i32 7, ptr %v95, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v95, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v95, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v95, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v95, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v95, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v95, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v95, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v95, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v95, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v95, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v95, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v95, align 4
  %t18 = load i32, ptr %v95, align 4
  %t19 = and i32 %t18, 2147483647
  ret i32 %t19
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  store ptr @"?one@n0@@YAXH@Z", ptr %m0, align 8
  %t0 = call i32 @"?a@n0@@YAHAEBQ6AXH@Z@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  store ptr @"?one@n0@@YAXH@Z", ptr %m1, align 8
  %t2 = call i32 @"?a@n0@@YAHAEBQ6AXH@Z@Z"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  store i32 %a1, ptr %v92, align 4
  %t0 = load i32, ptr %v91, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v92, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@H@n0@@YAHP6AXH@ZH@Z"(ptr @"?one@n0@@YAXH@Z", i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$c@D@n0@@YAHP6AXD@ZD@Z"(ptr @"?two@n0@@YAXD@Z", i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$c@N@n0@@YAHP6AXN@ZN@Z"(ptr @"?two@n0@@YAXN@Z", double 0x3FF8000000000000)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call i32 @"?h@n0@@YAHA6AXH@Z@Z"(ptr @"?one@n0@@YAXH@Z")
  %t1 = mul nsw i32 %t0, 10
  store ptr @"?one@n0@@YAXH@Z", ptr %m0, align 8
  %t2 = call i32 @"?m@n0@@YAH$$QEAP6AXH@Z@Z"(ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v74 = alloca [1 x i8], align 1
  %t0 = call i32 @"?l@n0@@YAHP6AXH@_E@Z"(ptr @"?quiet@n0@@YAXH@Z")
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$j@UC@n0@@H@n0@@YAHPEAUC@0@P810@EAAXH@Z@Z"(ptr %v74, ptr @"?f@C@n0@@QEAAXH@Z")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %t0 = icmp ne ptr @"?t1@n0@@YAHXZ", null
  %t1 = call i32 @"?k@n0@@YAH_N@Z"(i1 zeroext %t0)
  ret i32 %t1
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"??BN@n0@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr %m1, align 4
  %t1 = call i32 @"?g@n0@@YAHAEBH@Z"(ptr %m1)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$c@H@n0@@YAHP6AXH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$c@H@n0@@YAHP6AXH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@D@n0@@YAHP6AXD@ZD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i8, align 1
  store ptr %a0, ptr %v33, align 8
  store i8 %a1, ptr %v34, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$c@D@n0@@YAHP6AXD@ZD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@N@n0@@YAHP6AXN@ZN@Z"(ptr %a0, double %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca double, align 8
  store ptr %a0, ptr %v33, align 8
  store double %a1, ptr %v34, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$c@N@n0@@YAHP6AXN@ZN@Z" = comdat any

define linkonce_odr dso_local void @"?f@C@n0@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  ret void
}

$"?f@C@n0@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$j@UC@n0@@H@n0@@YAHPEAUC@0@P810@EAAXH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v67, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$j@UC@n0@@H@n0@@YAHPEAUC@0@P810@EAAXH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??BN@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BN@n0@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

