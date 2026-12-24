target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?p@A@n0@@2PADA" = dso_local global [9 x i8] c"abcdefgh\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca i32, align 4
  store i32 7, ptr %v46, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v46, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v46, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v46, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v46, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v46, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v46, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v46, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v46, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v46, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v46, align 4
  %t15 = load i32, ptr %v46, align 4
  %t16 = and i32 %t15, 2147483647
  ret i32 %t16
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  store i32 4, ptr %v19, align 4
  store i32 -1, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp eq i32 %t0, -1
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v19, align 4
  %t5 = icmp eq i32 %t4, -1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v43, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  store i32 4, ptr %v21, align 4
  store i32 -1, ptr %v21, align 4
  store ptr @"?f@S@n0@@QEAAHXZ", ptr %v22, align 8
  store ptr null, ptr %v22, align 8
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp ne i32 %t0, -1
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v22, align 8
  %t6 = icmp ne ptr %t5, null
  %t7 = xor i1 %t6, true
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v33)
  %t1 = call ptr @"??BB@n0@@QEBAPEADXZ"(ptr %v34)
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  ret i32 %t6
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca ptr, align 8
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t0
  store ptr %t1, ptr %v38, align 8
  %t2 = call ptr @"??BB@n0@@QEBAPEADXZ"(ptr %v37)
  %t3 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v36)
  %t4 = icmp eq ptr %t2, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v36)
  %t8 = call ptr @"??BB@n0@@QEBAPEADXZ"(ptr %v37)
  %t9 = icmp ult ptr %t7, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t6, %t11
  %t13 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v36)
  %t14 = load ptr, ptr %v38, align 8
  %t15 = ptrtoint ptr %t13 to i64
  %t16 = ptrtoint ptr %t14 to i64
  %t17 = sub i64 %t15, %t16
  %t18 = trunc i64 %t17 to i32
  %t19 = add nsw i32 %t12, %t18
  ret i32 %t19
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [6 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 24, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v41, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v41, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v41, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = call i32 @"??BA@n0@@QEBAHXZ"(ptr %v40)
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t6, 10
  %t8 = call i32 @"??BA@n0@@QEBAHXZ"(ptr %v40)
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v41, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?f@S@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@S@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BA@n0@@QEBAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?p@A@n0@@2PADA"
}

$"??BA@n0@@QEBAPEADXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@n0@@QEBAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 6 to i64
  %t1 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t0
  ret ptr %t1
}

$"??BB@n0@@QEBAPEADXZ" = comdat any

define linkonce_odr dso_local i32 @"??BA@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??BA@n0@@QEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"abcdefgh\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

