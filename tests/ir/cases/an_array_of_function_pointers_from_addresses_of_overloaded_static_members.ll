target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v67 = alloca i32, align 4
  %v68 = alloca [1 x i8], align 1
  store i32 0, ptr %v67, align 4
  %t0 = call ptr @"??0Idx@@QEAA@XZ"(ptr %v68)
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %v68, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v68, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = trunc i32 5 to i16
  store i32 7, ptr %m1, align 4
  call void @"?Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z"(ptr %v67, i8 %t2, i16 %t3, ptr %m1)
  %t4 = trunc i32 9 to i8
  store i8 %t4, ptr %v68, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v68, i64 1, i1 false)
  %t5 = load i8, ptr %m2, align 1
  %t6 = trunc i32 5 to i16
  store i32 7, ptr %m3, align 4
  call void @"?Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z"(ptr %v67, i8 %t5, i16 %t6, ptr %m3)
  %t7 = load i32, ptr %v67, align 4
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0Idx@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 255 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Idx@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z"(ptr %a0, i8 %a1, i16 %a2, ptr %a3) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca i16, align 2
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store i8 %a1, ptr %v53, align 1
  store i16 %a2, ptr %v54, align 2
  store ptr %a3, ptr %v55, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v61 = getelementptr inbounds i8, ptr @"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 16, i1 false)
  store ptr @"?Set@?$PT@UA@@H@@SAXPEAHGAEBH@Z", ptr %v61, align 8
  %t6 = getelementptr inbounds i8, ptr %v61, i64 8
  store ptr @"?Set@?$PT@UB@@H@@SAXPEAHGAEBH@Z", ptr %t6, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4HA")
  br label %L3
L3:
  %t7 = load i8, ptr %v53, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = icmp sge i32 %t8, 0
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = load i8, ptr %v53, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = icmp slt i32 %t11, 2
  br label %L5
L5:
  %t13 = phi i1 [ false, %L3 ], [ %t12, %L4 ]
  br i1 %t13, label %L6, label %L7
L6:
  %t14 = load i8, ptr %v53, align 1
  %t15 = zext i8 %t14 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr @"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB", i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load ptr, ptr %v52, align 8
  %t20 = load i16, ptr %v54, align 2
  %t21 = load ptr, ptr %v55, align 8
  call void %t18(ptr %t19, i16 %t20, ptr %t21)
  br label %L7
L7:
  ret void
}

$"?Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z" = comdat any

define linkonce_odr dso_local void @"?Set@?$PT@UA@@H@@SAXPEAHGAEBH@Z"(ptr %a0, i16 %a1, ptr %a2) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i16, align 2
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store i16 %a1, ptr %v26, align 2
  store ptr %a2, ptr %v27, align 8
  %t0 = load i16, ptr %v26, align 2
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i16 %t0 to i32
  %t4 = add nsw i32 %t3, %t2
  %t5 = trunc i64 1 to i32
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v25, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  ret void
}

$"?Set@?$PT@UA@@H@@SAXPEAHGAEBH@Z" = comdat any

define linkonce_odr dso_local void @"?Set@?$PT@UB@@H@@SAXPEAHGAEBH@Z"(ptr %a0, i16 %a1, ptr %a2) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i16, align 2
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store i16 %a1, ptr %v26, align 2
  store ptr %a2, ptr %v27, align 8
  %t0 = load i16, ptr %v26, align 2
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i16 %t0 to i32
  %t4 = add nsw i32 %t3, %t2
  %t5 = trunc i64 1 to i32
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v25, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  ret void
}

$"?Set@?$PT@UB@@H@@SAXPEAHGAEBH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB" = comdat any

@"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4HA" = comdat any

@"?$TSS0@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

