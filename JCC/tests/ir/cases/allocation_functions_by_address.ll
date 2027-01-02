target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?storage@@YAAEAUSt@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.23.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.23.0.guard")
  %t4 = load atomic i32, ptr @"static.23.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v23 = getelementptr inbounds i8, ptr @"static.23.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 32, i1 false)
  store ptr @"??2@YAPEAX_K@Z", ptr %v23, align 8
  %t6 = getelementptr inbounds i8, ptr %v23, i64 8
  store ptr @"??3@YAXPEAX@Z", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v23, i64 16
  store ptr @"??_U@YAPEAX_K@Z", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %v23, i64 24
  store ptr @"??_V@YAXPEAX@Z", ptr %t8, align 8
  call void @_Init_thread_footer(ptr @"static.23.0.guard")
  br label %L3
L3:
  ret ptr @"static.23.0"
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %t0 = call ptr @"?storage@@YAAEAUSt@@XZ"()
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 4 to i64
  %t3 = call ptr %t1(i64 %t2)
  store ptr %t3, ptr %v25, align 8
  %t4 = load ptr, ptr %v25, align 8
  store i32 4, ptr %t4, align 4
  %t5 = load ptr, ptr %v25, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v26, align 4
  %t7 = call ptr @"?storage@@YAAEAUSt@@XZ"()
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load ptr, ptr %v25, align 8
  call void %t9(ptr %t10)
  %t11 = load i32, ptr %v26, align 4
  ret i32 %t11
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %t0 = call ptr @"?storage@@YAAEAUSt@@XZ"()
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = sext i32 4 to i64
  %t4 = call ptr %t2(i64 %t3)
  store ptr %t4, ptr %v28, align 8
  %t5 = load ptr, ptr %v28, align 8
  store i32 4, ptr %t5, align 4
  %t6 = load ptr, ptr %v28, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v29, align 4
  %t8 = call ptr @"?storage@@YAAEAUSt@@XZ"()
  %t9 = getelementptr inbounds i8, ptr %t8, i64 24
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %v28, align 8
  call void %t10(ptr %t11)
  %t12 = load i32, ptr %v29, align 4
  ret i32 %t12
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v32 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr @"??2@YAPEAX_K@Z", ptr %v32, align 8
  store ptr @"??3@YAXPEAX@Z", ptr %v35, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = sext i32 4 to i64
  %t2 = call ptr %t0(i64 %t1)
  store ptr %t2, ptr %v36, align 8
  %t3 = load ptr, ptr %v36, align 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %v36, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v37, align 4
  %t6 = load ptr, ptr %v35, align 8
  %t7 = sext i32 4 to i64
  %t8 = load ptr, ptr %v36, align 8
  call void %t6(ptr %t8, i64 %t7)
  %t9 = load i32, ptr %v37, align 4
  ret i32 %t9
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$use@P6APEAX_K@ZP6AXPEAX@Z@@YAHP6APEAX_K@ZP6AXPEAX@Z@Z"(ptr @"??2@YAPEAX_K@Z", ptr @"??3@YAXPEAX@Z")
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v50 = alloca ptr, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi ptr [ null, %L1 ], [ @"??3@YAXPEAX@Z", %L2 ]
  store ptr %t0, ptr %v50, align 8
  %t1 = load ptr, ptr %v50, align 8
  %t2 = icmp eq ptr %t1, @"??3@YAXPEAX@Z"
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?take@@YAHP6AXPEAX_K@Z@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 1
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"?take@@YAHP6AXPEAX_K@Z@Z"(ptr @"??3@YAXPEAX@Z")
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"?take@@YAHP6AXPEAX_K@Z@Z"(ptr @"??_V@YAXPEAX@Z")
  ret i32 %t0
}

define dso_local ptr @"??2Own@@SAPEAX_K@Z"(i64 %a0) {
L0:
  %v67 = alloca i64, align 8
  store i64 %a0, ptr %v67, align 8
  %t0 = load i64, ptr %v67, align 8
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t0)
  ret ptr %t1
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call ptr @"?p@Own@@SAP6APEAX_K@ZXZ"()
  %t1 = call ptr @"?q@Own@@SAP6APEAX_K@ZXZ"()
  %t2 = icmp ne ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca i32, align 4
  store i32 0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v71, align 4
  %t4 = load i32, ptr %v71, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v71, align 4
  %t8 = load i32, ptr %v71, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v71, align 4
  %t12 = load i32, ptr %v71, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v71, align 4
  %t16 = load i32, ptr %v71, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v71, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_7@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  %t24 = load i32, ptr %v71, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_8@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v71, align 4
  %t28 = load i32, ptr %v71, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_9@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v71, align 4
  %t32 = load i32, ptr %v71, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$use@P6APEAX_K@ZP6AXPEAX@Z@@YAHP6APEAX_K@ZP6AXPEAX@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = sext i32 8 to i64
  %t2 = call ptr %t0(i64 %t1)
  store ptr %t2, ptr %v44, align 8
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load ptr, ptr %v44, align 8
  call void %t3(ptr %t4)
  ret i32 2
}

$"??$use@P6APEAX_K@ZP6AXPEAX@Z@@YAHP6APEAX_K@ZP6AXPEAX@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"?p@Own@@SAP6APEAX_K@ZXZ"() comdat {
L0:
  ret ptr @"??2Own@@SAPEAX_K@Z"
}

$"?p@Own@@SAP6APEAX_K@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"?q@Own@@SAP6APEAX_K@ZXZ"() comdat {
L0:
  ret ptr @"??2@YAPEAX_K@Z"
}

$"?q@Own@@SAP6APEAX_K@ZXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@"static.23.0" = internal global [32 x i8] zeroinitializer, align 8

@"static.23.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

