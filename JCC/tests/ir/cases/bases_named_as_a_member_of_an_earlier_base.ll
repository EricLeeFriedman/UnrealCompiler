target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  store i32 7, ptr %v45, align 4
  %t0 = call i32 @"?t0@n0@@YAHXZ"()
  %t1 = load i32, ptr %v45, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v45, align 4
  %t3 = call i32 @"?t1@n0@@YAHXZ"()
  %t4 = load i32, ptr %v45, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v45, align 4
  %t6 = call i32 @"?t2@n0@@YAHXZ"()
  %t7 = load i32, ptr %v45, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v45, align 4
  %t9 = load i32, ptr %v45, align 4
  %t10 = and i32 %t9, 2147483647
  ret i32 %t10
}

define internal i32 @"?t0@n0@@YAHXZ"() {
L0:
  %v37 = alloca [40 x i8], align 4
  %t0 = call ptr @"??0C@n0@@QEAA@XZ"(ptr %v37)
  %t1 = trunc i64 40 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 3 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v37, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v42, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v39 = alloca [44 x i8], align 4
  %t0 = call ptr @"??0B@n0@@QEAA@XZ"(ptr %v39)
  %t1 = getelementptr inbounds i8, ptr %v39, i64 40
  store i32 2, ptr %t1, align 4
  %t2 = trunc i64 44 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v39, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  %t9 = getelementptr inbounds i8, ptr %v39, i64 40
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0C@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B@n0@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = sext i32 3 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store i32 5, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0B@n0@@QEAA@XZ" = comdat any

