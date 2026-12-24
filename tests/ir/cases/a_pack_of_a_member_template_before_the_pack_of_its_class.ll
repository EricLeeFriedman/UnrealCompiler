target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca i32, align 4
  store i32 7, ptr %v53, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v53, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v53, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v53, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v53, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v53, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v53, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v53, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v53, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v53, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v53, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v53, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v53, align 4
  %t18 = load i32, ptr %v53, align 4
  %t19 = and i32 %t18, 2147483647
  ret i32 %t19
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  store i32 0, ptr %m1, align 4
  %t0 = call i32 @"??$g@$$V@?$S@H@n0@@QEAAH$$QEAH@Z"(ptr %m0, ptr %m1)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v50, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store i32 0, ptr %m2, align 4
  %t0 = call i32 @"??$g@H@?$S@H@n0@@QEAAH$$QEAH0@Z"(ptr %m0, ptr %m2, ptr %m1)
  ret i32 %t0
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store i32 0, ptr %m2, align 4
  %t0 = call i32 @"??$g@$$V@?$S@HH@n0@@QEAAH$$QEAH0@Z"(ptr %m0, ptr %m2, ptr %m1)
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$g@$$V@?$S@$$V@n0@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t0 = call i32 @"??$h@DH@?$R@HH@n0@@QEAAH$$QEAU?$tup@HD@1@$$QEAU?$tup@HH@1@@Z"(ptr %m0, ptr %m2, ptr %m1)
  ret i32 %t0
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 3, ptr %m1, align 4
  store i32 2, ptr %m2, align 4
  %t0 = call i32 @"??$k@H$$V@?$R@HH@n0@@QEAAHH$$QEAH0@Z"(ptr %m0, i32 1, ptr %m2, ptr %m1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$g@$$V@?$S@H@n0@@QEAAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 0, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$g@$$V@?$S@H@n0@@QEAAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S@H@n0@@QEAAH$$QEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v151 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v151, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$g@H@?$S@H@n0@@QEAAH$$QEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$$V@?$S@HH@n0@@QEAAH$$QEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 0, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$g@$$V@?$S@HH@n0@@QEAAH$$QEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$$V@?$S@$$V@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 0, %t0
  %t2 = add i64 %t1, 0
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$g@$$V@?$S@$$V@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@DH@?$R@HH@n0@@QEAAH$$QEAU?$tup@HD@1@$$QEAU?$tup@HH@1@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$h@DH@?$R@HH@n0@@QEAAH$$QEAU?$tup@HD@1@$$QEAU?$tup@HH@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H$$V@?$R@HH@n0@@QEAAHH$$QEAH0@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store ptr %a1, ptr %v55, align 8
  store ptr %a2, ptr %v56, align 8
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i32 10 to i64
  %t3 = mul i64 0, %t2
  %t4 = sext i32 %t1 to i64
  %t5 = add i64 %t4, %t3
  %t6 = add i64 %t5, 2
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

$"??$k@H$$V@?$R@HH@n0@@QEAAHH$$QEAH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

