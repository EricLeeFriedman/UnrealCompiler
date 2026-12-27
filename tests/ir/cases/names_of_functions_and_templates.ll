target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"??$only@H@N@@YAHH@Z" }>, align 8

@"?reference@@3A6AHH@ZEA" = dso_local constant ptr @"?plain@N@@YAHH@Z", align 8

define dso_local i32 @"?h@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  ret i32 9
}

define dso_local i32 @"?plain@N@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 6
}

define dso_local i32 @"?k@M@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  ret i32 8
}

define dso_local i32 @"?take@@YAHUTake@@@Z"(i32 %a0) {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  ret i32 %t0
}

define dso_local i32 @"?two@@YAHP6AHHH@Z@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call i32 %t0(i32 1, i32 2)
  ret i32 %t1
}

define dso_local i32 @"?call@@YAHP6AHF@ZF@Z"(ptr %a0, i16 %a1) {
L0:
  %v74 = alloca ptr, align 8
  %v75 = alloca i16, align 2
  store ptr %a0, ptr %v74, align 8
  store i16 %a1, ptr %v75, align 2
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i16, ptr %v75, align 2
  %t2 = call i32 %t0(i16 %t1)
  %t3 = mul nsw i32 %t2, 100
  ret i32 %t3
}

define dso_local i32 @"?arguments@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"??$via@F@@YAHP6AHF@ZF@Z"(ptr @"??$h@F@@YAHF@Z", i16 %t0)
  %t2 = trunc i32 1 to i16
  %t3 = call i32 @"??$via@F@@YAHP6AHF@ZF@Z"(ptr @"??$k@F@N@@YAHF@Z", i16 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i32 1 to i16
  %t6 = call i32 @"?call@@YAHP6AHF@ZF@Z"(ptr @"??$h@F@@YAHF@Z", i16 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = trunc i32 1 to i16
  %t9 = call i32 @"?call@@YAHP6AHF@ZF@Z"(ptr @"??$k@F@N@@YAHF@Z", i16 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?two@@YAHP6AHHH@Z@Z"(ptr @"?k@M@@YAHHH@Z")
  %t12 = add nsw i32 %t10, %t11
  %t13 = call ptr @"??0Take@@QEAA@P6AHPEAF@Z@Z"(ptr %m0, ptr @"??$h@F@@YAHPEAF@Z")
  %t14 = load i32, ptr %m0, align 4
  %t15 = call i32 @"?take@@YAHUTake@@@Z"(i32 %t14)
  %t16 = add nsw i32 %t12, %t15
  %t17 = call ptr @"??0Take@@QEAA@P6AHPEAF@Z@Z"(ptr %m1, ptr @"??$k@F@N@@YAHPEAF@Z")
  %t18 = load i32, ptr %m1, align 4
  %t19 = call i32 @"?take@@YAHUTake@@@Z"(i32 %t18)
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define dso_local i32 @"?constructed@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Take@@QEAA@P6AHPEAF@Z@Z"(ptr %v79, ptr @"??$k@F@N@@YAHPEAF@Z")
  %t1 = call ptr @"??0Take@@QEAA@P6AHPEAF@Z@Z"(ptr %v80, ptr @"??$h@F@@YAHPEAF@Z")
  %t2 = call ptr @"??0Take@@QEAA@P6AHPEAF@Z@Z"(ptr %v81, ptr @"??$k@F@N@@YAHPEAF@Z")
  %t3 = load i32, ptr %v79, align 4
  %t4 = load i32, ptr %v80, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v81, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = call ptr @"??0Either@@QEAA@P6AHPEAF@Z@Z"(ptr %m0, ptr @"??$h@F@@YAHPEAF@Z")
  %t9 = load i32, ptr %m0, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"??0Either@@QEAA@P6AHPEAF@Z@Z"(ptr %m1, ptr @"??$k@F@N@@YAHPEAF@Z")
  %t12 = load i32, ptr %m1, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?types@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  store ptr @"?plain@N@@YAHH@Z", ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr @"?global@@3P6AHH@ZEA", align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?reference@@3A6AHH@ZEA", align 8
  %t6 = call i32 %t5(i32 1)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"??$returned@D@@YAP6AHD@ZD@Z"(i8 99)
  %t9 = call i32 %t8(i8 99)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"??$trailing@H@@YAP6AHH@ZH@Z"(i32 1)
  %t12 = call i32 %t11(i32 1)
  %t13 = add nsw i32 %t10, %t12
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"??$only@J@N@@YAHJ@Z", ptr %m0, align 8
  %t14 = load ptr, ptr %m0, align 8
  %t15 = call i32 %t14(i32 1)
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$local@H@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?arguments@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?constructed@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?types@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$only@H@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 5
}

$"??$only@H@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@F@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v12 = alloca i16, align 2
  store i16 %a0, ptr %v12, align 2
  ret i32 3
}

$"??$h@F@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$via@F@@YAHP6AHF@ZF@Z"(ptr %a0, i16 %a1) comdat {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca i16, align 2
  store ptr %a0, ptr %v62, align 8
  store i16 %a1, ptr %v63, align 2
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i16, ptr %v63, align 2
  %t2 = call i32 %t0(i16 %t1)
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"??$via@F@@YAHP6AHF@ZF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@F@N@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v24 = alloca i16, align 2
  store i16 %a0, ptr %v24, align 2
  ret i32 3
}

$"??$k@F@N@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@F@@YAHPEAF@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i32 4
}

$"??$h@F@@YAHPEAF@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Take@@QEAA@P6AHPEAF@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = call i32 %t2(ptr null)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Take@@QEAA@P6AHPEAF@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@F@N@@YAHPEAF@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 4
}

$"??$k@F@N@@YAHPEAF@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Either@@QEAA@P6AHPEAF@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Either@@QEAA@P6AHPEAF@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$returned@D@@YAP6AHD@ZD@Z"(i8 %a0) comdat {
L0:
  %v85 = alloca i8, align 1
  store i8 %a0, ptr %v85, align 1
  ret ptr @"??$only@D@N@@YAHD@Z"
}

$"??$returned@D@@YAP6AHD@ZD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$trailing@H@@YAP6AHH@ZH@Z"(i32 %a0) comdat {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  ret ptr @"?plain@N@@YAHH@Z"
}

$"??$trailing@H@@YAP6AHH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$only@J@N@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 5
}

$"??$only@J@N@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$local@H@@YAHXZ"() comdat {
L0:
  %v100 = alloca ptr, align 8
  store ptr @"??$only@H@N@@YAHH@Z", ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = call i32 %t0(i32 0)
  ret i32 %t1
}

$"??$local@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$only@D@N@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v32 = alloca i8, align 1
  store i8 %a0, ptr %v32, align 1
  ret i32 5
}

$"??$only@D@N@@YAHD@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

