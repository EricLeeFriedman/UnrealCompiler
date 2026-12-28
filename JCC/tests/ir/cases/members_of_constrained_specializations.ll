target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$B@H@n0@@SAHXZ"()
  %t1 = call i32 @"?f@?$B@D@n0@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"?f@?$B@H@n1@@SAHXZ"()
  %t1 = call i32 @"?f@?$B@D@n1@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 6, ptr %m1, align 4
  %t7 = load i32, ptr %m1, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@H$00@n2@@SAHXZ"()
  %t1 = call i32 @"?f@?$B@D$00@n2@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?g@?$B@H$04@n2@@QEAAHHH@Z"(ptr %m0, i32 1, i32 2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i32 1 to i8
  %t8 = call i32 @"?g@?$B@D$04@n2@@QEAAHDH@Z"(ptr %m1, i8 %t7, i32 2)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"?f@?$B@D$02@n2@@SAHXZ"()
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$P@$$V@n3@@SAHXZ"()
  %t1 = call i32 @"?f@?$P@H@n3@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f@?$Q@HH@n3@@QEAAHXZ"(ptr %m0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f@?$Q@HPEAH@n3@@QEAAHXZ"(ptr %m1)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  %t3 = call i32 @"?run@n2@@YAHXZ"()
  %t4 = xor i32 %t2, %t3
  %t5 = call i32 @"?run@n3@@YAHXZ"()
  %t6 = xor i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?f@?$B@H@n0@@SAHXZ"() comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 3, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 0, %t0
  ret i32 %t1
}

$"?f@?$B@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@D@n0@@SAHXZ"() comdat {
L0:
  %v33 = alloca i32, align 4
  store i32 5, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

$"?f@?$B@D@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@H@n1@@SAHXZ"() comdat {
L0:
  %v56 = alloca i32, align 4
  store i32 3, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = add nsw i32 0, %t0
  ret i32 %t1
}

$"?f@?$B@H@n1@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@D@n1@@SAHXZ"() comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 5, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

$"?f@?$B@D@n1@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@H$00@n2@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$B@H$00@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@D$00@n2@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$B@D$00@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@H$04@n2@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca i32, align 4
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v103, align 4
  store i32 %a1, ptr %v104, align 4
  %t0 = add nsw i32 5, 1
  ret i32 %t0
}

$"?g@?$B@H$04@n2@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@D$04@n2@@QEAAHDH@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca i8, align 1
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v98, align 1
  store i32 %a1, ptr %v99, align 4
  ret i32 5
}

$"?g@?$B@D$04@n2@@QEAAHDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@D$02@n2@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?f@?$B@D$02@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$P@$$V@n3@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$P@$$V@n3@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$P@H@n3@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$P@H@n3@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Q@HH@n3@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$Q@HH@n3@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Q@HPEAH@n3@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@?$Q@HPEAH@n3@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

