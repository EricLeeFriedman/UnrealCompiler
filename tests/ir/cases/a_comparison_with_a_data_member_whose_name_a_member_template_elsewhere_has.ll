target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?H@E@@3U?$V2@N@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?H@E@@3U?$V2@N@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?H@E@@3U?$V2@N@@B", i8 0, i64 16, i1 false)
  %t0 = sitofp i32 4 to double
  store double %t0, ptr @"?H@E@@3U?$V2@N@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?H@E@@3U?$V2@N@@B", i64 8
  %t2 = sitofp i32 5 to double
  store double %t2, ptr %t1, align 8
  ret void
}

@"?H@E@@3U?$V2@N@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local zeroext i1 @"?Hit@Ed@E@@QEBA_NAEBU?$V2@N@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v44 = alloca [16 x i8], align 8
  %v45 = alloca float, align 4
  %v46 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v44, align 8
  %t2 = getelementptr inbounds i8, ptr %v44, i64 8
  %t3 = load ptr, ptr %v42, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load double, ptr %t4, align 8
  store double %t5, ptr %t2, align 8
  store float 0x3FF0000000000000, ptr %v45, align 4
  store float 0x4000000000000000, ptr %v46, align 4
  %t6 = getelementptr inbounds i8, ptr %v44, i64 8
  %t7 = load double, ptr %t6, align 8
  %t8 = load float, ptr %v46, align 4
  %t9 = getelementptr inbounds i8, ptr @"?H@E@@3U?$V2@N@@B", i64 8
  %t10 = load double, ptr %t9, align 8
  %t11 = fpext float %t8 to double
  %t12 = fsub double %t11, %t10
  %t13 = fcmp ogt double %t7, %t12
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = getelementptr inbounds i8, ptr %v44, i64 8
  %t15 = load double, ptr %t14, align 8
  %t16 = load float, ptr %v46, align 4
  %t17 = getelementptr inbounds i8, ptr @"?H@E@@3U?$V2@N@@B", i64 8
  %t18 = load double, ptr %t17, align 8
  %t19 = fpext float %t16 to double
  %t20 = fadd double %t19, %t18
  %t21 = fcmp olt double %t15, %t20
  br label %L2
L2:
  %t22 = phi i1 [ false, %L0 ], [ %t21, %L1 ]
  br i1 %t22, label %L3, label %L4
L3:
  %t23 = load double, ptr %v44, align 8
  %t24 = load float, ptr %v45, align 4
  %t25 = load double, ptr @"?H@E@@3U?$V2@N@@B", align 8
  %t26 = fpext float %t24 to double
  %t27 = fsub double %t26, %t25
  %t28 = fcmp ogt double %t23, %t27
  br label %L4
L4:
  %t29 = phi i1 [ false, %L2 ], [ %t28, %L3 ]
  br i1 %t29, label %L5, label %L6
L5:
  %t30 = load double, ptr %v44, align 8
  %t31 = load float, ptr %v45, align 4
  %t32 = load double, ptr @"?H@E@@3U?$V2@N@@B", align 8
  %t33 = fpext float %t31 to double
  %t34 = fadd double %t33, %t32
  %t35 = fcmp olt double %t30, %t34
  br label %L6
L6:
  %t36 = phi i1 [ false, %L4 ], [ %t35, %L5 ]
  ret i1 %t36
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v48 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = call zeroext i1 @"?Hit@Ed@E@@QEBA_NAEBU?$V2@N@@@Z"(ptr %v48, ptr %m0)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t4
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

