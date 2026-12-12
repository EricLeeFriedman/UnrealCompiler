target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  store i32 3, ptr %v43, align 4
  %t0 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = call ptr @"??$?0H@?$V@N$01@@QEAA@AEBU?$V@H$01@@@Z"(ptr %v44, ptr %v43)
  %t2 = load double, ptr %v44, align 8
  %t3 = sitofp i32 2 to double
  %t4 = fmul double %t2, %t3
  %t5 = getelementptr inbounds i8, ptr %v44, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = sitofp i32 10 to double
  %t8 = fmul double %t6, %t7
  %t9 = fadd double %t4, %t8
  %t10 = fptosi double %t9 to i32
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??$?0H@?$V@N$01@@QEAA@AEBU?$V@H$01@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call i32 @"??A?$V@H$01@@QEBAHH@Z"(ptr %t2, i32 0)
  %t4 = sitofp i32 %t3 to double
  %t5 = load ptr, ptr %this.addr, align 8
  store double %t4, ptr %t5, align 8
  %t6 = load ptr, ptr %v33, align 8
  %t7 = call i32 @"??A?$V@H$01@@QEBAHH@Z"(ptr %t6, i32 1)
  %t8 = sitofp i32 %t7 to double
  %t9 = sitofp i32 2 to double
  %t10 = fdiv double %t8, %t9
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store double %t10, ptr %t12, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$?0H@?$V@N$01@@QEAA@AEBU?$V@H$01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??A?$V@H$01@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  br label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"??A?$V@H$01@@QEBAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

