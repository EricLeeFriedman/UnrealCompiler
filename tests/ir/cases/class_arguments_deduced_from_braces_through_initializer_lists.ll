target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [40 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %v47 = alloca [40 x i8], align 8
  %t0 = call ptr @"?Get@FX@@SAPEAU1@XZ"()
  store ptr %t0, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$TArr@PEAUFX@@UDefAlloc@@@@QEAA@V?$initializer_list@PEAUFX@@@std@@@Z"(ptr %v47, ptr %m2)
  %t4 = call i32 @"?Count@@YAHAEBV?$TArr@PEAUFX@@UDefAlloc@@@@@Z"(ptr %v47)
  %t5 = call ptr @"?Get@FX@@SAPEAU1@XZ"()
  store ptr %t5, ptr %m5, align 8
  %t6 = getelementptr inbounds i8, ptr %m5, i64 8
  %t7 = call ptr @"?Get@FX@@SAPEAU1@XZ"()
  store ptr %t7, ptr %t6, align 8
  store ptr %m5, ptr %m4, align 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  %t9 = getelementptr inbounds i8, ptr %m5, i64 16
  store ptr %t9, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t10 = call ptr @"??0?$TArr@PEAUFX@@UDefAlloc@@@@QEAA@V?$initializer_list@PEAUFX@@@std@@@Z"(ptr %m3, ptr %m6)
  %t11 = call i32 @"?Count@@YAHAEBV?$TArr@PEAUFX@@UDefAlloc@@@@@Z"(ptr %m3)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t4, %t12
  %t14 = call i32 @"?run2@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Pair@H@@QEAA@HH@Z"(ptr %v58, i32 1, i32 2)
  %t1 = call ptr @"??0?$Pair@H@@QEAA@HH@Z"(ptr %v59, i32 3, i32 4)
  %t2 = load i32, ptr %v58, align 4
  %t3 = getelementptr inbounds i8, ptr %v58, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr %v59, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v59, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"?Get@FX@@SAPEAU1@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??Get@FX@@SAPEAU2@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??Get@FX@@SAPEAU2@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??Get@FX@@SAPEAU2@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v42 = getelementptr inbounds i8, ptr @"?x@?1??Get@FX@@SAPEAU2@XZ@4U2@A", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 3, ptr %v42, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??Get@FX@@SAPEAU2@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?x@?1??Get@FX@@SAPEAU2@XZ@4U2@A"
}

$"?Get@FX@@SAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TArr@PEAUFX@@UDefAlloc@@@@QEAA@V?$initializer_list@PEAUFX@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v35, align 8
  %t4 = call ptr @"?begin@?$initializer_list@PEAUFX@@@std@@QEBAPEBQEAUFX@@XZ"(ptr %t3)
  store ptr %t4, ptr %v37, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v37, align 8
  %t6 = load ptr, ptr %v35, align 8
  %t7 = call ptr @"?end@?$initializer_list@PEAUFX@@@std@@QEBAPEBQEAUFX@@XZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v37, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 32
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  store ptr %t10, ptr %t18, align 8
  br label %L3
L3:
  %t19 = load ptr, ptr %v37, align 8
  %t20 = mul i64 1, 8
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v37, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$TArr@PEAUFX@@UDefAlloc@@@@QEAA@V?$initializer_list@PEAUFX@@@std@@@Z" = comdat any

define internal i32 @"?Count@@YAHAEBV?$TArr@PEAUFX@@UDefAlloc@@@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v43, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t3, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Pair@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v54, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v55, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUFX@@@std@@QEBAPEBQEAUFX@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUFX@@@std@@QEBAPEBQEAUFX@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEAUFX@@@std@@QEBAPEBQEAUFX@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@PEAUFX@@@std@@QEBAPEBQEAUFX@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?x@?1??Get@FX@@SAPEAU2@XZ@4U2@A" = comdat any

@"?x@?1??Get@FX@@SAPEAU2@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??Get@FX@@SAPEAU2@XZ@4HA" = comdat any

@"?$TSS0@?1??Get@FX@@SAPEAU2@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

