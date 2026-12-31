target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?i@n0@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??0X@n0@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local ptr @"??0X@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca [1 x i8], align 1
  %v57 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"?i@n0@@3HA", align 4
  %t1 = call ptr @"??0X@n0@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call ptr @"??0?$Foo@UX@n0@@@n0@@QEAA@UX@1@@Z"(ptr %v54, ptr %m0)
  %t3 = trunc i32 100 to i8
  %t4 = call ptr @"??0?$A@D@n0@@QEAA@D@Z"(ptr %v55, i8 %t3)
  %t5 = call ptr @"??0?$A@H@n0@@QEAA@H@Z"(ptr %v56, i32 100)
  %t6 = call ptr @"??0?$A@H@n0@@QEAA@H@Z"(ptr %v57, i32 100)
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 2, %t7
  %t9 = zext i1 false to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 4, %t11
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 8, %t14
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 16, %t17
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [16 x i8], align 8
  %v78 = alloca [8 x i8], align 4
  %v79 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 8, i1 false)
  store i32 1, ptr %v76, align 4
  %t0 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v77, i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %v77, align 8
  %t1 = getelementptr inbounds i8, ptr %v77, i64 8
  store double 0x4000000000000000, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 8, i1 false)
  store i32 3, ptr %v78, align 4
  %t2 = getelementptr inbounds i8, ptr %v78, i64 4
  store i8 99, ptr %t2, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v79, i8 0, i64 16, i1 false)
  store double 0x4000000000000000, ptr %v79, align 8
  %t3 = getelementptr inbounds i8, ptr %v79, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = add i64 8, 16
  %t5 = sext i32 100 to i64
  %t6 = mul i64 8, %t5
  %t7 = add i64 %t4, %t6
  %t8 = sext i32 1000 to i64
  %t9 = mul i64 16, %t8
  %t10 = add i64 %t7, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v110 = alloca [12 x i8], align 4
  %v111 = alloca [4 x i32], align 4
  %v112 = alloca [16 x i8], align 8
  %v113 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 12, i1 false)
  store i32 1, ptr %v110, align 4
  %t0 = getelementptr inbounds i8, ptr %v110, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v110, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??$?0$03@?$Sp@J@n2@@QEAA@AEAY03J@Z"(ptr %v112, ptr %v111)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v113, ptr align 8 %v112, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v112, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 100, %t4
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 12, %t6
  %t8 = getelementptr inbounds i8, ptr %v113, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 1000, %t9
  %t11 = sext i32 %t10 to i64
  %t12 = add i64 %t7, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 7, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v115, align 4
  %t4 = load i32, ptr %v115, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v115, align 4
  %t8 = load i32, ptr %v115, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v115, align 4
  %t12 = load i32, ptr %v115, align 4
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0?$Foo@UX@n0@@@n0@@QEAA@UX@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call ptr @"??0X@n0@@QEAA@AEBU01@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Foo@UX@n0@@@n0@@QEAA@UX@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$A@D@n0@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v40, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$A@D@n0@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$A@H@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$A@H@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$03@?$Sp@J@n2@@QEAA@AEAY03J@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v103, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 4, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$03@?$Sp@J@n2@@QEAA@AEAY03J@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

