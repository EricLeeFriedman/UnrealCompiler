target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Singletons@@3QBQ6APEAUObj@@H@ZB" = dso_local constant [2 x ptr] [ptr @"?MakeA@@YAPEAUObj@@H@Z", ptr @"?MakeB@@YAPEAUObj@@H@Z"], align 8

define dso_local ptr @"?MakeB@@YAPEAUObj@@H@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load atomic i32, ptr @"static.18.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.18.0.guard")
  %t4 = load atomic i32, ptr @"static.18.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v18 = getelementptr inbounds i8, ptr @"static.18.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 4, i1 false)
  store i32 2, ptr %v18, align 4
  call void @_Init_thread_footer(ptr @"static.18.0.guard")
  br label %L3
L3:
  %t6 = load i32, ptr %v16, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi ptr [ @"static.18.0", %L4 ], [ null, %L5 ]
  ret ptr %t8
}

define dso_local ptr @"?MakeA@@YAPEAUObj@@H@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.21.0.guard")
  %t4 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"static.21.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 1, ptr %v21, align 4
  call void @_Init_thread_footer(ptr @"static.21.0.guard")
  br label %L3
L3:
  %t6 = load i32, ptr %v19, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi ptr [ @"static.21.0", %L4 ], [ null, %L5 ]
  ret ptr %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?Singletons@@3QBQ6APEAUObj@@H@ZB", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call ptr %t3(i32 1)
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr @"?Singletons@@3QBQ6APEAUObj@@H@ZB", i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call ptr %t9(i32 1)
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t5, %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr @"?Singletons@@3QBQ6APEAUObj@@H@ZB", i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call ptr %t17(i32 0)
  %t19 = icmp eq ptr %t18, null
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t13, %t21
  ret i32 %t22
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.18.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.18.0.guard" = internal global i32 0, align 4

@"static.21.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.21.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

