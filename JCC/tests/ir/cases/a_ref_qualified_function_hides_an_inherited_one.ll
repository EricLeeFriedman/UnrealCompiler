target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v48 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@U2@@QEGBAHXZ"(ptr %v48)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v49 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@U3@@QEGBAHH@Z"(ptr %v49, i32 0)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v50 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@U4@@QEGBAHXZ"(ptr %v50)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v51 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@U5@@QEGBAHXZ"(ptr %v51)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@U1@@QEAAHXZ"(ptr %v52)
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v53 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@U7@@QEGAAHXZ"(ptr %v53)
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.1"(ptr %m1)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.2"(ptr %m2)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"lambda.3"(ptr %m3)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"lambda.4"(ptr %m4)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"lambda.5"(ptr %m5)
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?h@U7@@QEHAAHXZ"(ptr %m6)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?h@U1@@QEAAHXZ"(ptr %m7)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?h@U5@@QEHAAHXZ"(ptr %m8)
  call void @"?told@@YAXH@Z"(i32 %t8)
  ret void
}

define linkonce_odr dso_local i32 @"?h@U2@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"?h@U2@@QEGBAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v45, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?h@U3@@QEGBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  ret i32 8
}

$"?h@U3@@QEGBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@U4@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"?h@U4@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U5@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"?h@U5@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?h@U1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U7@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?h@U7@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U7@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?h@U7@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U5@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?h@U5@@QEHAAHXZ" = comdat any

