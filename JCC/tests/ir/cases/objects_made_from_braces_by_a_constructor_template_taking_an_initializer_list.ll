target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v53 = alloca i32, align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %v53, align 4
  store i32 %t2, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??$?0H@Count@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v55, ptr %m2)
  %t5 = load i32, ptr %v53, align 4
  store i32 %t5, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t6 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t7 = call ptr @"??$?0H@Count@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v56, ptr %m5)
  %t8 = load i32, ptr %v53, align 4
  %t9 = load i32, ptr %v53, align 4
  %t10 = call ptr @"??0Count@@QEAA@HH@Z"(ptr %v57, i32 %t9, i32 %t8)
  %t11 = load i32, ptr %v55, align 4
  %t12 = load i32, ptr %v56, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v57, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [16 x i8], align 8
  %v60 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0?$MCV@N$00@@QEAA@XZ"(ptr %v59)
  call void @"?From@@YAXHAEAU?$MCV@N$00@@@Z"(i32 7, ptr %v59)
  %t1 = call ptr @"??0?$MCV@M$01@@QEAA@XZ"(ptr %v60)
  %t2 = sitofp i32 2 to float
  %t3 = sitofp i32 1 to float
  call void @"?From2@@YAXMMAEAU?$MCV@M$01@@@Z"(float %t3, float %t2, ptr %v60)
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v59, i64 %t5
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v60, i64 %t11
  %t13 = load float, ptr %t12, align 4
  %t14 = fptosi float %t13 to i32
  %t15 = add nsw i32 %t9, %t14
  %t16 = getelementptr inbounds i8, ptr %v60, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  %t20 = call i32 @"?two@@YAHH@Z"(i32 3)
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??$?0H@Count@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@Count@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Count@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v42, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v43, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Count@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$MCV@N$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$MCV@N$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?From@@YAXHAEAU?$MCV@N$00@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  store i32 %a0, ptr %v46, align 4
  store ptr %a1, ptr %v47, align 8
  %t0 = load i32, ptr %v46, align 4
  store i32 %t0, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@?$MCV@N$00@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load ptr, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"?From@@YAXHAEAU?$MCV@N$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$MCV@M$01@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$MCV@M$01@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?From2@@YAXMMAEAU?$MCV@M$01@@@Z"(float %a0, float %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v49 = alloca float, align 4
  %v50 = alloca float, align 4
  %v51 = alloca ptr, align 8
  store float %a0, ptr %v49, align 4
  store float %a1, ptr %v50, align 4
  store ptr %a2, ptr %v51, align 8
  %t0 = load float, ptr %v49, align 4
  store float %t0, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  %t2 = load float, ptr %v50, align 4
  store float %t2, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??$?0M@?$MCV@M$01@@QEAA@V?$initializer_list@M@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

$"?From2@@YAXMMAEAU?$MCV@M$01@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$MCV@N$00@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = zext i8 1 to i32
  %t4 = shl i32 1, %t3
  %t5 = sub nsw i32 %t4, 1
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr %t9, ptr %v34, align 8
  %t10 = load ptr, ptr %v29, align 8
  %t11 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t10)
  store ptr %t11, ptr %m0, align 8
  %t12 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t10)
  store ptr %t12, ptr %m1, align 8
  br label %L1
L1:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = load ptr, ptr %m1, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %v35, align 4
  %t18 = load i32, ptr %v35, align 4
  %t19 = load ptr, ptr %v34, align 8
  %t20 = mul i64 1, 8
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v34, align 8
  %t22 = sitofp i32 %t18 to double
  store double %t22, ptr %t19, align 8
  br label %L3
L3:
  %t23 = load ptr, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  store ptr %t24, ptr %m0, align 8
  br label %L1
L4:
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??$?0H@?$MCV@N$00@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0M@?$MCV@M$01@@QEAA@V?$initializer_list@M@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = zext i8 2 to i32
  %t4 = shl i32 1, %t3
  %t5 = sub nsw i32 %t4, 1
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr %t9, ptr %v34, align 8
  %t10 = load ptr, ptr %v29, align 8
  %t11 = call ptr @"?begin@?$initializer_list@M@std@@QEBAPEBMXZ"(ptr %t10)
  store ptr %t11, ptr %m0, align 8
  %t12 = call ptr @"?end@?$initializer_list@M@std@@QEBAPEBMXZ"(ptr %t10)
  store ptr %t12, ptr %m1, align 8
  br label %L1
L1:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = load ptr, ptr %m1, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = load float, ptr %t16, align 4
  store float %t17, ptr %v35, align 4
  %t18 = load float, ptr %v35, align 4
  %t19 = load ptr, ptr %v34, align 8
  %t20 = mul i64 1, 4
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v34, align 8
  store float %t18, ptr %t19, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %m0, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m0, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??$?0M@?$MCV@M$01@@QEAA@V?$initializer_list@M@std@@@Z" = comdat any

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
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@M@std@@QEBAPEBMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@M@std@@QEBAPEBMXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@M@std@@QEBAPEBMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@M@std@@QEBAPEBMXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

