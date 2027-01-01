target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@q6a7@@3UA@1@B" = internal constant [4 x i8] c".\00\00\00", align 4

@"?x@q10a4@@3UE@1@B" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"?y@q10a4@@3UE@1@B" = internal constant [4 x i8] c"\04\00\00\00", align 4

@"?all@@3QBQEBHB" = internal constant [16 x ptr] [ptr @"?k@q6a1@@3HB", ptr @"?k@q6a2@@3HB", ptr @"?k@q6a3@@3HB", ptr @"?k@q6a4@@3HB", ptr @"?k@q6a5@@3HB", ptr @"?k@q6a6@@3HB", ptr @"?k@q6a7@@3HB", ptr @"?k@q10a1@@3HB", ptr @"?k@q10a2@@3HB", ptr @"?k@q10a4@@3HB", ptr @"?k@q10a5@@3HB", ptr @"?k@q8b1@@3HB", ptr @"?k@q8b2@@3HB", ptr @"?k@q9b1@@3HB", ptr @"?k@q9b2@@3HB", ptr @"?k@q9b3@@3HB"], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v266 = alloca i32, align 4
  %v267 = alloca ptr, align 8
  store i32 0, ptr %v266, align 4
  store ptr @"?all@@3QBQEBHB", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?all@@3QBQEBHB", i64 128
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %v267, align 8
  %t6 = load i32, ptr %v266, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load ptr, ptr %v267, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = and i32 %t10, 65535
  store i32 %t11, ptr %v266, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v266, align 4
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"?f@q10a5@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v177 = alloca i8, align 1
  %v179 = alloca [16 x i8], align 8
  %v180 = alloca [24 x i8], align 8
  %v182 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v177, align 1
  %t1 = call ptr @"??0S@q10a5@@QEAA@XZ"(ptr %v179)
  call void @llvm.memset.p0.i64(ptr align 8 %v180, i8 0, i64 24, i1 false)
  store ptr @"?h@q10a5@@YAHH@Z", ptr %v180, align 8
  %t2 = getelementptr inbounds i8, ptr %v180, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  store ptr @"?h@q10a5@@YAHJ@Z", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr @"?h@q10a5@@YAHJ@Z", ptr %t3, align 8
  store ptr @"?h@q10a5@@YAHH@Z", ptr %v182, align 8
  store ptr @"?h@q10a5@@YAHJ@Z", ptr %v184, align 8
  %t4 = load ptr, ptr %v179, align 8
  %t5 = call i32 %t4(i32 1)
  %t6 = getelementptr inbounds i8, ptr %v179, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(i32 1)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr %v180, align 8
  %t12 = call i32 %t11(i32 5)
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = getelementptr inbounds i8, ptr %v180, i64 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call i32 %t19(i32 2)
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t14, %t21
  %t23 = load i8, ptr %v177, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = call ptr @"?pick@q10a5@@YAP6AHH@Z_N@Z"(i1 zeroext %t24)
  %t26 = call i32 %t25(i32 8)
  %t27 = add nsw i32 %t22, %t26
  %t28 = load ptr, ptr %v182, align 8
  %t29 = call i32 %t28(i32 0)
  %t30 = mul nsw i32 %t29, 10000
  %t31 = add nsw i32 %t27, %t30
  %t32 = load ptr, ptr %v184, align 8
  %t33 = call i32 %t32(i32 9)
  %t34 = add nsw i32 %t31, %t33
  %t35 = call ptr @"?rf@q10a5@@YAA6AHJ@ZXZ"()
  %t36 = call i32 %t35(i32 100)
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

$"?f@q10a5@@YAH_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@q10a5@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?h@q10a5@@YAHJ@Z", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"?h@q10a5@@YAHH@Z", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@q10a5@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?h@q10a5@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v154 = alloca i32, align 4
  store i32 %a0, ptr %v154, align 4
  %t0 = load i32, ptr %v154, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?h@q10a5@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@q10a5@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v156 = alloca i32, align 4
  store i32 %a0, ptr %v156, align 4
  %t0 = load i32, ptr %v156, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?h@q10a5@@YAHJ@Z" = comdat any

define linkonce_odr dso_local ptr @"?pick@q10a5@@YAP6AHH@Z_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v171 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v171, align 1
  ret ptr @"?h@q10a5@@YAHH@Z"
}

$"?pick@q10a5@@YAP6AHH@Z_N@Z" = comdat any

define linkonce_odr dso_local ptr @"?rf@q10a5@@YAA6AHJ@ZXZ"() comdat {
L0:
  ret ptr @"?h@q10a5@@YAHJ@Z"
}

$"?rf@q10a5@@YAA6AHJ@ZXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"?k@q6a1@@3HB" = internal constant [4 x i8] c"{\00\00\00", align 4

@"?k@q6a2@@3HB" = internal constant [4 x i8] c"\84\05\00\00", align 4

@"?k@q6a3@@3HB" = internal constant [4 x i8] c"\04\00\00\00", align 4

@"?k@q6a4@@3HB" = internal constant [4 x i8] c"{\00\00\00", align 4

@"?k@q6a5@@3HB" = internal constant [4 x i8] c"\7F\00\00\00", align 4

@"?k@q6a6@@3HB" = internal constant [4 x i8] c"M\00\00\00", align 4

@"?k@q6a7@@3HB" = internal constant [4 x i8] c"\FB\01\00\00", align 4

@"?k@q10a1@@3HB" = internal constant [4 x i8] c"z\00\00\00", align 4

@"?k@q10a2@@3HB" = internal constant [4 x i8] c"`0\00\00", align 4

@"?k@q10a4@@3HB" = internal constant [4 x i8] c"G\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?f@q10a5@@YAH_N@Z"(i1 zeroext true)
  store i32 %t0, ptr @"?k@q10a5@@3HB", align 4
  ret void
}

@"?k@q10a5@@3HB" = internal global [4 x i8] zeroinitializer, align 4

@"?k@q8b1@@3HB" = internal constant [4 x i8] c"\07\00\00\00", align 4

@"?k@q8b2@@3HB" = internal constant [4 x i8] c"\0A\00\00\00", align 4

@"?k@q9b1@@3HB" = internal constant [4 x i8] c"\1D\09\00\00", align 4

@"?k@q9b2@@3HB" = internal constant [4 x i8] c"\17\00\00\00", align 4

@"?k@q9b3@@3HB" = internal constant [4 x i8] c"\08\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

