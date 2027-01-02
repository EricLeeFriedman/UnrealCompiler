target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take_C6@@YAHHVC6@@H@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v99 = alloca i32, align 4
  %v100 = alloca [8 x i8], align 4
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v99, align 4
  store i64 %a1, ptr %v100, align 4
  store i32 %a2, ptr %v101, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?get@C6@@QEBAHXZ"(ptr %v100)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v101, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local void @"?make_C6@@YA?AVC6@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v103 = alloca i32, align 4
  store i32 %a0, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  %t1 = call ptr @"??0C6@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?c_C60@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C6@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?take_C6@@YAHHVC6@@H@Z"(i32 1, i64 %t1, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?c_C61@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?make_C6@@YA?AVC6@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 10)
  %t0 = call i32 @"?get@C6@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?take_C7@@YAHHVC7@@H@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v107 = alloca i32, align 4
  %v108 = alloca [8 x i8], align 4
  %v109 = alloca i32, align 4
  store i32 %a0, ptr %v107, align 4
  store i64 %a1, ptr %v108, align 4
  store i32 %a2, ptr %v109, align 4
  %t0 = load i32, ptr %v107, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?get@C7@@QEBAHXZ"(ptr %v108)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v109, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local void @"?make_C7@@YA?AVC7@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v111 = alloca i32, align 4
  store i32 %a0, ptr %v111, align 4
  %t0 = load i32, ptr %v111, align 4
  %t1 = call ptr @"??0C7@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?c_C70@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C7@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?take_C7@@YAHHVC7@@H@Z"(i32 1, i64 %t1, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?c_C71@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?make_C7@@YA?AVC7@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 10)
  %t0 = call i32 @"?get@C7@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?take_C8@@YAHHVC8@@H@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v115 = alloca i32, align 4
  %v116 = alloca [8 x i8], align 4
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v115, align 4
  store i64 %a1, ptr %v116, align 4
  store i32 %a2, ptr %v117, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?get@C8@@QEBAHXZ"(ptr %v116)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v117, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local void @"?make_C8@@YA?AVC8@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v119 = alloca i32, align 4
  store i32 %a0, ptr %v119, align 4
  %t0 = load i32, ptr %v119, align 4
  %t1 = call ptr @"??0C8@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?c_C80@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C8@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?take_C8@@YAHHVC8@@H@Z"(i32 1, i64 %t1, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?c_C81@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?make_C8@@YA?AVC8@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 10)
  %t0 = call i32 @"?get@C8@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?take_C10@@YAHHVC10@@H@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v123 = alloca i32, align 4
  %v124 = alloca [8 x i8], align 4
  %v125 = alloca i32, align 4
  store i32 %a0, ptr %v123, align 4
  store i64 %a1, ptr %v124, align 4
  store i32 %a2, ptr %v125, align 4
  %t0 = load i32, ptr %v123, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?get@C10@@QEBAHXZ"(ptr %v124)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v125, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local void @"?make_C10@@YA?AVC10@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v127 = alloca i32, align 4
  store i32 %a0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = call ptr @"??0C10@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?c_C100@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C10@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?take_C10@@YAHHVC10@@H@Z"(i32 1, i64 %t1, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?c_C101@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?make_C10@@YA?AVC10@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 10)
  %t0 = call i32 @"?get@C10@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?take_C11@@YAHHVC11@@H@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v131 = alloca i32, align 4
  %v132 = alloca [8 x i8], align 4
  %v133 = alloca i32, align 4
  store i32 %a0, ptr %v131, align 4
  store i64 %a1, ptr %v132, align 4
  store i32 %a2, ptr %v133, align 4
  %t0 = load i32, ptr %v131, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?get@C11@@QEBAHXZ"(ptr %v132)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v133, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local void @"?make_C11@@YA?AVC11@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v135 = alloca i32, align 4
  store i32 %a0, ptr %v135, align 4
  %t0 = load i32, ptr %v135, align 4
  %t1 = call ptr @"??0C11@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?c_C110@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C11@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?take_C11@@YAHHVC11@@H@Z"(i32 1, i64 %t1, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?c_C111@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?make_C11@@YA?AVC11@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 10)
  %t0 = call i32 @"?get@C11@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?take_C12@@YAHHVC12@@H@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v139 = alloca i32, align 4
  %v140 = alloca [4 x i8], align 4
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  store i32 %a1, ptr %v140, align 4
  store i32 %a2, ptr %v141, align 4
  %t0 = load i32, ptr %v139, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?get@C12@@QEBAHXZ"(ptr %v140)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v141, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local void @"?make_C12@@YA?AVC12@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v143 = alloca i32, align 4
  store i32 %a0, ptr %v143, align 4
  %t0 = load i32, ptr %v143, align 4
  %t1 = call ptr @"??0C12@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?c_C120@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C12@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?take_C12@@YAHHVC12@@H@Z"(i32 1, i32 %t1, i32 2)
  ret i32 %t2
}

define dso_local i32 @"?c_C121@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?make_C12@@YA?AVC12@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 10)
  %t0 = call i32 @"?get@C12@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v148 = alloca i32, align 4
  store i32 0, ptr %v148, align 4
  %t0 = load i32, ptr %v148, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_C60@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v148, align 4
  %t4 = load i32, ptr %v148, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_C61@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v148, align 4
  %t8 = load i32, ptr %v148, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_C70@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v148, align 4
  %t12 = load i32, ptr %v148, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_C71@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v148, align 4
  %t16 = load i32, ptr %v148, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_C80@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v148, align 4
  %t20 = load i32, ptr %v148, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_C81@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v148, align 4
  %t24 = load i32, ptr %v148, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_C100@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v148, align 4
  %t28 = load i32, ptr %v148, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_C101@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v148, align 4
  %t32 = load i32, ptr %v148, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_C110@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v148, align 4
  %t36 = load i32, ptr %v148, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_C111@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v148, align 4
  %t40 = load i32, ptr %v148, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_C120@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v148, align 4
  %t44 = load i32, ptr %v148, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_C121@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v148, align 4
  %t48 = load i32, ptr %v148, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"?get@C6@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 5
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?get@K@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@C6@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C6@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v32, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0K@@QEAA@H@Z"(ptr %t2, i32 %t4)
  %t6 = load i32, ptr %v32, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C6@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@C7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 5
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?get@K@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@C7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C7@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v43, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0K@@QEAA@H@Z"(ptr %t2, i32 %t4)
  %t6 = load i32, ptr %v43, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C7@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@C8@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 5
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?get@K@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@C8@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C8@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v52, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0K@@QEAA@H@Z"(ptr %t2, i32 %t4)
  %t6 = load i32, ptr %v52, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C8@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@C10@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 5
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?get@K@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@C10@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C10@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v70, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0K@@QEAA@H@Z"(ptr %t2, i32 %t4)
  %t6 = load i32, ptr %v70, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C10@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@C11@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 5
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?get@K@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@C11@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C11@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v79, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0K@@QEAA@H@Z"(ptr %t2, i32 %t4)
  %t6 = load i32, ptr %v79, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C11@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@C12@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@C12@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C12@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v94 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v94, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v94, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = call ptr @"??0J@@QEAA@H@Z"(ptr %t1, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C12@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@K@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  ret i32 %t2
}

$"?get@K@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = trunc i32 %t2 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0J@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v85, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0J@@QEAA@H@Z" = comdat any

