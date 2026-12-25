target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca i32, align 4
  store i32 7, ptr %v68, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v68, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v68, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v68, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v68, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v68, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v68, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v68, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v68, align 4
  %t12 = call i32 @"?t6@n0@@YAHXZ"()
  %t13 = load i32, ptr %v68, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v68, align 4
  %t15 = call i32 @"?t7@n0@@YAHXZ"()
  %t16 = load i32, ptr %v68, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v68, align 4
  %t18 = call i32 @"?t8@n0@@YAHXZ"()
  %t19 = load i32, ptr %v68, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v68, align 4
  %t21 = call i32 @"?t9@n0@@YAHXZ"()
  %t22 = load i32, ptr %v68, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v68, align 4
  %t24 = call i32 @"?t10@n0@@YAHXZ"()
  %t25 = load i32, ptr %v68, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v68, align 4
  %t27 = call i32 @"?t11@n0@@YAHXZ"()
  %t28 = load i32, ptr %v68, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v68, align 4
  %t30 = call i32 @"?t5@n0@@YAHXZ"()
  %t31 = load i32, ptr %v68, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v68, align 4
  %t33 = load i32, ptr %v68, align 4
  %t34 = and i32 %t33, 2147483647
  ret i32 %t34
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v40, i32 4)
  %t1 = load i32, ptr %v40, align 4
  ret i32 %t1
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  store i32 %a1, ptr %v65, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v65, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 1, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v42, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v43, i32 %t0)
  %t2 = load i32, ptr %v43, align 4
  ret i32 %t2
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v45 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v45, i32 1, double 0x4000000000000000, ptr @.str.0)
  %t1 = load i32, ptr %v45, align 4
  ret i32 %t1
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v47 = alloca [8 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v47, i32 3)
  %t1 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = getelementptr inbounds i8, ptr %v47, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %v49 = alloca [8 x i8], align 4
  %t0 = call ptr (ptr, i32, ...) @"??0Pre@n0@@QEAA@HZZ"(ptr %v49, i32 3, i32 4, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr %v49, align 4
  %t3 = getelementptr inbounds i8, ptr %v49, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %v51 = alloca [8 x i8], align 4
  %t0 = call ptr (ptr, ptr, ...) @"??0Pre@n0@@QEAA@PEBDZZ"(ptr %v51, ptr @.str.1, double 0x4004000000000000)
  %t1 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = getelementptr inbounds i8, ptr %v51, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %v53 = alloca [8 x i8], align 4
  %t0 = call ptr (ptr, i32, ...) @"??0Pre@n0@@QEAA@HZZ"(ptr %v53, i32 9)
  %t1 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr %v53, align 4
  %t3 = getelementptr inbounds i8, ptr %v53, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v55)
  %t1 = load i32, ptr %v55, align 4
  ret i32 %t1
}

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 1, ptr %v57, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v57, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %t0, i32 %t1)
  store ptr %t0, ptr %v58, align 8
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v60, i32 4)
  %t1 = call ptr @"??0Any@n0@@QEAA@AEBU01@@Z"(ptr %v61, ptr %v60)
  %t2 = load i32, ptr %v61, align 4
  ret i32 %t2
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 1, ptr %v63, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v63, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0Any@n0@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@n0@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Pre@n0@@QEAA@HZZ"(ptr %this, i32 %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Pre@n0@@QEAA@HZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Pre@n0@@QEAA@PEBDZZ"(ptr %this, ptr %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Pre@n0@@QEAA@PEBDZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Any@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Any@n0@@QEAA@AEBU01@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

