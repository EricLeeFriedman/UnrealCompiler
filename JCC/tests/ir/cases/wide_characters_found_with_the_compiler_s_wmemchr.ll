target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca [7 x i16], align 2
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v12, ptr align 2 @.str.0, i64 14, i1 false)
  %t0 = sext i32 6 to i64
  br label %L1
L1:
  %t1 = phi ptr [ %v12, %L0 ], [ %t3, %L3 ]
  %t2 = phi i64 [ %t0, %L0 ], [ %t4, %L3 ]
  %t5 = icmp eq i64 %t2, 0
  br i1 %t5, label %L4, label %L2
L2:
  %t6 = load i16, ptr %t1, align 2
  %t7 = icmp eq i16 %t6, 99
  br i1 %t7, label %L4, label %L3
L3:
  %t3 = getelementptr inbounds i16, ptr %t1, i64 1
  %t4 = sub i64 %t2, 1
  br label %L1
L4:
  %t8 = phi ptr [ null, %L1 ], [ %t1, %L2 ]
  store ptr %t8, ptr %v13, align 8
  %t9 = sext i32 6 to i64
  br label %L5
L5:
  %t10 = phi ptr [ %v12, %L4 ], [ %t12, %L7 ]
  %t11 = phi i64 [ %t9, %L4 ], [ %t13, %L7 ]
  %t14 = icmp eq i64 %t11, 0
  br i1 %t14, label %L8, label %L6
L6:
  %t15 = load i16, ptr %t10, align 2
  %t16 = icmp eq i16 %t15, 122
  br i1 %t16, label %L8, label %L7
L7:
  %t12 = getelementptr inbounds i16, ptr %t10, i64 1
  %t13 = sub i64 %t11, 1
  br label %L5
L8:
  %t17 = phi ptr [ null, %L5 ], [ %t10, %L6 ]
  store ptr %t17, ptr %v14, align 8
  %t18 = sext i32 0 to i64
  br label %L9
L9:
  %t19 = phi ptr [ %v12, %L8 ], [ %t21, %L11 ]
  %t20 = phi i64 [ %t18, %L8 ], [ %t22, %L11 ]
  %t23 = icmp eq i64 %t20, 0
  br i1 %t23, label %L12, label %L10
L10:
  %t24 = load i16, ptr %t19, align 2
  %t25 = icmp eq i16 %t24, 97
  br i1 %t25, label %L12, label %L11
L11:
  %t21 = getelementptr inbounds i16, ptr %t19, i64 1
  %t22 = sub i64 %t20, 1
  br label %L9
L12:
  %t26 = phi ptr [ null, %L9 ], [ %t19, %L10 ]
  store ptr %t26, ptr %v15, align 8
  %t27 = load ptr, ptr %v13, align 8
  %t28 = ptrtoint ptr %t27 to i64
  %t29 = ptrtoint ptr %v12 to i64
  %t30 = sub i64 %t28, %t29
  %t31 = sdiv exact i64 %t30, 2
  %t32 = trunc i64 %t31 to i32
  %t33 = load ptr, ptr %v14, align 8
  %t34 = icmp eq ptr %t33, null
  br i1 %t34, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t35 = phi i32 [ 10, %L13 ], [ 0, %L14 ]
  %t36 = add nsw i32 %t32, %t35
  %t37 = load ptr, ptr %v15, align 8
  %t38 = icmp eq ptr %t37, null
  br i1 %t38, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t39 = phi i32 [ 100, %L16 ], [ 0, %L17 ]
  %t40 = add nsw i32 %t36, %t39
  ret i32 %t40
}

@.str.0 = private unnamed_addr constant [7 x i16] [i16 97, i16 98, i16 99, i16 97, i16 98, i16 99, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

