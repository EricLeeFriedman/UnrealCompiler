target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?apply@@YAHP6AHHH@ZHH@Z"(ptr @"?add@@YAHHH@Z", i32 2, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?apply2@@YAHP6AHHH@ZH@Z"(ptr @"?mul@@YAHHH@Z", i32 4)
  ret i32 %t0
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  %v41 = alloca ptr, align 8
  store ptr @"?add@@YAHHH@Z", ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 %t0(i32 1, i32 2)
  ret i32 %t1
}

define dso_local i32 @"?r4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?apply3@@YAHP6AHHH@ZHH@Z"(ptr @"?sub@@YAHHH@Z", i32 9, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?r5@@YAHXZ"() {
L0:
  %v44 = alloca i32, align 4
  store i32 5, ptr %v44, align 4
  call void @"?reset@@YAXPEAH@Z"(ptr %v44)
  %t0 = load i32, ptr %v44, align 4
  ret i32 %t0
}

define dso_local i32 @"?r6@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca [24 x i8], align 8
  %v66 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 16, i1 false)
  store ptr @"?make@@YA?AUBig@@HAEBU1@@Z", ptr %v64, align 8
  %t0 = getelementptr inbounds i8, ptr %v64, i64 8
  store ptr @"?odd@@YA_NH@Z", ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 24, i1 false)
  %t1 = sext i32 10 to i64
  store i64 %t1, ptr %v65, align 8
  %t2 = getelementptr inbounds i8, ptr %v65, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %v65, i64 16
  %t5 = sext i32 0 to i64
  store i64 %t5, ptr %t4, align 8
  %t6 = load ptr, ptr %v64, align 8
  call void %t6(ptr sret([24 x i8]) align 8 %m0, i32 5, ptr %v65)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %m0, i64 24, i1 false)
  %t7 = load i64, ptr %v66, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = getelementptr inbounds i8, ptr %v64, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call zeroext i1 %t10(i32 3)
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t13 = add nsw i32 %t8, %t12
  %t14 = getelementptr inbounds i8, ptr %v64, i64 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call zeroext i1 %t15(i32 4)
  br i1 %t16, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t17 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r6@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?r1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?r2@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?r3@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?r4@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?r5@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal i32 @"?add@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?apply@@YAHP6AHHH@ZHH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  store i32 %a2, ptr %v22, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = call i32 %t0(i32 %t1, i32 %t2)
  ret i32 %t3
}

define internal i32 @"?mul@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?apply2@@YAHP6AHHH@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = call i32 %t0(i32 %t1, i32 %t2)
  ret i32 %t3
}

define internal i32 @"?sub@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?apply3@@YAHP6AHHH@ZHH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  store i32 %a2, ptr %v34, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = call i32 %t0(i32 %t1, i32 %t2)
  ret i32 %t3
}

define internal void @"?reset@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  store i32 0, ptr %t0, align 4
  ret void
}

define internal void @"?make@@YA?AUBig@@HAEBU1@@Z"(ptr sret([24 x i8]) align 8 %ret, i32 %a0, ptr %a1) {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v53 = alloca [24 x i8], align 8
  store i32 %a0, ptr %v50, align 4
  store ptr %a1, ptr %v51, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = sext i32 %t0 to i64
  %t4 = add nsw i64 %t3, %t2
  store i64 %t4, ptr %v53, align 8
  %t5 = getelementptr inbounds i8, ptr %v53, i64 8
  %t6 = sext i32 2 to i64
  store i64 %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %v53, i64 16
  %t8 = sext i32 3 to i64
  store i64 %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v53, i64 24, i1 false)
  ret void
}

define internal zeroext i1 @"?odd@@YA_NH@Z"(i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = and i32 %t0, 1
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

