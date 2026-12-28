target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?peek@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?S@@3QBDB" = internal constant [3 x i8] c"ab\00", align 1

@"?u@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?u2@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?u3@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?u4@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?u5@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?arr@@3QBUU@@B" = internal constant <{ ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?S@@3QBDB", i64 1), [24 x i8] c"\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", ptr @.str.1, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 16

@"?v@@3UV@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?peek@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?u@@3UU@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?v@@3UV@@B", i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr @"?u2@@3UU@@B", i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr @"?u3@@3UU@@B", i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr @"?u4@@3UU@@B", i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr @"?u5@@3UU@@B", i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = sext i32 3 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr @"?arr@@3QBUU@@B", i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t16, %t21
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr @"?arr@@3QBUU@@B", i64 %t24
  %t26 = load ptr, ptr %t25, align 8
  %t27 = sext i32 0 to i64
  %t28 = getelementptr inbounds i8, ptr %t26, i64 %t27
  %t29 = load i8, ptr %t28, align 1
  %t30 = sext i8 %t29 to i32
  %t31 = add nsw i32 %t22, %t30
  ret i32 %t31
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr @"??$get@H@@YAPEBUVT@@XZ"()
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"??$get@H@@YAPEBUVT@@XZ"()
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp eq ptr %t8, null
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t5, %t10
  %t12 = load ptr, ptr @"?u@@3UU@@B", align 8
  %t13 = icmp eq ptr %t12, @"?S@@3QBDB"
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr @"?u2@@3UU@@B", align 8
  %t17 = icmp eq ptr %t16, @"?S@@3QBDB"
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$get@H@@YAPEBUVT@@XZ"() comdat {
L0:
  ret ptr @"?v@?1???$get@H@@YAPEBUVT@@XZ@4U1@B"
}

$"??$get@H@@YAPEBUVT@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$fn@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$fn@H@@YAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"lit\00", align 1

$"?v@?1???$get@H@@YAPEBUVT@@XZ@4U1@B" = comdat any

@"?v@?1???$get@H@@YAPEBUVT@@XZ@4U1@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"??$fn@H@@YAHH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 8

