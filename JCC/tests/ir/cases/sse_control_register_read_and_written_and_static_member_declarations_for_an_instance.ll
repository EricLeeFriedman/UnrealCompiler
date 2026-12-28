target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define linkonce_odr dso_local void @"??__E?Zero@?$V2@N@@2U1@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0?$V2@N@@QEAA@NN@Z"(ptr @"?Zero@?$V2@N@@2U1@B", double 0x0000000000000000, double 0x4008000000000000)
  ret void
}

$"??__E?Zero@?$V2@N@@2U1@B@@YAXXZ" = comdat any

$"?Zero@?$V2@N@@2U1@B" = comdat any

@"?Zero@?$V2@N@@2U1@B" = weak_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

@"?SourceID@Tabs@@3ULazyName@@B" = internal constant [4 x i8] c"\07\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  call void @llvm.x86.sse.stmxcsr(ptr %m0)
  %t0 = load i32, ptr %m0, align 4
  store i32 %t0, ptr %v34, align 4
  %t1 = load i32, ptr %v34, align 4
  %t2 = or i32 %t1, 32832
  store i32 %t2, ptr %m1, align 4
  call void @llvm.x86.sse.ldmxcsr(ptr %m1)
  call void @llvm.x86.sse.stmxcsr(ptr %m2)
  %t3 = load i32, ptr %m2, align 4
  store i32 %t3, ptr %v35, align 4
  %t4 = load i32, ptr %v34, align 4
  store i32 %t4, ptr %m3, align 4
  call void @llvm.x86.sse.ldmxcsr(ptr %m3)
  %t5 = getelementptr inbounds i8, ptr @"?Zero@?$V2@N@@2U1@B", i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fptosi double %t6 to i32
  %t8 = load i32, ptr %v35, align 4
  %t9 = and i32 %t8, 32832
  %t10 = icmp eq i32 %t9, 32832
  br i1 %t10, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t12 = add nsw i32 %t7, %t11
  %t13 = load i32, ptr @"?SourceID@Tabs@@3ULazyName@@B", align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0?$V2@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca double, align 8
  %v21 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v20, align 8
  store double %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v20, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v21, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@N@@QEAA@NN@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Zero@?$V2@N@@2U1@B@@YAXXZ", ptr @"?Zero@?$V2@N@@2U1@B" }]

@llvm.used = appending global [1 x ptr] [ptr @"?Zero@?$V2@N@@2U1@B"], section "llvm.metadata"

