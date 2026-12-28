target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v19 = alloca [16 x i8], align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 16, %t0
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v28 = alloca [32 x i8], align 32
  %t0 = sext i32 10 to i64
  %t1 = mul i64 32, %t0
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v48 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$U@HN@n2@@QEAA@XZ"(ptr %v48)
  %t1 = trunc i64 8 to i32
  call void @"??1?$U@HN@n2@@QEAA@XZ"(ptr %v48)
  ret i32 %t1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v65 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$U@HN@n3@@QEAA@XZ"(ptr %v65)
  %t1 = trunc i64 8 to i32
  call void @"??1?$U@HN@n3@@QEAA@XZ"(ptr %v65)
  ret i32 %t1
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 16, %t0
  %t2 = call i32 @"??$g@DN@n4@@YAHXZ"()
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 16, %t0
  %t2 = add i64 %t1, 16
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v86 = alloca i32, align 4
  store i32 0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v86, align 4
  %t4 = load i32, ptr %v86, align 4
  %t5 = mul nsw i32 %t4, 7
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v86, align 4
  %t8 = load i32, ptr %v86, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v86, align 4
  %t12 = load i32, ptr %v86, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v86, align 4
  %t16 = load i32, ptr %v86, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v86, align 4
  %t20 = load i32, ptr %v86, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v86, align 4
  %t24 = load i32, ptr %v86, align 4
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0?$U@HN@n2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$U@HN@n2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$U@HN@n2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$U@HN@n2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$U@HN@n3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$U@HN@n3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$U@HN@n3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$U@HN@n3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@DN@n4@@YAHXZ"() comdat {
L0:
  %v75 = alloca [3 x i8], align 8
  %t0 = ptrtoint ptr %v75 to i64
  %t1 = sext i32 7 to i64
  %t2 = and i64 %t0, %t1
  %t3 = add i64 1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$g@DN@n4@@YAHXZ" = comdat any

