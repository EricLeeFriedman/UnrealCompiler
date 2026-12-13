target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store i32 3, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call ptr @"??$reg@V<lambda_1>@?0??run1@@YAHXZ@@@YAPEAUH@@PEBD$$QEAV<lambda_1>@?0??run1@@YAHXZ@@Z"(ptr @.str.0, ptr %m0)
  store ptr %t1, ptr %v40, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2, i32 4)
  store i32 %t6, ptr %v42, align 4
  %t7 = load ptr, ptr %v40, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load ptr, ptr %t7, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 0
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call ptr %t11(ptr %t7, i32 1)
  br label %L2
L2:
  %t13 = load i32, ptr %v42, align 4
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t1 = call ptr @"??0?$P@HN@@QEAA@HN@Z"(ptr %t0, i32 2, double 0x4016000000000000)
  store ptr %t0, ptr %v54, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  %t3 = call ptr @"??0?$P@HD@@QEAA@HD@Z"(ptr %t2, i32 3, i8 97)
  store ptr %t2, ptr %v55, align 8
  %t4 = call i32 @"?run1@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load ptr, ptr %v54, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v54, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load double, ptr %t11, align 8
  %t13 = fptosi double %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  %t15 = load ptr, ptr %v55, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %v55, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = add nsw i32 %t17, %t21
  store i32 %t22, ptr %v56, align 4
  %t23 = load ptr, ptr %v54, align 8
  %t24 = icmp ne ptr %t23, null
  br i1 %t24, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t23, i64 16)
  br label %L2
L2:
  %t25 = load ptr, ptr %v55, align 8
  %t26 = icmp ne ptr %t25, null
  br i1 %t26, label %L3, label %L4
L3:
  call void @"??3@YAXPEAX_K@Z"(ptr %t25, i64 8)
  br label %L4
L4:
  %t27 = load i32, ptr %v56, align 4
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??$reg@V<lambda_1>@?0??run1@@YAHXZ@@@YAPEAUH@@PEBD$$QEAV<lambda_1>@?0??run1@@YAHXZ@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call ptr @"??$mv@V<lambda_1>@?0??run1@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run1@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t2)
  %t4 = call ptr @"??0?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@QEAA@PEBD$$QEAV<lambda_1>@?0??run1@@YAHXZ@@Z"(ptr %t0, ptr %t1, ptr %t3)
  ret ptr %t0
}

$"??$reg@V<lambda_1>@?0??run1@@YAHXZ@@@YAPEAUH@@PEBD$$QEAV<lambda_1>@?0??run1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@HN@@QEAA@HN@Z"(ptr %this, i32 %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  store double %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v49, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$P@HN@@QEAA@HN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@HD@@QEAA@HD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  store i8 %a1, ptr %v49, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i8, ptr %v49, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$P@HD@@QEAA@HD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?0??run1@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run1@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?0??run1@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run1@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@QEAA@PEBD$$QEAV<lambda_1>@?0??run1@@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??0H@@QEAA@PEBD@Z"(ptr %t0, ptr %t1)
  store ptr @"??_7?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load ptr, ptr %v28, align 8
  %t6 = call ptr @"??$mv@V<lambda_1>@?0??run1@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run1@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %t6, i64 4, i1 false)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@QEAA@PEBD$$QEAV<lambda_1>@?0??run1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7H@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v18, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0H@@QEAA@PEBD@Z" = comdat any

@"??_7?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@UEAAPEAXI@Z", ptr @"?Ex@?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@UEAAHH@Z"], comdat, align 8

$"??_7?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@6B@" = comdat any

@"??_7H@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GH@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7H@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GH@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GH@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Ex@?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %v30, align 4
  %t3 = call i32 @"lambda.0"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"?Ex@?$LH@V<lambda_1>@?0??run1@@YAHXZ@@@UEAAHH@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

