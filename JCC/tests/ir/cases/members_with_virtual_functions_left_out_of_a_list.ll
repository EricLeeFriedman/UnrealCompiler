target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?z@@3UZ@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?zb@@3UZ@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?zc@@3UZ@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?z1@@3UZ1@@B" = internal constant <{ ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?z2@@3UZ1@@B" = internal constant <{ ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?zd@@3UZ@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?ze@@3UZ@@A" = dso_local global <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?zf@@3UZ@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00" }>, align 8

@"?gg1@@3UG@@A" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

@"?gg2@@3UG@@B" = internal constant <{ [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

@"?b1@@3UB1@@A" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?b2@@3UB1@@B" = internal constant <{ [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7T@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00" }>, align 8

@"?vc@@3UVc@@A" = dso_local global <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7Vb@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7Vb@@6B@", [16 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

define dso_local i32 @"?u0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d_@$2UZ1@@2UT@@F0A@@H02@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d_@$2UZ1@@2UT@@F0A@@H0A@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u5@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?z@@3UZ@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i16, ptr %t3, align 2
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr @"?zb@@3UZ@@B", i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i16, ptr %t8, align 2
  %t10 = sext i16 %t4 to i32
  %t11 = sext i16 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?zd@@3UZ@@B", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 16
  %t9 = getelementptr inbounds i8, ptr @"?ze@@3UZ@@A", i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %t9)
  %t14 = mul nsw i32 %t13, 2
  %t15 = add nsw i32 %t6, %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 16
  %t18 = getelementptr inbounds i8, ptr @"?zf@@3UZ@@B", i64 %t17
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds ptr, ptr %t19, i64 0
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call i32 %t21(ptr %t18)
  %t23 = add nsw i32 %t15, %t22
  %t24 = getelementptr inbounds i8, ptr @"?gg1@@3UG@@A", i64 24
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 16
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load ptr, ptr %t27, align 8
  %t29 = getelementptr inbounds ptr, ptr %t28, i64 0
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call i32 %t30(ptr %t27)
  %t32 = add nsw i32 %t23, %t31
  %t33 = getelementptr inbounds i8, ptr @"?gg2@@3UG@@B", i64 8
  %t34 = load ptr, ptr %t33, align 8
  %t35 = getelementptr inbounds ptr, ptr %t34, i64 0
  %t36 = load ptr, ptr %t35, align 8
  %t37 = call i32 %t36(ptr %t33)
  %t38 = add nsw i32 %t32, %t37
  %t39 = getelementptr inbounds i8, ptr @"?b1@@3UB1@@A", i64 24
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 16
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load ptr, ptr %t42, align 8
  %t44 = getelementptr inbounds ptr, ptr %t43, i64 0
  %t45 = load ptr, ptr %t44, align 8
  %t46 = call i32 %t45(ptr %t42)
  %t47 = add nsw i32 %t38, %t46
  %t48 = getelementptr inbounds i8, ptr @"?b2@@3UB1@@B", i64 8
  %t49 = load ptr, ptr %t48, align 8
  %t50 = getelementptr inbounds ptr, ptr %t49, i64 0
  %t51 = load ptr, ptr %t50, align 8
  %t52 = call i32 %t51(ptr %t48)
  %t53 = add nsw i32 %t47, %t52
  %t54 = getelementptr inbounds i8, ptr @"?b2@@3UB1@@B", i64 56
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t53, %t55
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 16
  %t59 = getelementptr inbounds i8, ptr @"?vc@@3UVc@@A", i64 %t58
  %t60 = getelementptr inbounds i8, ptr %t59, i64 8
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t56, %t61
  %t63 = call i32 @"?u0@@YAHXZ"()
  %t64 = add nsw i32 %t62, %t63
  %t65 = call i32 @"?u5@@YAHXZ"()
  %t66 = add nsw i32 %t64, %t65
  ret i32 %t66
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?vc@@3UVc@@A", i64 16
  call void @"??1Vb@@UEAA@XZ"(ptr %t0)
  call void @"??1Vb@@UEAA@XZ"(ptr @"?vc@@3UVc@@A")
  ret void
}

define linkonce_odr dso_local i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UZ1@@2UT@@F0A@@H02@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$d_@$2UZ1@@2UT@@F0A@@H02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UZ1@@2UT@@F0A@@H0A@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$d_@$2UZ1@@2UT@@F0A@@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Vb@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Vb@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Vb@@UEAA@XZ" = comdat any

@"??_7T@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vf@T@@UEBAHXZ"], comdat, align 8

$"??_7T@@6B@" = comdat any

@"??_7Vb@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GVb@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Vb@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GVb@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Vb@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVb@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?vf@T@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?vf@T@@UEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

