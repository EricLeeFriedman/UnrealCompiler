target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a_@n0@@3PAHA" = dso_local global [25088 x i8] zeroinitializer, align 16

@"?a_@n1@@3PAHA" = dso_local global [271572 x i8] zeroinitializer, align 16

@"?a_@n2@@3PAHA" = dso_local global [753 x i32] zeroinitializer, align 16

@"?a_@n3@@3PAHA" = dso_local global [883 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 25088, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 271572, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 3012, %t0
  %t2 = call i32 @"?f@n2@@YAHXZ"()
  %t3 = srem i32 %t2, 100
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t1, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 3532, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?run@n2@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?run@n3@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?f@n2@@YAHXZ"() comdat {
L0:
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca i32, align 4
  %v99 = alloca [8 x i8], align 4
  %v100 = alloca [8 x i8], align 4
  %v101 = alloca [8 x i8], align 4
  %v102 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0A@n2@@QEAA@H@Z"(ptr %v96, i32 1)
  %t1 = call ptr @"??0A@n2@@QEAA@H@Z"(ptr %v97, i32 2)
  %t2 = call ptr @"??4P@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %v96, ptr %v97)
  %t3 = load i32, ptr %v96, align 4
  store i32 %t3, ptr %v98, align 4
  %t4 = call ptr @"??4P@n2@@QEAAAEAU01@$$QEAU01@@Z"(ptr %v96, ptr %v97)
  %t5 = load i32, ptr %v98, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v96, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v98, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v99, i8 0, i64 8, i1 false)
  %t9 = call ptr @"??0P@n2@@QEAA@H@Z"(ptr %v99, i32 1)
  %t10 = getelementptr inbounds i8, ptr %v99, i64 4
  store i32 2, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 8, i1 false)
  %t11 = call ptr @"??0P@n2@@QEAA@H@Z"(ptr %v100, i32 3)
  %t12 = getelementptr inbounds i8, ptr %v100, i64 4
  store i32 4, ptr %t12, align 4
  %t13 = call ptr @"??4P@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %v99, ptr %v100)
  %t14 = getelementptr inbounds i8, ptr %v99, i64 4
  %t15 = getelementptr inbounds i8, ptr %v100, i64 4
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  %t17 = load i32, ptr %v98, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load i32, ptr %v99, align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = getelementptr inbounds i8, ptr %v99, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  store i32 %t23, ptr %v98, align 4
  %t24 = call ptr @"??0C@n2@@QEAA@H@Z"(ptr %v101, i32 1)
  %t25 = call ptr @"??0C@n2@@QEAA@H@Z"(ptr %v102, i32 2)
  %t26 = call ptr @"??4C@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %v101, ptr %v102)
  %t27 = load i32, ptr %v98, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = load i32, ptr %v101, align 4
  %t30 = add nsw i32 %t28, %t29
  %t31 = getelementptr inbounds i8, ptr %v101, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  ret i32 %t33
}

$"?f@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v77, align 4
  %t3 = call ptr @"??0P@n2@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@n2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4P@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4P@n2@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4P@n2@@QEAAAEAU01@$$QEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 50
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4P@n2@@QEAAAEAU01@$$QEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0P@n2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v91, align 4
  %t2 = call ptr @"??0A@n2@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v91, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@n2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v93, align 8
  %t2 = call ptr @"??4A@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v93, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4C@n2@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4A@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??4P@n2@@QEAAAEAU01@AEBU01@@Z"(ptr %t1, ptr %t0)
  ret ptr %t1
}

$"??4A@n2@@QEAAAEAU01@AEBU01@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

