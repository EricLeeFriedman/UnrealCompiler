target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?Gutter@T@@SAAEAUN@@XZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"?Label@T@@SAAEAUN@@XZ"()
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"?Gutter@T@@SAAEAUN@@XZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr @"?made@@3HA", align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"?Gutter@T@@SAAEAUN@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??Gutter@T@@SAAEAUN@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??Gutter@T@@SAAEAUN@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??Gutter@T@@SAAEAUN@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"?Gutter@?1??0T@@SAAEAUN@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0N@@QEAA@H@Z"(ptr %v21, i32 1)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??Gutter@T@@SAAEAUN@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?Gutter@?1??0T@@SAAEAUN@@XZ@4U2@A"
}

$"?Gutter@T@@SAAEAUN@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Label@T@@SAAEAUN@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??Label@T@@SAAEAUN@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??Label@T@@SAAEAUN@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??Label@T@@SAAEAUN@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v22 = getelementptr inbounds i8, ptr @"?Label@?1??0T@@SAAEAUN@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0N@@QEAA@H@Z"(ptr %v22, i32 2)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??Label@T@@SAAEAUN@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?Label@?1??0T@@SAAEAUN@@XZ@4U2@A"
}

$"?Label@T@@SAAEAUN@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@H@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?Gutter@?1??0T@@SAAEAUN@@XZ@4U2@A" = comdat any

@"?Gutter@?1??0T@@SAAEAUN@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??Gutter@T@@SAAEAUN@@XZ@4HA" = comdat any

@"?$TSS0@?1??Gutter@T@@SAAEAUN@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?Label@?1??0T@@SAAEAUN@@XZ@4U2@A" = comdat any

@"?Label@?1??0T@@SAAEAUN@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??Label@T@@SAAEAUN@@XZ@4HA" = comdat any

@"?$TSS0@?1??Label@T@@SAAEAUN@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

