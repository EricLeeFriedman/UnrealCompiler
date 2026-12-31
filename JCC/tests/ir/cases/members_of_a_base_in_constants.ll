target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?b@n2@@3UB@1@B" = internal constant [8 x i8] c"\02\00\00\00\03\00\00\00", align 4

@"?b@n3@@3UB@1@B" = internal constant [8 x i8] c"\02\00\00\00\03\00\00\00", align 4

@"?b@n4@@3UB@1@B" = internal constant [8 x i8] c"\02\00\00\00\03\00\00\00", align 4

@"?b@n6@@3UB@1@B" = internal constant [24 x i8] c"\01\00\00\00\02\00\00\00\05\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?b@n14@@3UB@1@B" = internal global [1 x i8] zeroinitializer, align 1

@"?b@n18@@3UB@1@B" = internal constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v529 = alloca i32, align 4
  %v530 = alloca i32, align 4
  %t0 = load atomic i32, ptr @"static.528.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.528.0.guard")
  %t4 = load atomic i32, ptr @"static.528.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v528 = getelementptr inbounds i8, ptr @"static.528.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v528, i8 0, i64 100, i1 false)
  store i32 2120, ptr %v528, align 4
  %t6 = getelementptr inbounds i8, ptr %v528, i64 4
  store i32 11111, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v528, i64 8
  %t8 = call i32 @"?f@n4@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v528, i64 12
  store i32 125036, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v528, i64 16
  store i32 60836, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v528, i64 20
  store i32 112, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v528, i64 24
  store i32 11, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v528, i64 28
  store i32 111, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v528, i64 32
  store i32 112, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v528, i64 36
  store i32 1112, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v528, i64 40
  store i32 572, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v528, i64 44
  store i32 110211, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %v528, i64 48
  store i32 144405, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v528, i64 52
  store i32 12111, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v528, i64 56
  store i32 312243, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %v528, i64 60
  store i32 35, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v528, i64 64
  store i32 11111111, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v528, i64 68
  store i32 111122, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v528, i64 72
  store i32 1111, ptr %t24, align 4
  %t25 = getelementptr inbounds i8, ptr %v528, i64 76
  store i32 111111, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %v528, i64 80
  store i32 111, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v528, i64 84
  store i32 1114, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v528, i64 88
  store i32 444, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %v528, i64 92
  store i32 311213, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %v528, i64 96
  store i32 1212, ptr %t30, align 4
  call void @_Init_thread_footer(ptr @"static.528.0.guard")
  br label %L3
L3:
  store i32 0, ptr %v529, align 4
  store ptr @"static.528.0", ptr %m0, align 8
  %t31 = getelementptr inbounds i8, ptr @"static.528.0", i64 100
  store ptr %t31, ptr %m1, align 8
  br label %L4
L4:
  %t32 = load ptr, ptr %m0, align 8
  %t33 = load ptr, ptr %m1, align 8
  %t34 = icmp ne ptr %t32, %t33
  br i1 %t34, label %L5, label %L7
L5:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %v530, align 4
  %t37 = load i32, ptr %v529, align 4
  %t38 = mul i32 %t37, 31
  %t39 = load i32, ptr %v530, align 4
  %t40 = add i32 %t38, %t39
  store i32 %t40, ptr %v529, align 4
  br label %L6
L6:
  %t41 = load ptr, ptr %m0, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  store ptr %t42, ptr %m0, align 8
  br label %L4
L7:
  %t43 = load i32, ptr %v529, align 4
  %t44 = urem i32 %t43, 1000003
  ret i32 %t44
}

define linkonce_odr dso_local i32 @"?f@n4@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v64, ptr align 4 @"?b@n4@@3UB@1@B", i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 @"?b@n4@@3UB@1@B", i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v66, ptr align 4 @"?b@n4@@3UB@1@B", i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v66, ptr align 4 @"?b@n4@@3UB@1@B", i64 4, i1 false)
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr %v65, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v66, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?b@n4@@3UB@1@B", i64 4, i1 false)
  %t8 = load i32, ptr %m0, align 4
  %t9 = call i32 @"?g@n4@@YAHUA@1@@Z"(i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?f@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n4@@YAHUA@1@@Z"(i32 %a0) comdat {
L0:
  %v60 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  ret i32 %t0
}

$"?g@n4@@YAHUA@1@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.528.0" = internal global [100 x i8] zeroinitializer, align 16

@"static.528.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

