target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %v67 = alloca i32, align 4
  %v68 = alloca [1 x i8], align 1
  store i32 0, ptr %v67, align 4
  %t0 = call ptr @"??0Idx@@QEAA@XZ"(ptr %v68)
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %v68, align 1
  store i32 7, ptr %m0, align 4
  %t2 = trunc i32 5 to i16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v68, i64 1, i1 false)
  %t3 = load i8, ptr %m1, align 1
  call void @"?Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z"(ptr %v67, i8 %t3, i16 %t2, ptr %m0)
  %t4 = trunc i32 9 to i8
  store i8 %t4, ptr %v68, align 1
  store i32 7, ptr %m2, align 4
  %t5 = trunc i32 5 to i16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v68, i64 1, i1 false)
  %t6 = load i8, ptr %m3, align 1
  call void @"?Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z"(ptr %v67, i8 %t6, i16 %t5, ptr %m2)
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
  %t0 = load i8, ptr %v53, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = icmp sge i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i8, ptr %v53, align 1
  %t4 = zext i8 %t3 to i32
  %t5 = icmp slt i32 %t4, 2
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load i8, ptr %v53, align 1
  %t8 = zext i8 %t7 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %v55, align 8
  %t13 = load i16, ptr %v54, align 2
  %t14 = load ptr, ptr %v52, align 8
  call void %t11(ptr %t14, i16 %t13, ptr %t12)
  br label %L4
L4:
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

$"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB" = comdat any

@"?Funcs@?1??Set@?$VT@HUA@@UB@@@@SAXPEAHUIdx@@GAEBH@Z@4QBQ6AX0G2@ZB" = linkonce_odr dso_local constant <{ ptr, ptr }> <{ ptr @"?Set@?$PT@UA@@H@@SAXPEAHGAEBH@Z", ptr @"?Set@?$PT@UB@@H@@SAXPEAHGAEBH@Z" }>, comdat, align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

