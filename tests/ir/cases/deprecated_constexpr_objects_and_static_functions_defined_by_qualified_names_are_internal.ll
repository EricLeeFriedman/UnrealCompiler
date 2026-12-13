target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@Tabs@@3UFLazyName@@B" = internal constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?B@Tabs@@3UFLazyName@@B" = internal constant <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?C@Tabs@@3UFLazyName@@B" = internal constant <{ ptr }> <{ ptr @.str.2 }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 1, ptr %v29, align 4
  %t0 = load ptr, ptr @"?A@Tabs@@3UFLazyName@@B", align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = zext i16 65 to i32
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr @"?B@Tabs@@3UFLazyName@@B", align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 2
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i16, ptr %t11, align 2
  %t13 = zext i16 %t12 to i32
  %t14 = zext i16 66 to i32
  %t15 = icmp eq i32 %t13, %t14
  br label %L2
L2:
  %t16 = phi i1 [ false, %L0 ], [ %t15, %L1 ]
  br i1 %t16, label %L3, label %L4
L3:
  %t17 = load ptr, ptr @"?C@Tabs@@3UFLazyName@@B", align 8
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 2
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i16, ptr %t20, align 2
  %t22 = zext i16 %t21 to i32
  %t23 = zext i16 67 to i32
  %t24 = icmp eq i32 %t22, %t23
  br label %L4
L4:
  %t25 = phi i1 [ false, %L2 ], [ %t24, %L3 ]
  br i1 %t25, label %L5, label %L6
L5:
  %t26 = call zeroext i1 @"?IsT@Utils@@YA_NAEBUR@1@@Z"(ptr %v29)
  br label %L6
L6:
  %t27 = phi i1 [ false, %L4 ], [ %t26, %L5 ]
  br i1 %t27, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t28 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t28
}

define internal zeroext i1 @"?IsT@Utils@@YA_NAEBUR@1@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

@.str.0 = private unnamed_addr constant [2 x i16] [i16 65, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 66, i16 0], align 2

@.str.2 = private unnamed_addr constant [2 x i16] [i16 67, i16 0], align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

