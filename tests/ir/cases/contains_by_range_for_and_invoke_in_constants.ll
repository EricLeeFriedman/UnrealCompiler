target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca [20 x i8], align 4
  %v77 = alloca [20 x i8], align 4
  %v78 = alloca i8, align 1
  %v79 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 20, i1 false)
  store i32 1, ptr %v76, align 4
  %t0 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v76, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v76, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v76, i64 16
  store i32 5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 20, i1 false)
  store i32 4, ptr %v77, align 4
  %t4 = getelementptr inbounds i8, ptr %v77, i64 4
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v77, i64 8
  store i32 6, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v77, i64 12
  store i32 7, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v77, i64 16
  store i32 1, ptr %t7, align 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v78, align 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v79, align 1
  %t10 = call i32 @"??$value@$02@@YAHXZ"()
  %t11 = load i8, ptr %v78, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i8, ptr %v79, align 1
  %t16 = trunc i8 %t15 to i1
  br i1 %t16, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t17 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$value@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$value@$02@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

