target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?size_a@@3HA" = dso_local global i32 12, align 4

@"?c@@3PAHA" = dso_local global [5 x i32] zeroinitializer, align 16

@"?size_c@@3HA" = dso_local global i32 20, align 4

@"?size_d@@3HA" = dso_local global i32 24, align 4

@"?g@@3PAHA" = dso_local global [2 x i32] [i32 1, i32 2], align 4

@"?size_g@@3HA" = dso_local global i32 8, align 4

@"?q@@3PANA" = dso_local global [24 x i8] zeroinitializer, align 16

@"?a@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

@"?d@n@@3PAHA" = dso_local global [6 x i32] zeroinitializer, align 16

define dso_local i32 @"?each@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 0, ptr %v34, align 4
  store ptr @"?q@@3PANA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?q@@3PANA", i64 24
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  store ptr %t4, ptr %v35, align 8
  %t5 = load i32, ptr %v34, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t6, 8
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v34, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store ptr %t10, ptr %m0, align 8
  br label %L1
L4:
  %t11 = load i32, ptr %v34, align 4
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?size_a@@3HA", align 4
  %t1 = icmp eq i32 %t0, 12
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?size_c@@3HA", align 4
  %t3 = icmp eq i32 %t2, 20
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load i32, ptr @"?size_d@@3HA", align 4
  %t6 = icmp eq i32 %t5, 24
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = load i32, ptr @"?size_g@@3HA", align 4
  %t9 = icmp eq i32 %t8, 8
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  %t11 = call i32 @"??$in_template@$$BY02N@@YAHXZ"()
  %t12 = icmp eq i32 %t11, 24
  br label %L8
L8:
  %t13 = phi i1 [ false, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L9, label %L10
L9:
  %t14 = call i32 @"?each@@YAHXZ"()
  %t15 = icmp eq i32 %t14, 24
  br label %L10
L10:
  %t16 = phi i1 [ false, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t17 = phi i32 [ 0, %L11 ], [ 1, %L12 ]
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$in_template@$$BY02N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 24 to i32
  ret i32 %t0
}

$"??$in_template@$$BY02N@@YAHXZ" = comdat any

