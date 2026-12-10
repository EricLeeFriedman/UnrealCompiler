target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %t0 = sitofp i32 1 to float
  %t1 = sitofp i32 2 to float
  %t2 = call ptr @"??0D@@QEAA@MM@Z"(ptr %v52, float %t0, float %t1)
  call void @"??D@YA?AUD@@AEBU0@M@Z"(ptr sret([8 x i8]) align 4 %v53, ptr %v52, float 0x4008000000000000)
  call void @"??K@YA?AUD@@AEBU0@M@Z"(ptr sret([8 x i8]) align 4 %v54, ptr %v52, float 0x4000000000000000)
  %t3 = sitofp i32 4 to float
  %t4 = sitofp i32 8 to float
  %t5 = call ptr @"??0E@@QEAA@MM@Z"(ptr %v55, float %t3, float %t4)
  call void @"??D?$V2@M@M@@QEBA?AU01@M@Z"(ptr %v52, ptr sret([8 x i8]) align 4 %v56, float 0x4000000000000000)
  %t6 = call i32 @"?Sum@?$V2@M@M@@QEBAHXZ"(ptr %v53)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = call i32 @"?Sum@?$V2@M@M@@QEBAHXZ"(ptr %v54)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  call void @"??D@YA?AUD@@AEBU0@M@Z"(ptr sret([8 x i8]) align 4 %m0, ptr %v55, float 0x3FF0000000000000)
  %t11 = call i32 @"?Sum@?$V2@M@M@@QEBAHXZ"(ptr %m0)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?Sum@?$V2@M@M@@QEBAHXZ"(ptr %v56)
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca float, align 4
  %v38 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v37, align 4
  store float %a1, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %v37, align 4
  %t2 = load float, ptr %v38, align 4
  %t3 = call ptr @"??0?$V2@M@M@@QEAA@MM@Z"(ptr %t0, float %t1, float %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local void @"??D@YA?AUD@@AEBU0@M@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, float %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca float, align 4
  store ptr %a0, ptr %v40, align 8
  store float %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v41, align 4
  %t3 = fmul float %t1, %t2
  %t4 = load ptr, ptr %v40, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load float, ptr %t5, align 4
  %t7 = load float, ptr %v41, align 4
  %t8 = fmul float %t6, %t7
  %t9 = call ptr @"??0D@@QEAA@MM@Z"(ptr %ret, float %t3, float %t8)
  ret void
}

$"??D@YA?AUD@@AEBU0@M@Z" = comdat any

define linkonce_odr dso_local void @"??K@YA?AUD@@AEBU0@M@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, float %a1) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca float, align 4
  store ptr %a0, ptr %v43, align 8
  store float %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v44, align 4
  %t3 = fdiv float %t1, %t2
  %t4 = load ptr, ptr %v43, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load float, ptr %t5, align 4
  %t7 = load float, ptr %v44, align 4
  %t8 = fdiv float %t6, %t7
  %t9 = call ptr @"??0D@@QEAA@MM@Z"(ptr %ret, float %t3, float %t8)
  ret void
}

$"??K@YA?AUD@@AEBU0@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca float, align 4
  %v49 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v48, align 4
  store float %a1, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %v48, align 4
  %t2 = load float, ptr %v49, align 4
  %t3 = call ptr @"??0D@@QEAA@MM@Z"(ptr %t0, float %t1, float %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local void @"??D?$V2@M@M@@QEBA?AU01@M@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v27, align 4
  %t3 = fmul float %t1, %t2
  %t4 = sitofp i32 100 to float
  %t5 = fadd float %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load float, ptr %t7, align 4
  %t9 = load float, ptr %v27, align 4
  %t10 = fmul float %t8, %t9
  %t11 = sitofp i32 100 to float
  %t12 = fadd float %t10, %t11
  %t13 = call ptr @"??0?$V2@M@M@@QEAA@MM@Z"(ptr %ret, float %t5, float %t12)
  ret void
}

$"??D?$V2@M@M@@QEBA?AU01@M@Z" = comdat any

define linkonce_odr dso_local i32 @"?Sum@?$V2@M@M@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load float, ptr %t3, align 4
  %t5 = fadd float %t1, %t4
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

$"?Sum@?$V2@M@M@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$V2@M@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca float, align 4
  %v25 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v24, align 4
  store float %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v24, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v25, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@M@M@@QEAA@MM@Z" = comdat any

