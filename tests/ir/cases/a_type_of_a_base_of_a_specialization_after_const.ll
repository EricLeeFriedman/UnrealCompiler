target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [8 x i8], align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 %t1
  store i32 1, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v30, i64 %t4
  store i32 2, ptr %t5, align 4
  %t6 = call i32 @"?F@D@@QEAAHXZ"(ptr %v30)
  %t7 = call i32 @"?G@D@@QEAAHXZ"(ptr %v30)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?F@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v26, align 8
  %t6 = load ptr, ptr %v26, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v25, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v25, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v25, align 4
  ret i32 %t12
}

$"?F@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?G@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %v27, align 8
  %t4 = load atomic i32, ptr @"?$TSS0@?1??G@D@@QEAAHXZ@4HA" unordered, align 4
  %t5 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t4, %t6
  br i1 %t7, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??G@D@@QEAAHXZ@4HA")
  %t8 = load atomic i32, ptr @"?$TSS0@?1??G@D@@QEAAHXZ@4HA" unordered, align 4
  %t9 = icmp eq i32 %t8, -1
  br i1 %t9, label %L2, label %L3
L2:
  %v28 = getelementptr inbounds i8, ptr @"?k@?1??G@D@@QEAAHXZ@4UP@V@@B", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 7, ptr %v28, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??G@D@@QEAAHXZ@4HA")
  br label %L3
L3:
  %t10 = load ptr, ptr %v27, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr @"?k@?1??G@D@@QEAAHXZ@4UP@V@@B", align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"?G@D@@QEAAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?k@?1??G@D@@QEAAHXZ@4UP@V@@B" = comdat any

@"?k@?1??G@D@@QEAAHXZ@4UP@V@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??G@D@@QEAAHXZ@4HA" = comdat any

@"?$TSS0@?1??G@D@@QEAAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

