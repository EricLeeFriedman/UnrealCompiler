target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  ret i1 true
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 @"?Plain@@3QBQ6A_NAEBN0@ZB", i8 0, i64 24, i1 false)
  store ptr @"lambda.0.invoke", ptr @"?Plain@@3QBQ6A_NAEBN0@ZB", align 8
  %t0 = getelementptr inbounds i8, ptr @"?Plain@@3QBQ6A_NAEBN0@ZB", i64 8
  store ptr @"?Less@?$Traits@N@@SA_NAEBN0@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?Plain@@3QBQ6A_NAEBN0@ZB", i64 16
  store ptr @"?Greater@?$Traits@N@@SA_NAEBN0@Z", ptr %t1, align 8
  ret void
}

@"?Plain@@3QBQ6A_NAEBN0@ZB" = internal global [24 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca double, align 8
  %v41 = alloca double, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v40, align 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %v41, align 8
  store i32 0, ptr %v42, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v43, align 4
  %t3 = icmp slt i32 %t2, 4
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v42, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load i32, ptr %v43, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr @"??$Compare@N@@3QBQ6A_NAEBN0@ZB", i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call zeroext i1 %t10(ptr %v40, ptr %v41)
  br i1 %t11, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t12 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t13 = add nsw i32 %t5, %t12
  store i32 %t13, ptr %v42, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v43, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v43, align 4
  br label %L1
L4:
  store i32 0, ptr %v44, align 4
  br label %L8
L8:
  %t16 = load i32, ptr %v44, align 4
  %t17 = icmp slt i32 %t16, 3
  br i1 %t17, label %L9, label %L11
L9:
  %t18 = load i32, ptr %v42, align 4
  %t19 = mul nsw i32 %t18, 2
  %t20 = load i32, ptr %v44, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"?Plain@@3QBQ6A_NAEBN0@ZB", i64 %t22
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call zeroext i1 %t24(ptr %v40, ptr %v41)
  br i1 %t25, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t26 = phi i32 [ 1, %L12 ], [ 0, %L13 ]
  %t27 = add nsw i32 %t19, %t26
  store i32 %t27, ptr %v42, align 4
  br label %L10
L10:
  %t28 = load i32, ptr %v44, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v44, align 4
  br label %L8
L11:
  %t30 = load i32, ptr %v42, align 4
  ret i32 %t30
}

define linkonce_odr dso_local zeroext i1 @"?Less@?$Traits@N@@SA_NAEBN0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fcmp olt double %t1, %t3
  ret i1 %t4
}

$"?Less@?$Traits@N@@SA_NAEBN0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Greater@?$Traits@N@@SA_NAEBN0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fcmp ogt double %t1, %t3
  ret i1 %t4
}

$"?Greater@?$Traits@N@@SA_NAEBN0@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"??__E?$Compare@N@@3QBQ6A_NAEBN0@ZB@@YAXXZ"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define internal zeroext i1 @"lambda.0.invoke"(ptr %a0, ptr %a1) {
L0:
  %r = call zeroext i1 @"lambda.0"(ptr null, ptr %a0, ptr %a1)
  ret i1 %r
}

define internal zeroext i1 @"lambda.1.invoke"(ptr %a0, ptr %a1) {
L0:
  %r = call zeroext i1 @"lambda.1"(ptr null, ptr %a0, ptr %a1)
  ret i1 %r
}

define internal zeroext i1 @"lambda.2.invoke"(ptr %a0, ptr %a1) {
L0:
  %r = call zeroext i1 @"lambda.2"(ptr null, ptr %a0, ptr %a1)
  ret i1 %r
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  ret i1 true
}

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fcmp oeq double %t1, %t3
  ret i1 %t4
}

define internal void @"??__E?$Compare@N@@3QBQ6A_NAEBN0@ZB@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 @"??$Compare@N@@3QBQ6A_NAEBN0@ZB", i8 0, i64 32, i1 false)
  store ptr @"lambda.1.invoke", ptr @"??$Compare@N@@3QBQ6A_NAEBN0@ZB", align 8
  %t0 = getelementptr inbounds i8, ptr @"??$Compare@N@@3QBQ6A_NAEBN0@ZB", i64 8
  store ptr @"?Less@?$Traits@N@@SA_NAEBN0@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"??$Compare@N@@3QBQ6A_NAEBN0@ZB", i64 16
  store ptr @"lambda.2.invoke", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"??$Compare@N@@3QBQ6A_NAEBN0@ZB", i64 24
  store ptr @"?Greater@?$Traits@N@@SA_NAEBN0@Z", ptr %t2, align 8
  ret void
}

@"??$Compare@N@@3QBQ6A_NAEBN0@ZB" = internal global [32 x i8] zeroinitializer, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

