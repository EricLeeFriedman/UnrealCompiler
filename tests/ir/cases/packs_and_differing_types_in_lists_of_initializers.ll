target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?to@@YA?AUId@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v42, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [24 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [24 x i8], align 8
  %v91 = alloca [16 x i8], align 8
  %v92 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Id@@QEAA@XZ"(ptr %m0)
  %t1 = call ptr @"??0?$Args@PEAH$0A@@@QEAA@PEAHAEAY00$$CBUId@@@Z"(ptr %v91, ptr null, ptr %m0)
  %t2 = call ptr @"??0Ref@@QEAA@H@Z"(ptr %v92, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v92, ptr align 4 %m1, i64 4, i1 false)
  call void @"??$args@I@@YA?AU?$Args@PEAH$00@@I@Z"(ptr sret([16 x i8]) align 8 %m2, i32 3)
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  call void @"??$args@II@@YA?AU?$Args@PEAH$01@@II@Z"(ptr sret([16 x i8]) align 8 %m3, i32 3, i32 4)
  %t8 = getelementptr inbounds i8, ptr %m3, i64 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul i32 10, %t12
  %t14 = add i32 %t7, %t13
  %t15 = getelementptr inbounds i8, ptr %v91, i64 8
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add i32 %t14, %t19
  store ptr @.str.0, ptr %m5, align 8
  %t21 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr @.str.1, ptr %t21, align 8
  %t22 = getelementptr inbounds i8, ptr %m5, i64 16
  store ptr @.str.2, ptr %t22, align 8
  store ptr %m5, ptr %m4, align 8
  %t23 = getelementptr inbounds i8, ptr %m4, i64 8
  %t24 = getelementptr inbounds i8, ptr %m5, i64 24
  store ptr %t24, ptr %t23, align 8
  %t25 = call i32 @"??$length@PEBD@@YAHU?$initializer_list@PEBD@std@@@Z"(ptr %m4)
  %t26 = mul nsw i32 100, %t25
  %t27 = add nsw i32 %t20, %t26
  store i8 115, ptr %m6, align 1
  store ptr @.str.3, ptr %m8, align 8
  %t28 = getelementptr inbounds i8, ptr %m8, i64 8
  store ptr @.str.4, ptr %t28, align 8
  %t29 = getelementptr inbounds i8, ptr %m8, i64 16
  store ptr @.str.5, ptr %t29, align 8
  store ptr %m8, ptr %m7, align 8
  %t30 = getelementptr inbounds i8, ptr %m7, i64 8
  %t31 = getelementptr inbounds i8, ptr %m8, i64 24
  store ptr %t31, ptr %t30, align 8
  %t32 = call i32 @"??$contained@PEBDD@@YAHU?$initializer_list@PEBD@std@@AEBD@Z"(ptr %m7, ptr %m6)
  %t33 = mul nsw i32 1000, %t32
  %t34 = add nsw i32 %t27, %t33
  %t35 = load i32, ptr %v92, align 4
  %t36 = add nsw i32 %t35, 1
  %t37 = mul nsw i32 10000, %t36
  %t38 = add nsw i32 %t34, %t37
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"??0Id@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Id@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Args@PEAH$0A@@@QEAA@PEAHAEAY00$$CBUId@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0Id@@QEAA@XZ"(ptr %t3)
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v41, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %v39, align 8
  %t8 = load i32, ptr %v41, align 4
  %t9 = zext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %v41, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t13, i64 %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t17, ptr align 4 %t11, i64 4, i1 false)
  br label %L3
L3:
  %t18 = load i32, ptr %v41, align 4
  %t19 = add i32 %t18, 1
  store i32 %t19, ptr %v41, align 4
  br label %L1
L4:
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??0?$Args@PEAH$0A@@@QEAA@PEAHAEAY00$$CBUId@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v80, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ref@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$args@I@@YA?AU?$Args@PEAH$00@@I@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v94, align 4
  %t1 = call ptr @"??0Id@@QEAA@I@Z"(ptr %m1, i32 %t0)
  %t2 = load i32, ptr %m1, align 4
  call void @"?to@@YA?AUId@@U1@@Z"(ptr sret([4 x i8]) align 4 %m0, i32 %t2)
  %t3 = call ptr @"??0?$Args@PEAH$00@@QEAA@PEAHAEAY00$$CBUId@@@Z"(ptr %ret, ptr null, ptr %m0)
  ret void
}

$"??$args@I@@YA?AU?$Args@PEAH$00@@I@Z" = comdat any

define linkonce_odr dso_local void @"??$args@II@@YA?AU?$Args@PEAH$01@@II@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  store i32 %a1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v94, align 4
  %t1 = call ptr @"??0Id@@QEAA@I@Z"(ptr %m1, i32 %t0)
  %t2 = load i32, ptr %m1, align 4
  call void @"?to@@YA?AUId@@U1@@Z"(ptr sret([4 x i8]) align 4 %m0, i32 %t2)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = call ptr @"??0Id@@QEAA@I@Z"(ptr %m2, i32 %t4)
  %t6 = load i32, ptr %m2, align 4
  call void @"?to@@YA?AUId@@U1@@Z"(ptr sret([4 x i8]) align 4 %t3, i32 %t6)
  %t7 = call ptr @"??0?$Args@PEAH$01@@QEAA@PEAHAEAY01$$CBUId@@@Z"(ptr %ret, ptr null, ptr %m0)
  ret void
}

$"??$args@II@@YA?AU?$Args@PEAH$01@@II@Z" = comdat any

define linkonce_odr dso_local i32 @"??$length@PEBD@@YAHU?$initializer_list@PEBD@std@@@Z"(ptr %a0) comdat {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call ptr @"?end@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %t0)
  %t2 = load ptr, ptr %v50, align 8
  %t3 = call ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %t2)
  %t4 = ptrtoint ptr %t1 to i64
  %t5 = ptrtoint ptr %t3 to i64
  %t6 = sub i64 %t4, %t5
  %t7 = sdiv exact i64 %t6, 8
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

$"??$length@PEBD@@YAHU?$initializer_list@PEBD@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$contained@PEBDD@@YAHU?$initializer_list@PEBD@std@@AEBD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  store i32 0, ptr %v59, align 4
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v60, align 8
  %t7 = load ptr, ptr %v60, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = load ptr, ptr %v56, align 8
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t11 to i32
  %t15 = sext i8 %t13 to i32
  %t16 = icmp eq i32 %t14, %t15
  %t17 = load i32, ptr %v59, align 4
  %t18 = zext i1 %t16 to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v59, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = load i32, ptr %v59, align 4
  ret i32 %t22
}

$"??$contained@PEBDD@@YAHU?$initializer_list@PEBD@std@@AEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Id@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Id@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Args@PEAH$00@@QEAA@PEAHAEAY00$$CBUId@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0Id@@QEAA@XZ"(ptr %t3)
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v41, align 4
  %t6 = icmp ne i32 %t5, 1
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %v39, align 8
  %t8 = load i32, ptr %v41, align 4
  %t9 = zext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %v41, align 4
  %t15 = zext i32 %t14 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t13, i64 %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t17, ptr align 4 %t11, i64 4, i1 false)
  br label %L3
L3:
  %t18 = load i32, ptr %v41, align 4
  %t19 = add i32 %t18, 1
  store i32 %t19, ptr %v41, align 4
  br label %L1
L4:
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??0?$Args@PEAH$00@@QEAA@PEAHAEAY00$$CBUId@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Args@PEAH$01@@QEAA@PEAHAEAY01$$CBUId@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0Id@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call ptr @"??0Id@@QEAA@XZ"(ptr %t5)
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v41, align 4
  %t8 = icmp ne i32 %t7, 2
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v39, align 8
  %t10 = load i32, ptr %v41, align 4
  %t11 = zext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %v41, align 4
  %t17 = zext i32 %t16 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t15, i64 %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t19, ptr align 4 %t13, i64 4, i1 false)
  br label %L3
L3:
  %t20 = load i32, ptr %v41, align 4
  %t21 = add i32 %t20, 1
  store i32 %t21, ptr %v41, align 4
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Args@PEAH$01@@QEAA@PEAHAEAY01$$CBUId@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.3 = private unnamed_addr constant [6 x i8] c"small\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"tiny\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"s\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

