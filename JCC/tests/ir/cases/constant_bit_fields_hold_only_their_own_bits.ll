target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

@"?g0@@3US0@@A" = internal global [8 x i8] c"\0E\00\00\00\00\00\00\00", align 4

@"?g1@@3US1@@B" = internal constant [8 x i8] c"\05\85\01\00\01\00\00\00", align 4

@"?g2@@3US1@@B" = internal constant [8 x i8] c"\05\85\01\00\01\00\00\00", align 4

@"?g3@@3US2@@B" = internal constant [4 x i8] c"\DD\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = trunc i64 8 to i32
  call void @"?bytes@@YAXPEBXH@Z"(ptr @"?g0@@3US0@@A", i32 %t0)
  %t1 = trunc i64 8 to i32
  call void @"?bytes@@YAXPEBXH@Z"(ptr @"?g1@@3US1@@B", i32 %t1)
  %t2 = trunc i64 8 to i32
  call void @"?bytes@@YAXPEBXH@Z"(ptr @"?g2@@3US1@@B", i32 %t2)
  %t3 = trunc i64 4 to i32
  call void @"?bytes@@YAXPEBXH@Z"(ptr @"?g3@@3US2@@B", i32 %t3)
  call void @"?put@@YAXH@Z"(i32 5)
  call void @"?put@@YAXH@Z"(i32 24)
  call void @"?put@@YAXH@Z"(i32 4294967293)
  call void @"?put@@YAXH@Z"(i32 6)
  %t4 = getelementptr inbounds i8, ptr @"?g1@@3US1@@B", i64 1
  %t5 = load i8, ptr %t4, align 1
  %t6 = trunc i8 %t5 to i4
  %t7 = zext i4 %t6 to i32
  call void @"?put@@YAXH@Z"(i32 %t7)
  %t8 = getelementptr inbounds i8, ptr @"?g2@@3US1@@B", i64 1
  %t9 = load i16, ptr %t8, align 1
  %t10 = lshr i16 %t9, 4
  %t11 = trunc i16 %t10 to i6
  %t12 = sext i6 %t11 to i32
  call void @"?put@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr @"?g3@@3US2@@B", align 1
  %t14 = trunc i8 %t13 to i5
  %t15 = sext i5 %t14 to i32
  call void @"?put@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t16
}

define internal void @"?bytes@@YAXPEBXH@Z"(ptr %a0, i32 %a1) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store ptr %a0, ptr %v47, align 8
  store i32 %a1, ptr %v48, align 4
  store i32 0, ptr %v50, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v50, align 4
  %t1 = load i32, ptr %v48, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v47, align 8
  %t4 = load i32, ptr %v50, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t7 to i32
  call void @"?put@@YAXH@Z"(i32 %t8)
  br label %L3
L3:
  %t9 = load i32, ptr %v50, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v50, align 4
  br label %L1
L4:
  ret void
}

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

