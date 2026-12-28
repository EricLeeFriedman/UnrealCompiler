target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

@"?started@@3HA" = internal global i32 0, align 4

@"?sizes@@3PAHA" = dso_local global [8 x i32] [i32 5, i32 9, i32 16, i32 32, i32 32, i32 6, i32 6, i32 32], align 16

@"?before@@3HA" = dso_local global i32 0, align 64

@"?after@@3HA" = dso_local global i32 0, align 64

define dso_local void @"?done@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3HA", align 4
  ret void
}

define dso_local i32 @"?cleaned@@YAHXZ"() {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 1, ptr %v48, align 4
  store i32 2, ptr %v49, align 4
  store i32 3, ptr %v50, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load i32, ptr %v49, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v50, align 4
  %t4 = add nsw i32 %t2, %t3
  call void @"?done@@YAXPEAH@Z"(ptr %v50)
  call void @"?done@@YAXPEAH@Z"(ptr %v49)
  call void @"?done@@YAXPEAH@Z"(ptr %v48)
  ret i32 %t4
}

define dso_local void @"?at_start@@YAXXZ"() {
L0:
  store i32 7, ptr @"?started@@3HA", align 4
  ret void
}

define dso_local void @"?at_end@@YAXXZ"() {
L0:
  store i32 0, ptr @"?ended@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %t0 = call i32 @"?cleaned@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?started@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v54, align 4
  store ptr @"?sizes@@3PAHA", ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr @"?sizes@@3PAHA", i64 32
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v55, align 4
  %t13 = load i32, ptr %v54, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load i32, ptr %v55, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v54, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v54, align 4
  %t20 = ptrtoint ptr @"?before@@3HA" to i64
  %t21 = sext i32 64 to i64
  %t22 = urem i64 %t20, %t21
  %t23 = sext i32 0 to i64
  %t24 = icmp ne i64 %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t19, %t25
  %t27 = ptrtoint ptr @"?after@@3HA" to i64
  %t28 = sext i32 64 to i64
  %t29 = urem i64 %t27, %t28
  %t30 = sext i32 0 to i64
  %t31 = icmp ne i64 %t29, %t30
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t26, %t32
  ret i32 %t33
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"?at_start@@YAXXZ", ptr null }]

@llvm.global_dtors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"?at_end@@YAXXZ", ptr null }]

