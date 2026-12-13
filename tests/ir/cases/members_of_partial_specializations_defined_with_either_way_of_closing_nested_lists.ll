target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v99 = alloca [24 x i8], align 8
  %v100 = alloca [24 x i8], align 8
  %v101 = alloca [24 x i8], align 8
  %v102 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %v105 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 24, i1 false)
  %t0 = sitofp i32 3 to double
  store double %t0, ptr %v99, align 8
  %t1 = getelementptr inbounds i8, ptr %v99, i64 8
  %t2 = sitofp i32 1 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v99, i64 16
  %t4 = sitofp i32 7 to double
  store double %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 24, i1 false)
  %t5 = sitofp i32 1 to double
  store double %t5, ptr %v100, align 8
  %t6 = getelementptr inbounds i8, ptr %v100, i64 8
  %t7 = sitofp i32 0 to double
  store double %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %v100, i64 16
  %t9 = sitofp i32 0 to double
  store double %t9, ptr %t8, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v101, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v101, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v101, i8 0, i64 24, i1 false)
  %t10 = sitofp i32 0 to double
  store double %t10, ptr %v101, align 8
  %t11 = getelementptr inbounds i8, ptr %v101, i64 8
  %t12 = sitofp i32 4 to double
  store double %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %v101, i64 16
  %t14 = sitofp i32 0 to double
  store double %t14, ptr %t13, align 8
  call void @"??R?$DCPQuery@NU?$Vector@$02N@gte@@U?$Line@$02N@2@@gte@@QEAA?AUResult@01@AEBU?$Vector@$02N@1@AEBU?$Line@$02N@1@@Z"(ptr %v102, ptr sret([16 x i8]) align 8 %v105, ptr %v99, ptr %v100)
  %t15 = load double, ptr %v105, align 8
  %t16 = sitofp i32 2 to double
  %t17 = fcmp une double %t15, %t16
  br i1 %t17, label %L2, label %L1
L1:
  %t18 = getelementptr inbounds i8, ptr %v105, i64 8
  %t19 = load double, ptr %t18, align 8
  %t20 = sitofp i32 7 to double
  %t21 = fcmp une double %t19, %t20
  br label %L2
L2:
  %t22 = phi i1 [ true, %L0 ], [ %t21, %L1 ]
  br i1 %t22, label %L3, label %L4
L3:
  ret i32 1
L4:
  call void @"??R?$DCPQuery@NU?$Vector@$02N@gte@@U?$Ray@$02N@2@@gte@@QEAA?AUResult@01@AEBU?$Vector@$02N@1@AEBU?$Ray@$02N@1@@Z"(ptr %v103, ptr sret([8 x i8]) align 8 %m0, ptr %v99, ptr %v101)
  %t23 = load double, ptr %m0, align 8
  %t24 = sitofp i32 5 to double
  %t25 = fcmp une double %t23, %t24
  br i1 %t25, label %L5, label %L6
L5:
  ret i32 2
L6:
  call void @"??R?$DCPQuery@NU?$Line@$02N@gte@@U12@@gte@@QEAA?AUResult@01@AEBU?$Line@$02N@1@0@Z"(ptr %v104, ptr sret([8 x i8]) align 8 %m1, ptr %v100, ptr %v100)
  %t26 = load double, ptr %m1, align 8
  %t27 = sitofp i32 1 to double
  %t28 = fcmp une double %t26, %t27
  br i1 %t28, label %L7, label %L8
L7:
  ret i32 3
L8:
  ret i32 0
}

define linkonce_odr dso_local void @"??R?$DCPQuery@NU?$Vector@$02N@gte@@U?$Line@$02N@2@@gte@@QEAA?AUResult@01@AEBU?$Vector@$02N@1@AEBU?$Line@$02N@1@@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v64 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v62, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = fsub double %t4, %t9
  store double %t10, ptr %v64, align 8
  %t11 = load ptr, ptr %v61, align 8
  %t12 = sub nsw i32 3, 1
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %v64, i64 8
  store double %t16, ptr %t17, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v64, i64 16, i1 false)
  ret void
}

$"??R?$DCPQuery@NU?$Vector@$02N@gte@@U?$Line@$02N@2@@gte@@QEAA?AUResult@01@AEBU?$Vector@$02N@1@AEBU?$Line@$02N@1@@Z" = comdat any

define linkonce_odr dso_local void @"??R?$DCPQuery@NU?$Vector@$02N@gte@@U?$Ray@$02N@2@@gte@@QEAA?AUResult@01@AEBU?$Vector@$02N@1@AEBU?$Ray@$02N@1@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v80 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v77, align 8
  store ptr %a1, ptr %v78, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v78, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = fadd double %t4, %t9
  store double %t10, ptr %v80, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v80, i64 8, i1 false)
  ret void
}

$"??R?$DCPQuery@NU?$Vector@$02N@gte@@U?$Ray@$02N@2@@gte@@QEAA?AUResult@01@AEBU?$Vector@$02N@1@AEBU?$Ray@$02N@1@@Z" = comdat any

define linkonce_odr dso_local void @"??R?$DCPQuery@NU?$Line@$02N@gte@@U12@@gte@@QEAA?AUResult@01@AEBU?$Line@$02N@1@0@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v96 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v94, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v94, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = fmul double %t4, %t9
  store double %t10, ptr %v96, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v96, i64 8, i1 false)
  ret void
}

$"??R?$DCPQuery@NU?$Line@$02N@gte@@U12@@gte@@QEAA?AUResult@01@AEBU?$Line@$02N@1@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

