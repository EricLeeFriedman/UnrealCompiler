target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"hInst" = dso_local dllexport global ptr null, align 8

@"defined_in_block" = dso_local global i32 4, align 4

@"also" = dso_local global i32 5, align 4

define dso_local i32 @"?later_value@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %t0 = call i32 @"?later@R@@QEBAHH@Z"(ptr %v26, i32 3)
  %t1 = call i32 @"?later@R@@QEBAHXZ"(ptr %v26)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"defined_in_block", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"also", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?counter@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr @"hInst", align 8
  %t10 = icmp eq ptr %t9, null
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?later@R@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?later@R@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?later@R@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?later@R@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?counter@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??counter@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??counter@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??counter@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v24 = getelementptr inbounds i8, ptr @"?made@?1??counter@@YAHXZ@4HA", i64 0
  %t6 = call i32 @"?later_value@@YAHXZ"()
  store i32 %t6, ptr %v24, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??counter@@YAHXZ@4HA")
  br label %L3
L3:
  %t7 = load i32, ptr @"?made@?1??counter@@YAHXZ@4HA", align 4
  ret i32 %t7
}

$"?counter@@YAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?made@?1??counter@@YAHXZ@4HA" = comdat any

@"?made@?1??counter@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1??counter@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1??counter@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

