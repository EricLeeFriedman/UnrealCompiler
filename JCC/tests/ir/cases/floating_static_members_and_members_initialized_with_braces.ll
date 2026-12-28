target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca [16 x i8], align 8
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$Vec@N@@QEAA@AEBN0@Z"(ptr %v42, ptr @"?Zero@?$TMathConst@N@@2NB", ptr @"?Neg@?$TMathConst@N@@2NB")
  store float 0x3FF0000000000000, ptr %m0, align 4
  %t1 = call ptr @"??0?$Vec@M@@QEAA@AEBM0@Z"(ptr %v43, ptr @"?Zero@?$TMathConst@M@@2MB", ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 8, i1 false)
  store ptr null, ptr %v44, align 8
  %t2 = load double, ptr %v42, align 8
  %t3 = fmul double %t2, 0x4197D78400000000
  %t4 = getelementptr inbounds i8, ptr %v42, i64 8
  %t5 = load double, ptr %t4, align 8
  %t6 = sitofp i32 2 to double
  %t7 = fmul double %t5, %t6
  %t8 = fadd double %t3, %t7
  %t9 = load float, ptr %v43, align 4
  %t10 = fpext float %t9 to double
  %t11 = fmul double %t10, 0x412E848000000000
  %t12 = fadd double %t8, %t11
  %t13 = fptosi double %t12 to i32
  %t14 = call ptr @"?get@?$TShared@_W@@QEBAPEB_WXZ"(ptr %v44)
  %t15 = load i16, ptr %t14, align 2
  %t16 = zext i16 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0?$Vec@N@@QEAA@AEBN0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v32, align 8
  %t6 = load double, ptr %t5, align 8
  store double %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Vec@N@@QEAA@AEBN0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@M@@QEAA@AEBM0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load float, ptr %t2, align 4
  store float %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v32, align 8
  %t6 = load float, ptr %t5, align 4
  store float %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Vec@M@@QEAA@AEBM0@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$TShared@_W@@QEBAPEB_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ %t4, %L1 ], [ @"?NullChar@?$TShared@_W@@2_WB", %L2 ]
  ret ptr %t5
}

$"?get@?$TShared@_W@@QEBAPEB_WXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"?Neg@?$TMathConst@N@@2NB" = comdat any

@"?Neg@?$TMathConst@N@@2NB" = linkonce_odr dso_local constant double 0xC004000000000000, comdat, align 8

$"?Zero@?$TMathConst@N@@2NB" = comdat any

@"?Zero@?$TMathConst@N@@2NB" = linkonce_odr dso_local constant double 0x3E45798EE2308C3A, comdat, align 8

$"?Zero@?$TMathConst@M@@2MB" = comdat any

@"?Zero@?$TMathConst@M@@2MB" = linkonce_odr dso_local constant float 0x3EB0C6F7A0000000, comdat, align 4

$"?NullChar@?$TShared@_W@@2_WB" = comdat any

@"?NullChar@?$TShared@_W@@2_WB" = linkonce_odr dso_local constant i16 zeroinitializer, comdat, align 2

