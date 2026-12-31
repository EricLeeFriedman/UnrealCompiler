target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@@3UUClass@@A" = dso_local global [4 x i8] c"\01\00\00\00", align 4

@"?B@@3UUClass@@A" = dso_local global [4 x i8] c"\02\00\00\00", align 4

@"?C@@3UUClass@@A" = dso_local global [4 x i8] c"\03\00\00\00", align 4

define dso_local i32 @"?sum@@YAHU?$View@UUClass@@@@@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v69, align 8
  store i32 0, ptr %v71, align 4
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v72, align 4
  %t1 = load ptr, ptr %v69, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v71, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v69, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %v72, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t6, %t13
  store i32 %t14, ptr %v71, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v72, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v72, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v71, align 4
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [72 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v75 = alloca [72 x i8], align 8
  %v76 = alloca i32, align 4
  %t0 = load atomic i32, ptr @"static.74.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.74.0.guard")
  %t4 = load atomic i32, ptr @"static.74.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v74 = getelementptr inbounds i8, ptr @"static.74.0", i64 0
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
  %t11 = call ptr @"??0Req@@QEAA@AEBU?$TArray@PEBUUClass@@@@@Z"(ptr %v74, ptr %m0)
  call void @_Init_thread_footer(ptr @"static.74.0.guard")
  br label %L3
L3:
  %t12 = call ptr @"??0Req@@QEAA@PEBUUClass@@@Z"(ptr %v75, ptr @"?B@@3UUClass@@A")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 @"?A@@3UUClass@@A", i64 4, i1 false)
  %t13 = getelementptr inbounds i8, ptr %m6, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t13, ptr align 4 @"?C@@3UUClass@@A", i64 4, i1 false)
  %t14 = getelementptr inbounds i8, ptr %m6, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t14, ptr align 4 @"?B@@3UUClass@@A", i64 4, i1 false)
  store ptr %m6, ptr %m5, align 8
  %t15 = getelementptr inbounds i8, ptr %m5, i64 8
  %t16 = getelementptr inbounds i8, ptr %m6, i64 12
  store ptr %t16, ptr %t15, align 8
  call void @"??$make_view@UUClass@@@@YA?AU?$View@UUClass@@@@V?$initializer_list@UUClass@@@std@@@Z"(ptr sret([16 x i8]) align 8 %m4, ptr %m5)
  %t17 = call i32 @"?sum@@YAHU?$View@UUClass@@@@@Z"(ptr %m4)
  store i32 %t17, ptr %v76, align 4
  %t18 = getelementptr inbounds i8, ptr @"static.74.0", i64 64
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100000
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"static.74.0", i64 %t22
  %t24 = load ptr, ptr %t23, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t20, %t26
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %v75, i64 %t29
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 1000
  %t34 = add nsw i32 %t27, %t33
  %t35 = load i32, ptr %v76, align 4
  %t36 = add nsw i32 %t34, %t35
  store double 0x3FF0000000000000, ptr %m8, align 8
  %t37 = getelementptr inbounds i8, ptr %m8, i64 8
  store double 0x4000000000000000, ptr %t37, align 8
  store ptr %m8, ptr %m7, align 8
  %t38 = getelementptr inbounds i8, ptr %m7, i64 8
  %t39 = getelementptr inbounds i8, ptr %m8, i64 16
  store ptr %t39, ptr %t38, align 8
  %t40 = call i32 @"??$count_of@N@@YAHAEBV?$initializer_list@N@std@@@Z"(ptr %m7)
  %t41 = mul nsw i32 %t40, 0
  %t42 = add nsw i32 %t36, %t41
  ret i32 %t42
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
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call ptr @"??0?$TArray@PEBUUClass@@@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Req@@QEAA@AEBU?$TArray@PEBUUClass@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Req@@QEAA@PEBUUClass@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$TArray@PEBUUClass@@@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %v44, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store ptr %t3, ptr %t7, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 64
  store i32 1, ptr %t9, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Req@@QEAA@PEBUUClass@@@Z" = comdat any

define linkonce_odr dso_local void @"??$make_view@UUClass@@@@YA?AU?$View@UUClass@@@@V?$initializer_list@UUClass@@@std@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call i64 @"?size@?$initializer_list@UUClass@@@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v59, align 8
  %t4 = call ptr @"?begin@?$initializer_list@UUClass@@@std@@QEBAPEBUUClass@@XZ"(ptr %t3)
  %t5 = call ptr @"??0?$View@UUClass@@@@QEAA@PEBUUClass@@H@Z"(ptr %ret, ptr %t4, i32 %t2)
  ret void
}

$"??$make_view@UUClass@@@@YA?AU?$View@UUClass@@@@V?$initializer_list@UUClass@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_of@N@@YAHAEBV?$initializer_list@N@std@@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$count_of@N@@YAHAEBV?$initializer_list@N@std@@@Z" = comdat any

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
  store i32 %t5, ptr %t2, align 4
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t6 = load i32, ptr %v40, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 64
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp slt i32 %t6, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %v37, align 8
  %t12 = load i32, ptr %v40, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load ptr, ptr %t15, align 8
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = load i32, ptr %v40, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  store ptr %t16, ptr %t21, align 8
  br label %L3
L3:
  %t22 = load i32, ptr %v40, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v40, align 4
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0?$TArray@PEBUUClass@@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TArray@PEBUUClass@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TArray@PEBUUClass@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UUClass@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@UUClass@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UUClass@@@std@@QEBAPEBUUClass@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UUClass@@@std@@QEBAPEBUUClass@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@UUClass@@@@QEAA@PEBUUClass@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store i32 %a1, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v56, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@UUClass@@@@QEAA@PEBUUClass@@H@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.74.0" = internal global [72 x i8] zeroinitializer, align 8

@"static.74.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

