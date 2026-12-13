target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v65 = alloca [2 x double], align 8
  %v66 = alloca [8 x i8], align 8
  %v67 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %v65, align 8
  %t0 = getelementptr inbounds i8, ptr %v65, i64 8
  store double 0x4000000000000000, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 8, i1 false)
  store ptr %v65, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v66, i64 8, i1 false)
  %t2 = load i64, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v66, i64 8, i1 false)
  %t3 = load i64, ptr %m2, align 8
  %t4 = call i32 @"?ForEach@?$Impl@HU?$Meta@$$V@@NN@@QEBAHHUA3@@U?$R@N@@1@Z"(ptr %v67, i32 1, i32 %t1, i64 %t2, i64 %t3)
  %t5 = mul nsw i32 %t4, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 4, ptr %m3, align 4
  %t6 = load i32, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v66, i64 8, i1 false)
  %t7 = load i64, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %v66, i64 8, i1 false)
  %t8 = load i64, ptr %m5, align 8
  %t9 = call i32 @"?ForEach@?$Impl@HU?$Meta@$$V@@NN@@QEBAHHUA2@@U?$R@N@@1@Z"(ptr %v67, i32 3, i32 %t6, i64 %t7, i64 %t8)
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?ForEach@?$Impl@HU?$Meta@$$V@@NN@@QEBAHHUA3@@U?$R@N@@1@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2, i64 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [4 x i8], align 4
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  store i64 %a2, ptr %v69, align 8
  store i64 %a3, ptr %v70, align 8
  %t0 = load i32, ptr %v51, align 4
  %t1 = load i32, ptr %v52, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call double @"??A?$R@N@@QEBANH@Z"(ptr %v69, i32 0)
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 0, %t4
  %t6 = call double @"??A?$R@N@@QEBANH@Z"(ptr %v70, i32 0)
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  %t9 = add nsw i32 %t2, %t8
  ret i32 %t9
}

$"?ForEach@?$Impl@HU?$Meta@$$V@@NN@@QEBAHHUA3@@U?$R@N@@1@Z" = comdat any

define linkonce_odr dso_local i32 @"?ForEach@?$Impl@HU?$Meta@$$V@@NN@@QEBAHHUA2@@U?$R@N@@1@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2, i64 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v60 = alloca [4 x i8], align 4
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  store i64 %a2, ptr %v69, align 8
  store i64 %a3, ptr %v70, align 8
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = call double @"??A?$R@N@@QEBANH@Z"(ptr %v69, i32 1)
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 0, %t4
  %t6 = call double @"??A?$R@N@@QEBANH@Z"(ptr %v70, i32 1)
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  %t9 = add nsw i32 %t2, %t8
  ret i32 %t9
}

$"?ForEach@?$Impl@HU?$Meta@$$V@@NN@@QEBAHHUA2@@U?$R@N@@1@Z" = comdat any

define linkonce_odr dso_local double @"??A?$R@N@@QEBANH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load double, ptr %t5, align 8
  ret double %t6
}

$"??A?$R@N@@QEBANH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

