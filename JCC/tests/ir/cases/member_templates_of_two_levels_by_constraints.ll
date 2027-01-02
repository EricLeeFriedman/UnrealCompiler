target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$g@UP@@@B1@@QEAAHUP@@@Z"(ptr %m0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$g@UP@@@B1@@QEAAHUP@@@Z"(ptr %m0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$g@UP@@@?$T2@H@@QEAAHUP@@@Z"(ptr %m0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$g@UP@@@?$T2@H@@QEAAHUP@@@Z"(ptr %m0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$H@H@@QEAAHH@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$H2@H@@QEAAHH@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v105 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$H4@H@@QEGAAHH@Z"(ptr %v105, i32 1)
  %t1 = call i32 @"?g@?$H4@H@@QEAAHH@Z"(ptr %m0, i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$H5@H@@SAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v108 = alloca i32, align 4
  store i32 0, ptr %v108, align 4
  %t0 = load i32, ptr %v108, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v108, align 4
  %t4 = load i32, ptr %v108, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v108, align 4
  %t8 = load i32, ptr %v108, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v108, align 4
  %t12 = load i32, ptr %v108, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v108, align 4
  %t16 = load i32, ptr %v108, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v108, align 4
  %t20 = load i32, ptr %v108, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v108, align 4
  %t24 = load i32, ptr %v108, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v108, align 4
  %t28 = load i32, ptr %v108, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v108, align 4
  %t32 = load i32, ptr %v108, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$g@UP@@@B1@@QEAAHUP@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  ret i32 10
}

$"??$g@UP@@@B1@@QEAAHUP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UP@@@?$T2@H@@QEAAHUP@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  ret i32 30
}

$"??$g@UP@@@?$T2@H@@QEAAHUP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  ret i32 10
}

$"?g@?$H@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H2@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  ret i32 10
}

$"?g@?$H2@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H4@H@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  ret i32 10
}

$"?g@?$H4@H@@QEGAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H4@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v88, align 4
  ret i32 20
}

$"?g@?$H4@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H5@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  ret i32 10
}

$"?g@?$H5@H@@SAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

