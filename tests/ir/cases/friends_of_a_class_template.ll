target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca [8 x i8], align 4
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [8 x i8], align 4
  %v78 = alloca [8 x i8], align 4
  %v79 = alloca [8 x i8], align 4
  %v80 = alloca [8 x i8], align 4
  %v81 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0FFloatInterval@@QEAA@MM@Z"(ptr %v75, float 0x3FF0000000000000, float 0x4014000000000000)
  %t1 = call ptr @"??0FFloatInterval@@QEAA@MM@Z"(ptr %v76, float 0x4008000000000000, float 0x4022000000000000)
  call void @"?Intersect@@YA?AUFFloatInterval@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %v77, ptr %v75, ptr %v76)
  %t2 = call ptr @"??0FIntInterval@@QEAA@HH@Z"(ptr %v78, i32 10, i32 20)
  %t3 = call ptr @"??0FIntInterval@@QEAA@HH@Z"(ptr %v79, i32 15, i32 40)
  call void @"?Intersect@@YA?AUFIntInterval@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %v80, ptr %v78, ptr %v79)
  call void @"?Intersect@@YA?AU?$TInterval@H@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %v81, ptr %v78, ptr %v79)
  %t4 = load float, ptr %v77, align 4
  %t5 = sitofp i32 10 to float
  %t6 = fmul float %t4, %t5
  %t7 = getelementptr inbounds i8, ptr %v77, i64 4
  %t8 = load float, ptr %t7, align 4
  %t9 = fadd float %t6, %t8
  %t10 = fptosi float %t9 to i32
  %t11 = load i32, ptr %v80, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v80, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v81, align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = call double @"??$Clamp@N@Math@@SANNNN@Z"(double 0x401E000000000000, double 0x0000000000000000, double 0x4004000000000000)
  %t20 = sitofp i32 1000 to double
  %t21 = fmul double %t19, %t20
  %t22 = fptosi double %t21 to i32
  %t23 = add nsw i32 %t18, %t22
  %t24 = sub nsw i32 0, 3
  %t25 = call i32 @"??$Clamp@H@Math@@SAHHHH@Z"(i32 %t24, i32 0, i32 9)
  %t26 = add nsw i32 %t23, %t25
  %t27 = call i32 @"??$Clamp@H@Math@@SAHHHH@Z"(i32 50, i32 0, i32 9)
  %t28 = mul nsw i32 %t27, 7
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0FFloatInterval@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca float, align 4
  %v32 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v31, align 4
  store float %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %v31, align 4
  %t2 = load float, ptr %v32, align 4
  %t3 = call ptr @"??0?$TInterval@M@@QEAA@MM@Z"(ptr %t0, float %t1, float %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0FFloatInterval@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local void @"?Intersect@@YA?AUFFloatInterval@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v35, align 8
  call void @"?Intersect@@YA?AU?$TInterval@M@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %m0, ptr %t0, ptr %t1)
  %t2 = call ptr @"??0FFloatInterval@@QEAA@AEBU?$TInterval@M@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?Intersect@@YA?AUFFloatInterval@@AEBU1@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FIntInterval@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v42, align 4
  %t2 = load i32, ptr %v43, align 4
  %t3 = call ptr @"??0?$TInterval@H@@QEAA@HH@Z"(ptr %t0, i32 %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0FIntInterval@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"?Intersect@@YA?AUFIntInterval@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %v46, align 8
  call void @"?Intersect@@YA?AU?$TInterval@H@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %m0, ptr %t0, ptr %t1)
  %t2 = call ptr @"??0FIntInterval@@QEAA@AEBU?$TInterval@H@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?Intersect@@YA?AUFIntInterval@@AEBU1@0@Z" = comdat any

define linkonce_odr dso_local void @"?Intersect@@YA?AU?$TInterval@H@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call zeroext i1 @"?IsValid@?$TInterval@H@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call zeroext i1 @"?IsValid@?$TInterval@H@@QEBA_NXZ"(ptr %t2)
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load ptr, ptr %v22, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v23, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t6, %t8
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load ptr, ptr %v22, align 8
  br label %L7
L6:
  %t11 = load ptr, ptr %v23, align 8
  br label %L7
L7:
  %t12 = phi ptr [ %t10, %L5 ], [ %t11, %L6 ]
  %t13 = load i32, ptr %t12, align 4
  %t14 = load ptr, ptr %v22, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = load ptr, ptr %v23, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp slt i32 %t16, %t19
  br i1 %t20, label %L8, label %L9
L8:
  %t21 = load ptr, ptr %v22, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  br label %L10
L9:
  %t23 = load ptr, ptr %v23, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  br label %L10
L10:
  %t25 = phi ptr [ %t22, %L8 ], [ %t24, %L9 ]
  %t26 = load i32, ptr %t25, align 4
  %t27 = call ptr @"??0?$TInterval@H@@QEAA@HH@Z"(ptr %ret, i32 %t13, i32 %t26)
  ret void
L4:
  %t28 = call ptr @"??0?$TInterval@H@@QEAA@XZ"(ptr %ret)
  ret void
}

$"?Intersect@@YA?AU?$TInterval@H@@AEBU1@0@Z" = comdat any

define linkonce_odr dso_local double @"??$Clamp@N@Math@@SANNNN@Z"(double %a0, double %a1, double %a2) comdat {
L0:
  %v69 = alloca double, align 8
  %v70 = alloca double, align 8
  %v71 = alloca double, align 8
  store double %a0, ptr %v69, align 8
  store double %a1, ptr %v70, align 8
  store double %a2, ptr %v71, align 8
  %t0 = load double, ptr %v69, align 8
  %t1 = load double, ptr %v71, align 8
  %t2 = call double @"??$Min@N@Generic@@SANNN@Z"(double %t0, double %t1)
  %t3 = load double, ptr %v70, align 8
  %t4 = call double @"??$Max@N@Generic@@SANNN@Z"(double %t2, double %t3)
  ret double %t4
}

$"??$Clamp@N@Math@@SANNNN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Clamp@H@Math@@SAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  store i32 %a1, ptr %v70, align 4
  store i32 %a2, ptr %v71, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = load i32, ptr %v71, align 4
  %t2 = call i32 @"??$Min@H@Generic@@SAHHH@Z"(i32 %t0, i32 %t1)
  %t3 = load i32, ptr %v70, align 4
  %t4 = call i32 @"??$Max@H@Generic@@SAHHH@Z"(i32 %t2, i32 %t3)
  ret i32 %t4
}

$"??$Clamp@H@Math@@SAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TInterval@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca float, align 4
  %v19 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v18, align 4
  store float %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v18, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v19, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TInterval@M@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local void @"?Intersect@@YA?AU?$TInterval@M@@AEBU1@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call zeroext i1 @"?IsValid@?$TInterval@M@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call zeroext i1 @"?IsValid@?$TInterval@M@@QEBA_NXZ"(ptr %t2)
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load ptr, ptr %v22, align 8
  %t6 = load float, ptr %t5, align 4
  %t7 = load ptr, ptr %v23, align 8
  %t8 = load float, ptr %t7, align 4
  %t9 = fcmp ogt float %t6, %t8
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load ptr, ptr %v22, align 8
  br label %L7
L6:
  %t11 = load ptr, ptr %v23, align 8
  br label %L7
L7:
  %t12 = phi ptr [ %t10, %L5 ], [ %t11, %L6 ]
  %t13 = load float, ptr %t12, align 4
  %t14 = load ptr, ptr %v22, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load float, ptr %t15, align 4
  %t17 = load ptr, ptr %v23, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load float, ptr %t18, align 4
  %t20 = fcmp olt float %t16, %t19
  br i1 %t20, label %L8, label %L9
L8:
  %t21 = load ptr, ptr %v22, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  br label %L10
L9:
  %t23 = load ptr, ptr %v23, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  br label %L10
L10:
  %t25 = phi ptr [ %t22, %L8 ], [ %t24, %L9 ]
  %t26 = load float, ptr %t25, align 4
  %t27 = call ptr @"??0?$TInterval@M@@QEAA@MM@Z"(ptr %ret, float %t13, float %t26)
  ret void
L4:
  %t28 = call ptr @"??0?$TInterval@M@@QEAA@XZ"(ptr %ret)
  ret void
}

$"?Intersect@@YA?AU?$TInterval@M@@AEBU1@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FFloatInterval@@QEAA@AEBU?$TInterval@M@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FFloatInterval@@QEAA@AEBU?$TInterval@M@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TInterval@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TInterval@H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FIntInterval@@QEAA@AEBU?$TInterval@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FIntInterval@@QEAA@AEBU?$TInterval@H@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$TInterval@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sle i32 %t1, %t4
  ret i1 %t5
}

$"?IsValid@?$TInterval@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TInterval@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TInterval@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local double @"??$Min@N@Generic@@SANNN@Z"(double %a0, double %a1) comdat {
L0:
  %v56 = alloca double, align 8
  %v57 = alloca double, align 8
  store double %a0, ptr %v56, align 8
  store double %a1, ptr %v57, align 8
  %t0 = load double, ptr %v56, align 8
  %t1 = load double, ptr %v57, align 8
  %t2 = fcmp olt double %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v56, %L1 ], [ %v57, %L2 ]
  %t4 = load double, ptr %t3, align 8
  ret double %t4
}

$"??$Min@N@Generic@@SANNN@Z" = comdat any

define linkonce_odr dso_local double @"??$Max@N@Generic@@SANNN@Z"(double %a0, double %a1) comdat {
L0:
  %v51 = alloca double, align 8
  %v52 = alloca double, align 8
  store double %a0, ptr %v51, align 8
  store double %a1, ptr %v52, align 8
  %t0 = load double, ptr %v52, align 8
  %t1 = load double, ptr %v51, align 8
  %t2 = fcmp olt double %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v51, %L1 ], [ %v52, %L2 ]
  %t4 = load double, ptr %t3, align 8
  ret double %t4
}

$"??$Max@N@Generic@@SANNN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Min@H@Generic@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = load i32, ptr %v57, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v56, %L1 ], [ %v57, %L2 ]
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$Min@H@Generic@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Max@H@Generic@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v51, %L1 ], [ %v52, %L2 ]
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$Max@H@Generic@@SAHHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$TInterval@M@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load float, ptr %t3, align 4
  %t5 = fcmp ole float %t1, %t4
  ret i1 %t5
}

$"?IsValid@?$TInterval@M@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TInterval@M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store float 0.0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store float 0.0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TInterval@M@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

