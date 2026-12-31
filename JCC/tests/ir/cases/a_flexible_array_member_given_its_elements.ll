target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?g@@3UA@@A", i8 0, i64 4, i1 false)
  store i32 2, ptr @"?g@@3UA@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?g@@3UA@@A", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 10, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 20, ptr %t1, align 4
  ret void
}

@"?g@@3UA@@A" = dso_local global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?pick@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load atomic i32, ptr @"static.18.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.18.0.guard")
  %t4 = load atomic i32, ptr @"static.18.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v18 = getelementptr inbounds i8, ptr @"static.18.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 4, i1 false)
  store i32 3, ptr %v18, align 4
  %t6 = getelementptr inbounds i8, ptr %v18, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 12, i1 false)
  store i32 4, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 6, ptr %t8, align 4
  call void @_Init_thread_footer(ptr @"static.18.0.guard")
  br label %L3
L3:
  %t9 = load atomic i32, ptr @"static.19.1.guard" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.19.1.guard")
  %t13 = load atomic i32, ptr @"static.19.1.guard" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L5, label %L6
L5:
  %v19 = getelementptr inbounds i8, ptr @"static.19.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  store i32 1, ptr %v19, align 4
  %t15 = getelementptr inbounds i8, ptr %v19, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 4, i1 false)
  store i32 7, ptr %t15, align 4
  call void @_Init_thread_footer(ptr @"static.19.1.guard")
  br label %L6
L6:
  %t16 = getelementptr inbounds i8, ptr @"static.18.0", i64 4
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr @"static.19.1", i64 4
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t20, %t25
  %t27 = getelementptr inbounds i8, ptr @"static.18.0", i64 4
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t26, %t31
  ret i32 %t32
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g@@3UA@@A", i64 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr @"?g@@3UA@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?pick@@YAHH@Z"(i32 4)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.18.0" = internal global [16 x i8] zeroinitializer, align 4

@"static.18.0.guard" = internal global i32 0, align 4

@"static.19.1" = internal global [8 x i8] zeroinitializer, align 4

@"static.19.1.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

