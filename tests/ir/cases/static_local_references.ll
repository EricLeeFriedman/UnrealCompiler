target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  %v23 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.22.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.22.0.guard")
  %t4 = load atomic i32, ptr @"static.22.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v22 = getelementptr inbounds i8, ptr @"static.22.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 1 %v22, i8 0, i64 8, i1 false)
  %t6 = trunc i32 0 to i8
  store i8 %t6, ptr %v22, align 1
  call void @_Init_thread_footer(ptr @"static.22.0.guard")
  br label %L3
L3:
  store ptr @"static.22.0", ptr %v23, align 8
  %t7 = load ptr, ptr %v23, align 8
  store i32 12, ptr %t7, align 4
  %t8 = call ptr @"?count@@YAAEAHXZ"()
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  %t11 = load i32, ptr %t8, align 4
  %t12 = load ptr, ptr %v23, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store i32 %t11, ptr %t13, align 4
  %t14 = load ptr, ptr %v23, align 8
  ret ptr %t14
}

define dso_local ptr @"?layout@A@@SAAEAUDesc@@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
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
  %t6 = call ptr @"lambda.0"(ptr %m0)
  store ptr %t6, ptr %v21, align 8
  call void @_Init_thread_footer(ptr @"static.21.0.guard")
  br label %L3
L3:
  %t7 = load ptr, ptr @"static.21.0", align 8
  ret ptr %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 5, ptr %v28, align 4
  store i32 9, ptr %v29, align 4
  %t0 = call ptr @"?pick@@YAAEAHAEAH@Z"(ptr %v28)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"?pick@@YAAEAHAEAH@Z"(ptr %v29)
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 10
  store i32 %t5, ptr %t3, align 4
  %t6 = call ptr @"?layout@A@@SAAEAUDesc@@XZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 3
  store i32 %t8, ptr %t6, align 4
  %t9 = call ptr @"?layout@A@@SAAEAUDesc@@XZ"()
  %t10 = load i32, ptr %t9, align 4
  %t11 = call ptr @"?layout@A@@SAAEAUDesc@@XZ"()
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  %t16 = call ptr @"?count@@YAAEAHXZ"()
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i32, ptr %v28, align 4
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v29, align 4
  %t24 = mul nsw i32 %t23, 100000
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"?count@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??count@@YAAEAHXZ@4HA"
}

$"?count@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?pick@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1??pick@@YAAEAHAEAH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??pick@@YAAEAHAEAH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??pick@@YAAEAHAEAH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v26 = getelementptr inbounds i8, ptr @"?first@?1??pick@@YAAEAHAEAH@Z@4AEAHEA", i64 0
  %t6 = load ptr, ptr %v24, align 8
  store ptr %t6, ptr %v26, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??pick@@YAAEAHAEAH@Z@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr @"?first@?1??pick@@YAAEAHAEAH@Z@4AEAHEA", align 8
  ret ptr %t7
}

$"?pick@@YAAEAHAEAH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.21.0" = internal global ptr null, align 8

@"static.21.0.guard" = internal global i32 0, align 4

@"static.22.0" = internal global [8 x i8] zeroinitializer, align 1

@"static.22.0.guard" = internal global i32 0, align 4

$"?n@?1??count@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??count@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?first@?1??pick@@YAAEAHAEAH@Z@4AEAHEA" = comdat any

@"?first@?1??pick@@YAAEAHAEAH@Z@4AEAHEA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS0@?1??pick@@YAAEAHAEAH@Z@4HA" = comdat any

@"?$TSS0@?1??pick@@YAAEAHAEAH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

