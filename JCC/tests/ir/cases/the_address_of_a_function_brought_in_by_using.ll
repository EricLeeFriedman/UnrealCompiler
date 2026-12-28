target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

@"?table@@3PAP6AHH@ZA" = dso_local global <{ ptr, ptr, ptr, ptr, ptr, ptr }> <{ ptr @"?f@Under@@YAHH@Z", ptr @"?h@In@Both@@YAHH@Z", ptr @"?f@Under@@YAHH@Z", ptr @"?f@Under@@YAHH@Z", ptr @"?s@B@@SAHH@Z", ptr @"??$u@H@In@Both@@YAHH@Z" }>, align 16

define dso_local i32 @"?f@Under@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  call void @"?note@@YAXH@Z"(i32 1)
  ret i32 1
}

define dso_local i32 @"?g@Under@@YAHN@Z"(double %a0) {
L0:
  %v17 = alloca double, align 8
  store double %a0, ptr %v17, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  ret i32 2
}

define dso_local i32 @"?g@Both@@YAHJ@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  call void @"?note@@YAXH@Z"(i32 5)
  ret i32 5
}

define dso_local i32 @"?h@In@Both@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  call void @"?note@@YAXH@Z"(i32 6)
  ret i32 6
}

define dso_local i32 @"?h@Both@@YAHN@Z"(double %a0) {
L0:
  %v34 = alloca double, align 8
  store double %a0, ptr %v34, align 8
  call void @"?note@@YAXH@Z"(i32 7)
  ret i32 7
}

define dso_local i32 @"?u@Both@@YAHD@Z"(i8 %a0) {
L0:
  %v36 = alloca i8, align 1
  store i8 %a0, ptr %v36, align 1
  call void @"?note@@YAXH@Z"(i32 17)
  ret i32 17
}

define dso_local i32 @"?f@Brought@@YAHD@Z"(i8 %a0) {
L0:
  %v41 = alloca i8, align 1
  store i8 %a0, ptr %v41, align 1
  call void @"?note@@YAXH@Z"(i32 8)
  ret i32 8
}

define dso_local i32 @"?t@Brought@@YAHD@Z"(i8 %a0) {
L0:
  %v43 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  call void @"?note@@YAXH@Z"(i32 9)
  ret i32 9
}

define dso_local void @"?take@@YAXP6AHH@Z@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call i32 %t0(i32 0)
  ret void
}

define dso_local i32 @"?one@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 1
}

define dso_local i32 @"?two@@YAHP6AHD@Z@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call i32 %t0(i8 97)
  ret i32 1
}

define dso_local ptr @"?returned@@YAP6AHH@ZXZ"() {
L0:
  ret ptr @"?h@In@Both@@YAHH@Z"
}

define dso_local ptr @"?returned_long@@YAP6AHJ@ZXZ"() {
L0:
  ret ptr @"?s@B@@SAHJ@Z"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v91 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  %v112 = alloca [1 x i8], align 1
  %v114 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store i32 0, ptr @"?h@@3IA", align 4
  store ptr @"?h@In@Both@@YAHH@Z", ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = call i32 %t0(i32 1)
  store ptr @"?h@Both@@YAHN@Z", ptr %v93, align 8
  %t2 = load ptr, ptr %v93, align 8
  %t3 = sitofp i32 1 to double
  %t4 = call i32 %t2(double %t3)
  store ptr @"??$u@H@In@Both@@YAHH@Z", ptr %v95, align 8
  %t5 = load ptr, ptr %v95, align 8
  %t6 = call i32 %t5(i32 1)
  store ptr @"?f@Under@@YAHH@Z", ptr %v97, align 8
  %t7 = load ptr, ptr %v97, align 8
  %t8 = call i32 %t7(i32 1)
  store ptr @"?f@Brought@@YAHD@Z", ptr %v99, align 8
  %t9 = load ptr, ptr %v99, align 8
  %t10 = call i32 %t9(i8 97)
  store ptr @"??$t@J@Under@@YAHJ@Z", ptr %v101, align 8
  %t11 = load ptr, ptr %v101, align 8
  %t12 = call i32 %t11(i32 1)
  store ptr @"?t@Brought@@YAHD@Z", ptr %v103, align 8
  %t13 = load ptr, ptr %v103, align 8
  %t14 = call i32 %t13(i8 97)
  store ptr @"?f@Under@@YAHH@Z", ptr %v104, align 8
  %t15 = load ptr, ptr %v104, align 8
  %t16 = call i32 %t15(i32 1)
  store ptr @"?h@In@Both@@YAHH@Z", ptr %v104, align 8
  %t17 = load ptr, ptr %v104, align 8
  %t18 = call i32 %t17(i32 1)
  store ptr @"?f@Under@@YAHH@Z", ptr %v105, align 8
  %t19 = load ptr, ptr %v105, align 8
  %t20 = call i32 %t19(i32 2)
  call void @"?take@@YAXP6AHH@Z@Z"(ptr @"?f@Under@@YAHH@Z")
  call void @"?take@@YAXP6AHH@Z@Z"(ptr @"?h@In@Both@@YAHH@Z")
  call void @"?take@@YAXP6AHH@Z@Z"(ptr @"?f@Under@@YAHH@Z")
  %t21 = call i32 @"?two@@YAHP6AHD@Z@Z"(ptr @"?f@Brought@@YAHD@Z")
  %t22 = call ptr @"?returned@@YAP6AHH@ZXZ"()
  %t23 = call i32 %t22(i32 1)
  %t24 = call ptr @"?returned_long@@YAP6AHJ@ZXZ"()
  %t25 = call i32 %t24(i32 1)
  %t26 = call i32 @"?f@Under@@YAHH@Z"(i32 1)
  %t27 = call i32 @"?f@Brought@@YAHD@Z"(i8 97)
  %t28 = call i32 @"?f@Under@@YAHH@Z"(i32 1)
  %t29 = call i32 @"?f@Under@@YAHH@Z"(i32 1)
  %t30 = call i32 @"?h@In@Both@@YAHH@Z"(i32 1)
  store ptr @"?table@@3PAP6AHH@ZA", ptr %m0, align 8
  %t31 = getelementptr inbounds i8, ptr @"?table@@3PAP6AHH@ZA", i64 48
  store ptr %t31, ptr %m1, align 8
  br label %L1
L1:
  %t32 = load ptr, ptr %m0, align 8
  %t33 = load ptr, ptr %m1, align 8
  %t34 = icmp ne ptr %t32, %t33
  br i1 %t34, label %L2, label %L4
L2:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = load ptr, ptr %t35, align 8
  store ptr %t36, ptr %v107, align 8
  %t37 = load ptr, ptr %v107, align 8
  %t38 = call i32 %t37(i32 1)
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 8
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = call i32 @"??$call@$1?f@Under@@YAHH@Z@@YAHXZ"()
  %t42 = call i32 @"??$call@$1?h@In@Both@@YAHH@Z@@YAHXZ"()
  %t43 = call i32 @"??$call@$1?f@Under@@YAHH@Z@@YAHXZ"()
  call void @"??$each@P6AHH@Z@@YAXP6AHH@Z@Z"(ptr @"?f@Under@@YAHH@Z")
  call void @"??$each@P6AHH@Z@@YAXP6AHH@Z@Z"(ptr @"?f@Under@@YAHH@Z")
  store ptr @"?s@B@@SAHH@Z", ptr %v109, align 8
  %t44 = load ptr, ptr %v109, align 8
  %t45 = call i32 %t44(i32 1)
  store ptr @"?s@D@@SAHD@Z", ptr %v111, align 8
  %t46 = load ptr, ptr %v111, align 8
  %t47 = call i32 %t46(i8 97)
  %t48 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"?s@B@@SAHH@Z")
  %t49 = call i32 @"?two@@YAHP6AHD@Z@Z"(ptr @"?s@D@@SAHD@Z")
  store ptr @"?m@B@@QEAAHH@Z", ptr %v114, align 8
  %t50 = load ptr, ptr %v114, align 8
  %t51 = call i32 %t50(ptr %v112, i32 1)
  store ptr @"?m@D@@QEAAHD@Z", ptr %v116, align 8
  %t52 = load ptr, ptr %v116, align 8
  %t53 = call i32 %t52(ptr %v112, i8 97)
  %t54 = load i32, ptr @"?h@@3IA", align 4
  %t55 = urem i32 %t54, 100000007
  ret i32 %t55
}

define linkonce_odr dso_local i32 @"?s@B@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  call void @"?note@@YAXH@Z"(i32 10)
  ret i32 10
}

$"?s@B@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$u@H@In@Both@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  call void @"?note@@YAXH@Z"(i32 16)
  ret i32 16
}

$"??$u@H@In@Both@@YAHH@Z" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 131
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  %t4 = add i32 %t3, 1
  store i32 %t4, ptr @"?h@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?s@B@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  call void @"?note@@YAXH@Z"(i32 11)
  ret i32 11
}

$"?s@B@@SAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@J@Under@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  call void @"?note@@YAXH@Z"(i32 3)
  ret i32 3
}

$"??$t@J@Under@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@$1?f@Under@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@Under@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$call@$1?f@Under@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$1?h@In@Both@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?h@In@Both@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$call@$1?h@In@Both@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$each@P6AHH@Z@@YAXP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 %t0(i32 1)
  ret void
}

$"??$each@P6AHH@Z@@YAXP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@D@@SAHD@Z"(i8 %a0) comdat {
L0:
  %v61 = alloca i8, align 1
  store i8 %a0, ptr %v61, align 1
  call void @"?note@@YAXH@Z"(i32 15)
  ret i32 15
}

$"?s@D@@SAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@B@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  call void @"?note@@YAXH@Z"(i32 13)
  ret i32 13
}

$"?m@B@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@D@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v64, align 1
  call void @"?note@@YAXH@Z"(i32 18)
  ret i32 18
}

$"?m@D@@QEAAHD@Z" = comdat any

