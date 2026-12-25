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
  %v54 = alloca [1 x i8], align 1
  %t0 = call i32 @"?k@?$A@H@@QEGAAHH@Z"(ptr %v54, i32 1)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v55 = alloca [1 x i8], align 1
  %t0 = call i32 @"?k@?$A@H@@QEGBAHH@Z"(ptr %v55, i32 1)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v56 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$B@H@@QEGAAHH@Z"(ptr %v56, i32 1)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v57 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$D@H@@QEBAHH@Z"(ptr %v57, i32 0)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v58 = alloca [1 x i8], align 1
  %t0 = call i32 @"?k@?$A@H@@QEGAAHH@Z"(ptr %v58, i32 1)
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
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@D@@QEAAHXZ"(ptr %m0)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?g@?$A@D@@QEAAHXZ"(ptr %m1)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?k@?$B@H@@QEHAAHH@Z"(ptr %m2, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?m@?$A@H@@QEHAAHH@Z"(ptr %m3, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"lambda.0"(ptr %m4)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"lambda.1"(ptr %m5)
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"lambda.2"(ptr %m6)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"lambda.3"(ptr %m7)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"lambda.4"(ptr %m8)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?k@?$D@H@@QEHAAHH@Z"(ptr %m9, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?g@?$D@H@@QEHAAHXZ"(ptr %m10)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?g@?$D@D@@QEHAAHXZ"(ptr %m11)
  call void @"?told@@YAXH@Z"(i32 %t11)
  ret void
}

define linkonce_odr dso_local i32 @"?f@?$B@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"?f@?$B@D@@QEAAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v51, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?g@?$A@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?g@?$A@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@?$B@H@@QEHAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  ret i32 13
}

$"?k@?$B@H@@QEHAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$A@H@@QEHAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  ret i32 5
}

$"?m@?$A@H@@QEHAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@?$A@H@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  ret i32 3
}

$"?k@?$A@H@@QEGAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@?$A@H@@QEGBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  ret i32 4
}

$"?k@?$A@H@@QEGBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$B@H@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  ret i32 14
}

$"?m@?$B@H@@QEGAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$D@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  ret i32 23
}

$"?g@?$D@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@?$D@H@@QEHAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  ret i32 22
}

$"?k@?$D@H@@QEHAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$D@H@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 21
}

$"?g@?$D@H@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$D@D@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 21
}

$"?g@?$D@D@@QEHAAHXZ" = comdat any

