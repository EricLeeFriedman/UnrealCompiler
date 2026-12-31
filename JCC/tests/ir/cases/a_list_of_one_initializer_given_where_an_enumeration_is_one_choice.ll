target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca [24 x i8], align 4
  store i32 5, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  store i32 %t0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v51, ptr %m2)
  %t4 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t5 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t4, %t6
  br i1 %t7, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.52.0.guard")
  %t8 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t9 = icmp eq i32 %t8, -1
  br i1 %t9, label %L2, label %L3
L2:
  %v52 = getelementptr inbounds i8, ptr @"static.52.0", i64 0
  %t10 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m4, ptr @.str.0)
  store ptr %m4, ptr %m3, align 8
  %t11 = getelementptr inbounds i8, ptr %m3, i64 8
  %t12 = getelementptr inbounds i8, ptr %m4, i64 4
  store ptr %t12, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t13 = call ptr @"??0?$Arr@UName@@@@QEAA@V?$initializer_list@UName@@@std@@@Z"(ptr %v52, ptr %m5)
  call void @_Init_thread_footer(ptr @"static.52.0.guard")
  br label %L3
L3:
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v51, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = getelementptr inbounds i8, ptr %v51, i64 20
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t18, %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr @"static.52.0", i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t22, %t27
  %t29 = getelementptr inbounds i8, ptr @"static.52.0", i64 20
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 20
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %v43, align 8
  %t5 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t4)
  store ptr %t5, ptr %v47, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %v47, align 8
  %t7 = load ptr, ptr %v43, align 8
  %t8 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  %t9 = icmp ne ptr %t6, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %v47, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  %t17 = sext i32 %t15 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t12, i64 %t18
  store i32 %t11, ptr %t19, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %v47, align 8
  %t21 = mul i64 1, 4
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  store ptr %t22, ptr %v47, align 8
  br label %L1
L4:
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = icmp ne i8 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  br label %L1
L3:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@UName@@@@QEAA@V?$initializer_list@UName@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Name@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0Name@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0Name@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = call ptr @"??0Name@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t1, i64 20
  store i32 1, ptr %t10, align 4
  %t11 = load ptr, ptr %v43, align 8
  %t12 = call ptr @"?begin@?$initializer_list@UName@@@std@@QEBAPEBUName@@XZ"(ptr %t11)
  store ptr %t12, ptr %v47, align 8
  br label %L1
L1:
  %t13 = load ptr, ptr %v47, align 8
  %t14 = load ptr, ptr %v43, align 8
  %t15 = call ptr @"?end@?$initializer_list@UName@@@std@@QEBAPEBUName@@XZ"(ptr %t14)
  %t16 = icmp ne ptr %t13, %t15
  br i1 %t16, label %L2, label %L4
L2:
  %t17 = load ptr, ptr %v47, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 16
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %t20, align 4
  %t23 = sext i32 %t21 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t18, i64 %t24
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t25, ptr align 4 %t17, i64 4, i1 false)
  br label %L3
L3:
  %t26 = load ptr, ptr %v47, align 8
  %t27 = mul i64 1, 4
  %t28 = getelementptr inbounds i8, ptr %t26, i64 %t27
  store ptr %t28, ptr %v47, align 8
  br label %L1
L4:
  %t29 = load ptr, ptr %this.addr, align 8
  ret ptr %t29
}

$"??0?$Arr@UName@@@@QEAA@V?$initializer_list@UName@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Name@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UName@@@std@@QEBAPEBUName@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UName@@@std@@QEBAPEBUName@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UName@@@std@@QEBAPEBUName@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UName@@@std@@QEBAPEBUName@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [6 x i8] c"Goals\00", align 1

@"static.52.0" = internal global [24 x i8] zeroinitializer, align 4

@"static.52.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

