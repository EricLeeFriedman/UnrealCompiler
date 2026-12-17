target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [24 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %v44 = alloca [16 x i8], align 4
  %v45 = alloca [24 x i8], align 4
  %v46 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t2, align 4
  call void @"??$to_arr@UP@@$01@@YA?AU?$Arr@UP@@$01@@$$QEAY01UP@@@Z"(ptr sret([16 x i8]) align 4 %v44, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 24, i1 false)
  %t3 = call ptr @"??0Q@@QEAA@HH@Z"(ptr %m1, i32 1, i32 2)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  %t5 = call ptr @"??0Q@@QEAA@HH@Z"(ptr %t4, i32 3, i32 4)
  %t6 = getelementptr inbounds i8, ptr %m1, i64 16
  %t7 = call ptr @"??0Q@@QEAA@HH@Z"(ptr %t6, i32 5, i32 6)
  call void @"??$to_arr@UQ@@$02@@YA?AU?$Arr@UQ@@$02@@$$QEAY02UQ@@@Z"(ptr sret([24 x i8]) align 4 %v45, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 2, ptr %m2, align 4
  %t8 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 7, ptr %t8, align 4
  %t9 = call i64 @"??$to_arr@UP@@$00@@YA?AU?$Arr@UP@@$00@@$$QEAY00UP@@@Z"(ptr %m2)
  store i64 %t9, ptr %v46, align 4
  %t10 = udiv i64 24, 8
  %t11 = trunc i64 %t10 to i32
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v44, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %v44, i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t15, %t20
  %t22 = add nsw i32 %t11, %t21
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %v45, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %v46, i64 %t29
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t27, %t32
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t34 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 1, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 8, i1 false)
  store i32 2, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store i32 2, ptr %t36, align 4
  %t37 = call i32 @"??$sum@$01@@YAH$$QEAY01UP@@@Z"(ptr %m3)
  %t38 = add nsw i32 %t33, %t37
  ret i32 %t38
}

define linkonce_odr dso_local void @"??$to_arr@UP@@$01@@YA?AU?$Arr@UP@@$01@@$$QEAY01UP@@@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = getelementptr inbounds i8, ptr %ret, i64 0
  %v24 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 16, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v24, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v24, align 8
  %t2 = icmp ult i64 %t1, 2
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load i64, ptr %v24, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i64, ptr %v24, align 8
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v23, i64 %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %t6, i64 8, i1 false)
  br label %L3
L3:
  %t10 = load i64, ptr %v24, align 8
  %t11 = add i64 %t10, 1
  store i64 %t11, ptr %v24, align 8
  br label %L1
L4:
  ret void
}

$"??$to_arr@UP@@$01@@YA?AU?$Arr@UP@@$01@@$$QEAY01UP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load i32, ptr %v33, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Q@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"??$to_arr@UQ@@$02@@YA?AU?$Arr@UQ@@$02@@$$QEAY02UQ@@@Z"(ptr sret([24 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = getelementptr inbounds i8, ptr %ret, i64 0
  %v24 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 24, i1 false)
  store i32 0, ptr %v23, align 4
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v23, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 16
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 0, ptr %t4, align 4
  %t5 = sext i32 0 to i64
  store i64 %t5, ptr %v24, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %v24, align 8
  %t7 = icmp ult i64 %t6, 3
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %v20, align 8
  %t9 = load i64, ptr %v24, align 8
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i64, ptr %v24, align 8
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v23, i64 %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t14, ptr align 4 %t11, i64 8, i1 false)
  br label %L3
L3:
  %t15 = load i64, ptr %v24, align 8
  %t16 = add i64 %t15, 1
  store i64 %t16, ptr %v24, align 8
  br label %L1
L4:
  ret void
}

$"??$to_arr@UQ@@$02@@YA?AU?$Arr@UQ@@$02@@$$QEAY02UQ@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$to_arr@UP@@$00@@YA?AU?$Arr@UP@@$00@@$$QEAY00UP@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v20 = alloca ptr, align 8
  %v23 = alloca [8 x i8], align 4
  %v24 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v24, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v24, align 8
  %t2 = icmp ult i64 %t1, 1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load i64, ptr %v24, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i64, ptr %v24, align 8
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v23, i64 %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %t6, i64 8, i1 false)
  br label %L3
L3:
  %t10 = load i64, ptr %v24, align 8
  %t11 = add i64 %t10, 1
  store i64 %t11, ptr %v24, align 8
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v23, i64 8, i1 false)
  %t12 = load i64, ptr %m0, align 4
  ret i64 %t12
}

$"??$to_arr@UP@@$00@@YA?AU?$Arr@UP@@$00@@$$QEAY00UP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$01@@YAH$$QEAY01UP@@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i64, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 0, ptr %v41, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v42, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v42, align 8
  %t2 = icmp ult i64 %t1, 2
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v38, align 8
  %t4 = load i64, ptr %v42, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v38, align 8
  %t9 = load i64, ptr %v42, align 8
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t7, %t13
  %t15 = load i32, ptr %v41, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v41, align 4
  br label %L3
L3:
  %t17 = load i64, ptr %v42, align 8
  %t18 = add i64 %t17, 1
  store i64 %t18, ptr %v42, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v41, align 4
  ret i32 %t19
}

$"??$sum@$01@@YAH$$QEAY01UP@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

