target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v156 = alloca [4 x i8], align 4
  store i32 3, ptr %v156, align 4
  %t0 = call i32 @"??$f@D@?$Foo@H@@QEAAHD@Z"(ptr %v156, i8 99)
  call void @"??$g@H@?$Foo@H@@QEAA?AU0@H@Z"(ptr %v156, ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  store i32 7, ptr %m1, align 4
  %t4 = call i32 @"??$h@H@?$Foo@H@@QEBAHAEBH@Z"(ptr %v156, ptr %m1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  call void @"??$k@D@?$Foo@H@@QEAA?AU?$Foo@D@@D@Z"(ptr %v156, ptr sret([4 x i8]) align 4 %m2, i8 99)
  %t7 = load i32, ptr %m2, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$s@H@?$Foo@D@@SAHH@Z"(i32 2)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %v158 = alloca [1 x i8], align 1
  %v159 = alloca [4 x i8], align 4
  store i32 3, ptr %v159, align 4
  %t0 = call i32 @"??$i@H@In@?$Foo@H@@QEAAHH@Z"(ptr %v158, i32 4)
  %t1 = call i32 @"??$e@H@?$Foo@H@@QEAAHH@Z"(ptr %v159, i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i8 @"??$e@D@?$Foo@H@@QEAADD@Z"(ptr %v159, i8 99)
  %t5 = sext i8 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v161 = alloca [1 x i8], align 1
  %v162 = alloca i32, align 4
  store i32 2, ptr %v162, align 4
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"??$h@H@P@@QEAAHAEBH@Z"(ptr %v161, ptr %m0)
  %t1 = call ptr @"??$j@H@P@@QEAAPEAHPEAH@Z"(ptr %v161, ptr %v162)
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$w@H@n@@YA?AU?$W@H@0@H@Z"(i32 3)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$?HH@n@@YA?AU?$W@H@0@U10@H@Z"(i32 %t1, i32 4)
  store i32 %t2, ptr %m1, align 4
  %t3 = load i32, ptr %m1, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v248 = alloca [4 x i8], align 4
  store i32 0, ptr %v248, align 4
  call void @"??$m@D@?$Bar@H@@QEAA?AU0@D@Z"(ptr %v248, ptr sret([4 x i8]) align 4 %m0, i8 99)
  %t0 = load i32, ptr %m0, align 4
  call void @"??$c@H@?$Bar@H@@QEAA?BU?$Two@HI@@H@Z"(ptr %v248, ptr sret([4 x i8]) align 4 %m1, i32 1)
  %t1 = load i32, ptr %m1, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$e@H@?$Bar@H@@QEAAHH@Z"(ptr %v248, i32 4)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$z@H@@YAHH@Z"(i32 4)
  %t1 = call i32 @"??$y@H@@YA?AU?$Two@HI@@H@Z"(i32 1)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$v@H@@YA?BU?$Two@HH@@H@Z"(i32 1)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"??$w@H@@YA?AU?$Two@HH@@H@Z"(i32 1)
  store i32 %t3, ptr %m1, align 4
  %t4 = load i32, ptr %m1, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"??$w2@H@@YA?AU?$Two@HH@@H@Z"(i32 1)
  store i32 %t7, ptr %m2, align 4
  %t8 = load i32, ptr %m2, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v252 = alloca i32, align 4
  store i32 0, ptr %v252, align 4
  %t0 = load i32, ptr %v252, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v252, align 4
  %t4 = load i32, ptr %v252, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v252, align 4
  %t8 = load i32, ptr %v252, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v252, align 4
  %t12 = load i32, ptr %v252, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v252, align 4
  %t16 = load i32, ptr %v252, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v252, align 4
  %t20 = load i32, ptr %v252, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v252, align 4
  %t24 = load i32, ptr %v252, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v252, align 4
  %t28 = load i32, ptr %v252, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??$f@D@?$Foo@H@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v68, align 1
  ret i32 1
}

$"??$f@D@?$Foo@H@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local void @"??$g@H@?$Foo@H@@QEAA?AU0@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 3, ptr %ret, align 4
  ret void
}

$"??$g@H@?$Foo@H@@QEAA?AU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@?$Foo@H@@QEBAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$h@H@?$Foo@H@@QEBAHAEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$k@D@?$Foo@H@@QEAA?AU?$Foo@D@@D@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 3, ptr %ret, align 4
  ret void
}

$"??$k@D@?$Foo@H@@QEAA?AU?$Foo@D@@D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@?$Foo@D@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  ret i32 %t0
}

$"??$s@H@?$Foo@D@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$i@H@In@?$Foo@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  ret i32 %t0
}

$"??$i@H@In@?$Foo@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@H@?$Foo@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v98, align 4
  ret i32 5
}

$"??$e@H@?$Foo@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i8 @"??$e@D@?$Foo@H@@QEAADD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v103, align 1
  %t0 = trunc i32 6 to i8
  ret i8 %t0
}

$"??$e@D@?$Foo@H@@QEAADD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@P@@QEAAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v120, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$h@H@P@@QEAAHAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$j@H@P@@QEAAPEAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v124 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  ret ptr %t0
}

$"??$j@H@P@@QEAAPEAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w@H@n@@YA?AU?$W@H@0@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v147 = alloca i32, align 4
  store i32 %a0, ptr %v147, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v147, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$w@H@n@@YA?AU?$W@H@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HH@n@@YA?AU?$W@H@0@U10@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v151 = alloca [4 x i8], align 4
  %v152 = alloca i32, align 4
  store i32 %a0, ptr %v151, align 4
  store i32 %a1, ptr %v152, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v151, align 4
  %t1 = load i32, ptr %v152, align 4
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$?HH@n@@YA?AU?$W@H@0@U10@H@Z" = comdat any

define linkonce_odr dso_local void @"??$m@D@?$Bar@H@@QEAA?AU0@D@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v194 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v194, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i8, ptr %v194, align 1
  %t1 = sext i8 %t0 to i32
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"??$m@D@?$Bar@H@@QEAA?AU0@D@Z" = comdat any

define linkonce_odr dso_local void @"??$c@H@?$Bar@H@@QEAA?BU?$Two@HI@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v199 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v199, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 7, ptr %ret, align 4
  ret void
}

$"??$c@H@?$Bar@H@@QEAA?BU?$Two@HI@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@H@?$Bar@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v204 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v204, align 4
  %t0 = load i32, ptr %v204, align 4
  ret i32 %t0
}

$"??$e@H@?$Bar@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$z@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v212 = alloca i32, align 4
  store i32 %a0, ptr %v212, align 4
  %t0 = load i32, ptr %v212, align 4
  ret i32 %t0
}

$"??$z@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$y@H@@YA?AU?$Two@HI@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v220 = alloca i32, align 4
  store i32 %a0, ptr %v220, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$y@H@@YA?AU?$Two@HI@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$v@H@@YA?BU?$Two@HH@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v228 = alloca i32, align 4
  store i32 %a0, ptr %v228, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$v@H@@YA?BU?$Two@HH@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w@H@@YA?AU?$Two@HH@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v236 = alloca i32, align 4
  store i32 %a0, ptr %v236, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$w@H@@YA?AU?$Two@HH@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w2@H@@YA?AU?$Two@HH@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v244 = alloca i32, align 4
  store i32 %a0, ptr %v244, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$w2@H@@YA?AU?$Two@HH@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

