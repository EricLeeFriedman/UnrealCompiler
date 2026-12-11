target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 1, ptr %v33, align 4
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 2, ptr %t0, align 4
  call void @"??BI@@QEBA?AUV@@XZ"(ptr %v33, ptr sret([8 x i8]) align 4 %v34)
  call void @"??BI@@QEBA?AUV@@XZ"(ptr %v33, ptr sret([8 x i8]) align 4 %v35)
  call void @"??BI@@QEBA?AUV@@XZ"(ptr %v33, ptr sret([8 x i8]) align 4 %v36)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v34, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?take@@YAHUV@@@Z"(i64 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v35, i64 8, i1 false)
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"?take@@YAHUV@@@Z"(i64 %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v36, i64 8, i1 false)
  %t7 = load i64, ptr %m2, align 4
  %t8 = call i32 @"?take@@YAHUV@@@Z"(i64 %t7)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"??BI@@QEBA?AUV@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to float
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sitofp i32 %t5 to float
  %t7 = call ptr @"??0V@@QEAA@MM@Z"(ptr %ret, float %t2, float %t6)
  ret void
}

$"??BI@@QEBA?AUV@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?take@@YAHUV@@@Z"(i64 %a0) comdat {
L0:
  %v30 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v30, align 4
  %t0 = load float, ptr %v30, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 10 to float
  %t4 = fmul float %t2, %t3
  %t5 = fadd float %t0, %t4
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

$"?take@@YAHUV@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca float, align 4
  %v17 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v16, align 4
  store float %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v16, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v17, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@@QEAA@MM@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

