target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?count@@YAHPEBUCls@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %a0, ptr %v42, align 8
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %v42, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v43, align 4
  %t3 = add nsw i32 10, %t2
  br label %L3
L2:
  %t4 = load i32, ptr %v43, align 4
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

define dso_local i32 @"?levels@@YAHPEBQEBQEAH@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?same@@YAHPEBQEBH@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca i32, align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 8, i1 false)
  %t0 = call ptr @"?root@Actor@@SAPEAUCls@@XZ"()
  store ptr %t0, ptr %v54, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  store ptr %v55, ptr %v56, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 8, i1 false)
  store ptr %v55, ptr %v57, align 8
  store i32 7, ptr %v58, align 4
  store ptr %v58, ptr %v59, align 8
  store ptr %v59, ptr %v60, align 8
  %t1 = call ptr @"??D?$Sub@UActor@@@@QEBAPEAUCls@@XZ"(ptr %v54)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = call ptr @"??D?$Sub@UActor@@@@QEBAPEAUCls@@XZ"(ptr %v56)
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t7 = add nsw i32 %t3, %t6
  %t8 = call ptr @"??C?$Ptr@UCls@@@@QEBAPEAUCls@@XZ"(ptr %v57)
  %t9 = call zeroext i1 @"?is@Base@@QEBA_NPEBU1@@Z"(ptr %t8, ptr %v55)
  br i1 %t9, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t10 = phi i32 [ 1000, %L7 ], [ 0, %L8 ]
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"??B?$Sub@UActor@@@@QEBAPEAUCls@@XZ"(ptr %v54)
  %t13 = call i32 @"?count@@YAHPEBUCls@@H@Z"(ptr %t12, i32 5)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t11, %t14
  %t16 = call i32 @"?levels@@YAHPEBQEBQEAH@Z"(ptr %v60)
  %t17 = mul nsw i32 %t16, 1000000
  %t18 = add nsw i32 %t15, %t17
  %t19 = load ptr, ptr %v60, align 8
  %t20 = call i32 @"?same@@YAHPEBQEBH@Z"(ptr %t19)
  %t21 = mul nsw i32 %t20, 10000000
  %t22 = add nsw i32 %t18, %t21
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t23 = phi i32 [ 100000000, %L10 ], [ 0, %L11 ]
  %t24 = add nsw i32 %t22, %t23
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t25 = phi i32 [ 200000000, %L13 ], [ 0, %L14 ]
  %t26 = add nsw i32 %t24, %t25
  br i1 false, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t27 = phi i32 [ 400000000, %L16 ], [ 0, %L17 ]
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"?root@Actor@@SAPEAUCls@@XZ"() comdat {
L0:
  ret ptr @"?c@?1??root@Actor@@SAPEAUCls@@XZ@4U3@A"
}

$"?root@Actor@@SAPEAUCls@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??D?$Sub@UActor@@@@QEBAPEAUCls@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"??7?$Ptr@UCls@@@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??C?$Ptr@UCls@@@@QEBAPEAUCls@@XZ"(ptr %t2)
  %t4 = call ptr @"?root@Actor@@SAPEAUCls@@XZ"()
  %t5 = call zeroext i1 @"?is@Base@@QEBA_NPEBU1@@Z"(ptr %t3, ptr %t4)
  %t6 = xor i1 %t5, true
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  ret ptr null
L4:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %t8, align 8
  ret ptr %t9
}

$"??D?$Sub@UActor@@@@QEBAPEAUCls@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$Ptr@UCls@@@@QEBAPEAUCls@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$Ptr@UCls@@@@QEBAPEAUCls@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?is@Base@@QEBA_NPEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"?is@Base@@QEBA_NPEBU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Sub@UActor@@@@QEBAPEAUCls@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??D?$Sub@UActor@@@@QEBAPEAUCls@@XZ"(ptr %t0)
  ret ptr %t1
}

$"??B?$Sub@UActor@@@@QEBAPEAUCls@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??7?$Ptr@UCls@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"??7?$Ptr@UCls@@@@QEBA_NXZ" = comdat any

$"?c@?1??root@Actor@@SAPEAUCls@@XZ@4U3@A" = comdat any

@"?c@?1??root@Actor@@SAPEAUCls@@XZ@4U3@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

