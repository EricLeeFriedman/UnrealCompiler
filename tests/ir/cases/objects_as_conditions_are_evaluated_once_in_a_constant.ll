target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?declared@@YAHXZ"()
  store i32 %t0, ptr @"?r@@3HB", align 4
  ret void
}

@"?r@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca [17 x i32], align 4
  %v97 = alloca i32, align 4
  %v98 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 68, i1 false)
  store i32 10, ptr %v96, align 4
  %t0 = getelementptr inbounds i8, ptr %v96, i64 4
  store i32 10, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v96, i64 8
  store i32 201, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v96, i64 12
  store i32 212, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v96, i64 16
  store i32 11, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v96, i64 20
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v96, i64 24
  store i32 20, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v96, i64 28
  store i32 30, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v96, i64 32
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v96, i64 36
  store i32 21, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v96, i64 40
  store i32 12, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v96, i64 44
  store i32 11, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v96, i64 48
  store i32 13, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v96, i64 52
  store i32 33, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v96, i64 56
  store i32 4294967288, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v96, i64 60
  store i32 122, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v96, i64 64
  %t16 = call i32 @"?declared@@YAHXZ"()
  store i32 %t16, ptr %t15, align 4
  store i32 0, ptr %v97, align 4
  store ptr %v96, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v96, i64 68
  store ptr %t17, ptr %m1, align 8
  br label %L1
L1:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v98, align 4
  %t23 = load i32, ptr %v97, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = load i32, ptr %v98, align 4
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v97, align 4
  br label %L3
L3:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  store ptr %t28, ptr %m0, align 8
  br label %L1
L4:
  %t29 = load i32, ptr %v97, align 4
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"?declared@@YAHXZ"() comdat {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %v77 = alloca [4 x i8], align 4
  store i32 2, ptr %v75, align 4
  store i32 0, ptr %v76, align 4
  br label %L1
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v75, align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr %v75, align 4
  store i32 %t0, ptr %v77, align 4
  %t2 = call i32 @"??BV@@QEBAHXZ"(ptr %v77)
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = call i32 @"??BV@@QEBAHXZ"(ptr %v77)
  %t5 = load i32, ptr %v76, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v76, align 4
  br label %L1
L3:
  %t7 = load i32, ptr %v76, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i32, ptr %v75, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t10, 1
  ret i32 %t11
}

$"?declared@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BV@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BV@@QEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

