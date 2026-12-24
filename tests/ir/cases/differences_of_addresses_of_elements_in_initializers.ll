target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?items@@3PAHA" = dso_local global [5 x i32] zeroinitializer, align 4

@"?rows@@3PAURow@@A" = dso_local global [36 x i8] zeroinitializer, align 4

@"?grid@@3PAY03HA" = dso_local global [48 x i8] zeroinitializer, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 4
  store i64 %t9, ptr @"?numbers@@3_JA", align 8
  ret void
}

@"?numbers@@3_JA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 4 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 4
  store i64 %t9, ptr @"?back@@3_JA", align 8
  ret void
}

@"?back@@3_JA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr @"?rows@@3PAURow@@A", i64 %t1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr @"?rows@@3PAURow@@A", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 12
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr @"?objects@@3HA", align 4
  ret void
}

@"?objects@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?grid@@3PAY03HA", i64 %t1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr @"?grid@@3PAY03HA", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 16
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr @"?lines@@3HA", align 4
  ret void
}

@"?lines@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr @"?bytes@@3JA", align 4
  ret void
}

@"?bytes@@3JA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 2
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr @"?halves@@3JA", align 4
  ret void
}

@"?halves@@3JA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.6"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?span@@3USpan@@A", i8 0, i64 16, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  store ptr %t2, ptr @"?span@@3USpan@@A", align 8
  %t3 = getelementptr inbounds i8, ptr @"?span@@3USpan@@A", i64 8
  %t4 = sext i32 4 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t8
  %t10 = ptrtoint ptr %t6 to i64
  %t11 = ptrtoint ptr %t9 to i64
  %t12 = sub i64 %t10, %t11
  %t13 = sdiv exact i64 %t12, 4
  %t14 = trunc i64 %t13 to i32
  store i32 %t14, ptr %t3, align 4
  ret void
}

@"?span@@3USpan@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = ptrtoint ptr %t2 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sdiv exact i64 %t8, 4
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t10
  store ptr %t11, ptr @"?past@@3PEAHEA", align 8
  ret void
}

@"?past@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.8"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t4
  %t6 = call i32 @"?length@@YAHPEBH0@Z"(ptr %t5, ptr %t2)
  store i32 %t6, ptr @"?counted@@3HA", align 4
  ret void
}

@"?counted@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.9"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = call ptr @"?next@@YAPEBHPEBH@Z"(ptr %t2)
  store ptr %t3, ptr @"?second@@3PEBHEB", align 8
  ret void
}

@"?second@@3PEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.39.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.39.0.guard")
  %t4 = load atomic i32, ptr @"static.39.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v39 = getelementptr inbounds i8, ptr @"static.39.0", i64 0
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t10
  %t12 = ptrtoint ptr %t8 to i64
  %t13 = ptrtoint ptr %t11 to i64
  %t14 = sub i64 %t12, %t13
  %t15 = sdiv exact i64 %t14, 4
  store i64 %t15, ptr %v39, align 8
  call void @_Init_thread_footer(ptr @"static.39.0.guard")
  br label %L3
L3:
  %t16 = load i64, ptr @"?numbers@@3_JA", align 8
  %t17 = load i64, ptr @"?back@@3_JA", align 8
  %t18 = sext i32 2 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = add nsw i64 %t16, %t19
  %t21 = load i32, ptr @"?objects@@3HA", align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = sext i32 %t22 to i64
  %t24 = add nsw i64 %t20, %t23
  %t25 = load i32, ptr @"?lines@@3HA", align 4
  %t26 = mul nsw i32 %t25, 1000
  %t27 = sext i32 %t26 to i64
  %t28 = add nsw i64 %t24, %t27
  %t29 = load i32, ptr @"?bytes@@3JA", align 4
  %t30 = mul nsw i32 %t29, 10000
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 %t28, %t31
  %t33 = load i32, ptr @"?halves@@3JA", align 4
  %t34 = mul nsw i32 %t33, 1000000
  %t35 = sext i32 %t34 to i64
  %t36 = add nsw i64 %t32, %t35
  %t37 = load i64, ptr @"static.39.0", align 8
  %t38 = sext i32 100000000 to i64
  %t39 = mul nsw i64 %t37, %t38
  %t40 = add nsw i64 %t36, %t39
  %t41 = trunc i64 %t40 to i32
  %t42 = getelementptr inbounds i8, ptr @"?span@@3USpan@@A", i64 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = add nsw i32 %t41, %t44
  %t46 = load ptr, ptr @"?past@@3PEAHEA", align 8
  %t47 = ptrtoint ptr %t46 to i64
  %t48 = ptrtoint ptr @"?items@@3PAHA" to i64
  %t49 = sub i64 %t47, %t48
  %t50 = sdiv exact i64 %t49, 4
  %t51 = trunc i64 %t50 to i32
  %t52 = add nsw i32 %t45, %t51
  %t53 = load ptr, ptr @"?span@@3USpan@@A", align 8
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t55
  %t57 = icmp eq ptr %t53, %t56
  %t58 = zext i1 %t57 to i32
  %t59 = add nsw i32 %t52, %t58
  %t60 = load i32, ptr @"?counted@@3HA", align 4
  %t61 = mul nsw i32 %t60, 10
  %t62 = add nsw i32 %t59, %t61
  %t63 = load ptr, ptr @"?second@@3PEBHEB", align 8
  %t64 = ptrtoint ptr %t63 to i64
  %t65 = ptrtoint ptr @"?items@@3PAHA" to i64
  %t66 = sub i64 %t64, %t65
  %t67 = sdiv exact i64 %t66, 4
  %t68 = trunc i64 %t67 to i32
  %t69 = add nsw i32 %t62, %t68
  ret i32 %t69
}

define linkonce_odr dso_local i32 @"?length@@YAHPEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %v30, align 8
  %t4 = mul i64 1, 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  store ptr %t5, ptr %v30, align 8
  %t6 = load i32, ptr %v33, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v33, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v33, align 4
  ret i32 %t8
}

$"?length@@YAHPEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"?next@@YAPEBHPEBH@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = mul i64 1, 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  store ptr %t2, ptr %v34, align 8
  %t3 = load ptr, ptr %v34, align 8
  ret ptr %t3
}

$"?next@@YAPEBHPEBH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.39.0" = internal global i64 0, align 8

@"static.39.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

