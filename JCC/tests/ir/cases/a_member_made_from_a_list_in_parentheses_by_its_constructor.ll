target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [48 x i8], align 8
  %t0 = call ptr @"??0LightMap@@QEAA@H@Z"(ptr %v44, i32 3)
  %t1 = getelementptr inbounds i8, ptr %v44, i64 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = load float, ptr %t2, align 4
  %t4 = fptosi float %t3 to i32
  %t5 = getelementptr inbounds i8, ptr %v44, i64 32
  %t6 = getelementptr inbounds i8, ptr %t5, i64 12
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t4, %t8
  %t10 = load i32, ptr %v44, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0LightMap@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sitofp i32 1 to float
  %t5 = sitofp i32 2 to float
  %t6 = sitofp i32 0 to float
  %t7 = sitofp i32 0 to float
  %t8 = call ptr @"??0?$Vector4@M@@QEAA@MMMM@Z"(ptr %m0, float %t4, float %t5, float %t6, float %t7)
  %t9 = call ptr @"??0?$Json@U?$Vector4@M@@@@QEAA@AEBU?$Vector4@M@@@Z"(ptr %t3, ptr %m0)
  store ptr @"??_7JsonVector4@@6B@", ptr %t3, align 8
  %t10 = getelementptr inbounds i8, ptr %t1, i64 32
  %t11 = call ptr @"??0?$Vector4@H@@QEAA@HHHH@Z"(ptr %t10, i32 5, i32 6, i32 7, i32 8)
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0LightMap@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vector4@M@@QEAA@MMMM@Z"(ptr %this, float %a0, float %a1, float %a2, float %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca float, align 4
  %v20 = alloca float, align 4
  %v21 = alloca float, align 4
  %v22 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v19, align 4
  store float %a1, ptr %v20, align 4
  store float %a2, ptr %v21, align 4
  store float %a3, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v19, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v20, align 4
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load float, ptr %v21, align 4
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = load float, ptr %v22, align 4
  store float %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$Vector4@M@@QEAA@MMMM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Json@U?$Vector4@M@@@@QEAA@AEBU?$Vector4@M@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 16, i1 false)
  store ptr @"??_7Writer@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Json@U?$Vector4@M@@@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Json@U?$Vector4@M@@@@QEAA@AEBU?$Vector4@M@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vector4@H@@QEAA@HHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  store i32 %a2, ptr %v21, align 4
  store i32 %a3, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v20, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load i32, ptr %v21, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = load i32, ptr %v22, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$Vector4@H@@QEAA@HHHH@Z" = comdat any

@"??_7JsonVector4@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@Writer@@UEBAHXZ"], comdat, align 8

$"??_7JsonVector4@@6B@" = comdat any

@"??_7Writer@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@Writer@@UEBAHXZ"], comdat, align 8

$"??_7Writer@@6B@" = comdat any

@"??_7?$Json@U?$Vector4@M@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@Writer@@UEBAHXZ"], comdat, align 8

$"??_7?$Json@U?$Vector4@M@@@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Write@Writer@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?Write@Writer@@UEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

