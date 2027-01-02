target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define linkonce_odr dso_local void @"??__Eg@@3UT15@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0T15@@QEAA@XZ"(ptr @"?g@@3UT15@@A")
  ret void
}

$"??__Eg@@3UT15@@A@@YAXXZ" = comdat any

$"?g@@3UT15@@A" = comdat any

@"?g@@3UT15@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__Eh@@3UT12@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0T12@@QEAA@XZ"(ptr @"?h@@3UT12@@A")
  ret void
}

$"??__Eh@@3UT12@@A@@YAXXZ" = comdat any

$"?h@@3UT12@@A" = comdat any

@"?h@@3UT12@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = call i8 @"??$ob@UA15@@@@YA?AUA15@@XZ"()
  store i8 %t0, ptr %m1, align 1
  call void @"??BA15@@QEBA?AUT15@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [4 x i8], align 4
  call void @"??BA15@@QEBA?AUT15@@XZ"(ptr %v41, ptr sret([4 x i8]) align 4 %v42)
  %t0 = load i32, ptr %v42, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca [4 x i8], align 4
  call void @"??BA15@@QEBA?AUT15@@XZ"(ptr %v44, ptr sret([4 x i8]) align 4 %v45)
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = call i8 @"??$ob@UA12@@@@YA?AUA12@@XZ"()
  store i8 %t0, ptr %m1, align 1
  call void @"??BA12@@QEBA?AUT12@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v49 = alloca [1 x i8], align 1
  call void @"??BA15@@QEBA?AUT15@@XZ"(ptr %v49, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca [4 x i8], align 4
  %t0 = call i8 @"??$ob@UA15@@@@YA?AUA15@@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call ptr @"??BA15@@QEAA$$QEAUT15@@XZ"(ptr %m0)
  %t2 = call ptr @"??0T15@@QEAA@$$QEAU0@@Z"(ptr %v51, ptr %t1)
  %t3 = load i32, ptr %v51, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca i32, align 4
  store i32 0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v53, align 4
  %t4 = load i32, ptr %v53, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v53, align 4
  %t8 = load i32, ptr %v53, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v53, align 4
  %t12 = load i32, ptr %v53, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v53, align 4
  %t16 = load i32, ptr %v53, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v53, align 4
  %t20 = load i32, ptr %v53, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v53, align 4
  %t24 = load i32, ptr %v53, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v53, align 4
  %t28 = load i32, ptr %v53, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v53, align 4
  %t32 = load i32, ptr %v53, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local ptr @"??0T15@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T15@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T12@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T12@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i8 @"??$ob@UA15@@@@YA?AUA15@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$ob@UA15@@@@YA?AUA15@@XZ" = comdat any

define linkonce_odr dso_local void @"??BA15@@QEBA?AUT15@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 6, ptr @"?g@@3UT15@@A", align 4
  %t0 = call ptr @"??0T15@@QEAA@XZ"(ptr %ret)
  ret void
}

$"??BA15@@QEBA?AUT15@@XZ" = comdat any

define linkonce_odr dso_local i8 @"??$ob@UA12@@@@YA?AUA12@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$ob@UA12@@@@YA?AUA12@@XZ" = comdat any

define linkonce_odr dso_local void @"??BA12@@QEBA?AUT12@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 6, ptr @"?h@@3UT12@@A", align 4
  %t0 = call ptr @"??0T12@@QEAA@XZ"(ptr %ret)
  ret void
}

$"??BA12@@QEBA?AUT12@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BA15@@QEAA$$QEAUT15@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 5, ptr @"?g@@3UT15@@A", align 4
  ret ptr @"?g@@3UT15@@A"
}

$"??BA15@@QEAA$$QEAUT15@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T15@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0T15@@QEAA@$$QEAU0@@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Eg@@3UT15@@A@@YAXXZ", ptr @"?g@@3UT15@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Eh@@3UT12@@A@@YAXXZ", ptr @"?h@@3UT12@@A" }]

@llvm.used = appending global [2 x ptr] [ptr @"?g@@3UT15@@A", ptr @"?h@@3UT12@@A"], section "llvm.metadata"

