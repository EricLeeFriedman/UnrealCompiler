target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"table" = internal global <{ ptr, ptr, ptr }> <{ ptr @"query", ptr @"release", ptr @"query" }>, align 16

@"plain" = internal global <{ ptr }> <{ ptr @"query" }>, align 8

@"same" = internal global <{ ptr }> <{ ptr @"query" }>, align 8

define dso_local i32 @"release"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"fences"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  fence acquire
  fence release
  fence seq_cst
  fence syncscope("singlethread") acq_rel
  fence syncscope("singlethread") seq_cst
  %t0 = load i32, ptr %v21, align 4
  fence seq_cst
  ret i32 1
}

define dso_local i32 @"exchange"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store i32 1, ptr %v24, align 4
  store i32 2, ptr %v25, align 4
  store ptr %v24, ptr %v26, align 8
  store ptr %v26, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = cmpxchg ptr %t0, ptr %v25, ptr %v24 seq_cst seq_cst, align 8
  %t2 = extractvalue { ptr, i1 } %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  store i32 %t3, ptr %v28, align 4
  %t4 = load ptr, ptr %v27, align 8
  %t5 = cmpxchg ptr %t4, ptr %v24, ptr %v25 seq_cst seq_cst, align 8
  %t6 = extractvalue { ptr, i1 } %t5, 1
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t8 = load i32, ptr %v28, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v28, align 4
  %t10 = load ptr, ptr %v27, align 8
  %t11 = cmpxchg ptr %t10, ptr null, ptr null seq_cst seq_cst, align 8
  %t12 = extractvalue { ptr, i1 } %t11, 0
  %t13 = load i32, ptr %t12, align 4
  %t14 = load i32, ptr %v28, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v28, align 4
  %t16 = load ptr, ptr %v27, align 8
  %t17 = atomicrmw xchg ptr %t16, ptr %v24 seq_cst, align 8
  %t18 = icmp eq ptr %t17, %v25
  %t19 = load i32, ptr %v28, align 4
  %t20 = zext i1 %t18 to i32
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v28, align 4
  %t22 = load ptr, ptr %v27, align 8
  store atomic ptr null, ptr %t22 seq_cst, align 8
  %t23 = load i32, ptr %v28, align 4
  %t24 = load ptr, ptr %v26, align 8
  %t25 = icmp eq ptr %t24, null
  br i1 %t25, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t26 = phi i32 [ 1000, %L7 ], [ 0, %L8 ]
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define dso_local i32 @"run"() {
L0:
  %v30 = alloca i32, align 4
  store i32 20, ptr %v30, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"table", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v30)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr @"table", i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %v30)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t4, %t10
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr @"table", i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load ptr, ptr @"plain", align 8
  %t17 = icmp eq ptr %t15, %t16
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t11, %t18
  %t20 = load ptr, ptr @"plain", align 8
  %t21 = load ptr, ptr @"same", align 8
  %t22 = icmp eq ptr %t20, %t21
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t19, %t23
  %t25 = call i32 @"fences"(i32 5)
  %t26 = mul nsw i32 %t25, 100000
  %t27 = add nsw i32 %t24, %t26
  %t28 = call i32 @"exchange"()
  %t29 = mul nsw i32 %t28, 1000000
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define internal i32 @"query"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

