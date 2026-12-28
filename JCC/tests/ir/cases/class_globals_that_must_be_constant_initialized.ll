target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?squares@@3QBHB" = internal constant [4 x i32] [i32 0, i32 1, i32 4, i32 9], align 16

@"?table@@3UTable@@B" = internal constant [16 x i8] c"\00\00\00\00\01\00\00\00\04\00\00\00\09\00\00\00", align 4

@"?ci@@3UP@@A" = dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

$"?ip@@3UP@@B" = comdat any

@"?ip@@3UP@@B" = linkonce_odr dso_local constant [8 x i8] c"\05\00\00\00\06\00\00\00", comdat, align 4

@"?sc@S@@2UP@@B" = dso_local constant [8 x i8] c"\0B\00\00\00\0C\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?squares@@3QBHB", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?table@@3UTable@@B", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  %t9 = load i32, ptr @"?ci@@3UP@@A", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = getelementptr inbounds i8, ptr @"?ip@@3UP@@B", i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr @"?sp@S@@2UP@@B", align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = getelementptr inbounds i8, ptr @"?sc@S@@2UP@@B", i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr @"?si@S@@2UP@@A", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = sext i32 3 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr @"?st@S@@2UTable@@B", i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t20, %t24
  ret i32 %t25
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  %t0 = add nsw i32 9, 4
  %t1 = add nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 6
  %t3 = add nsw i32 %t2, 7
  %t4 = add nsw i32 %t3, 12
  %t5 = add nsw i32 %t4, 9
  %t6 = add nsw i32 %t5, 9
  store i32 %t6, ptr %v38, align 4
  %t7 = load i32, ptr @"?early@@3HA", align 4
  %t8 = load i32, ptr %v38, align 4
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t11 = call i32 @"?read_early@@YAHXZ"()
  %t12 = load i32, ptr %v38, align 4
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t14 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?sp@S@@2UP@@B" = comdat any

@"?sp@S@@2UP@@B" = linkonce_odr dso_local constant [8 x i8] c"\07\00\00\00\08\00\00\00", comdat, align 4

$"?si@S@@2UP@@A" = comdat any

@"?si@S@@2UP@@A" = linkonce_odr dso_local global [8 x i8] c"\09\00\00\00\0A\00\00\00", comdat, align 4

$"?st@S@@2UTable@@B" = comdat any

@"?st@S@@2UTable@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\00\00\01\00\00\00\04\00\00\00\09\00\00\00", comdat, align 4

