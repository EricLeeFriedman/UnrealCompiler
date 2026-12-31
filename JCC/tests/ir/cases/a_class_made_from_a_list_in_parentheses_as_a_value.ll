target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@@3UUClass@@A" = dso_local global [4 x i8] c"\01\00\00\00", align 4

@"?B@@3UUClass@@A" = dso_local global [4 x i8] c"\02\00\00\00", align 4

@"?C@@3UUClass@@A" = dso_local global [4 x i8] c"\03\00\00\00", align 4

define dso_local i32 @"?count_of@@YAHAEBUReq@@@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 64
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [72 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [72 x i8], align 8
  %m5 = alloca [72 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v53 = alloca i32, align 4
  %t0 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.52.0.guard")
  %t4 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v52 = getelementptr inbounds i8, ptr @"static.52.0", i64 0
  store ptr @"?A@@3UUClass@@A", ptr %m2, align 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr @"?B@@3UUClass@@A", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 16
  store ptr @"?C@@3UUClass@@A", ptr %t7, align 8
  store ptr %m2, ptr %m1, align 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  %t9 = getelementptr inbounds i8, ptr %m2, i64 24
  store ptr %t9, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t10 = call ptr @"??0?$TArray@PEBUUClass@@@@QEAA@V?$initializer_list@PEBUUClass@@@std@@@Z"(ptr %m0, ptr %m3)
  %t11 = call ptr @"??0Req@@QEAA@AEBU?$TArray@PEBUUClass@@@@@Z"(ptr %v52, ptr %m0)
  call void @_Init_thread_footer(ptr @"static.52.0.guard")
  br label %L3
L3:
  store ptr @"?C@@3UUClass@@A", ptr %m7, align 8
  store ptr %m7, ptr %m6, align 8
  %t12 = getelementptr inbounds i8, ptr %m6, i64 8
  %t13 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %t13, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t14 = call ptr @"??0?$TArray@PEBUUClass@@@@QEAA@V?$initializer_list@PEBUUClass@@@std@@@Z"(ptr %m5, ptr %m8)
  %t15 = call ptr @"??0Req@@QEAA@AEBU?$TArray@PEBUUClass@@@@@Z"(ptr %m4, ptr %m5)
  %t16 = call i32 @"?count_of@@YAHAEBUReq@@@Z"(ptr %m4)
  store i32 %t16, ptr %v53, align 4
  %t17 = getelementptr inbounds i8, ptr @"static.52.0", i64 64
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr @"static.52.0", i64 %t21
  %t23 = load ptr, ptr %t22, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = add nsw i32 %t19, %t25
  %t27 = load i32, ptr %v53, align 4
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0?$TArray@PEBUUClass@@@@QEAA@V?$initializer_list@PEBUUClass@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v35, align 8
  %t4 = call ptr @"?begin@?$initializer_list@PEBUUClass@@@std@@QEBAPEBQEBUUClass@@XZ"(ptr %t3)
  store ptr %t4, ptr %v39, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v39, align 8
  %t6 = load ptr, ptr %v35, align 8
  %t7 = call ptr @"?end@?$initializer_list@PEBUUClass@@@std@@QEBAPEBQEBUUClass@@XZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v39, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 64
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  store ptr %t10, ptr %t18, align 8
  br label %L3
L3:
  %t19 = load ptr, ptr %v39, align 8
  %t20 = mul i64 1, 8
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v39, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$TArray@PEBUUClass@@@@QEAA@V?$initializer_list@PEBUUClass@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Req@@QEAA@AEBU?$TArray@PEBUUClass@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = call ptr @"??0?$TArray@PEBUUClass@@@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Req@@QEAA@AEBU?$TArray@PEBUUClass@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBUUClass@@@std@@QEBAPEBQEBUUClass@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBUUClass@@@std@@QEBAPEBQEBUUClass@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEBUUClass@@@std@@QEBAPEBQEBUUClass@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@PEBUUClass@@@std@@QEBAPEBQEBUUClass@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TArray@PEBUUClass@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load ptr, ptr %v37, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 64
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %t2, align 4
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v40, align 4
  %t8 = load ptr, ptr %v37, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 64
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp slt i32 %t7, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v37, align 8
  %t13 = load i32, ptr %v40, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load i32, ptr %v40, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  store ptr %t17, ptr %t22, align 8
  br label %L3
L3:
  %t23 = load i32, ptr %v40, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %v40, align 4
  br label %L1
L4:
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??0?$TArray@PEBUUClass@@@@QEAA@AEBU0@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.52.0" = internal global [72 x i8] zeroinitializer, align 8

@"static.52.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

