target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v38 = alloca [10 x i32], align 4
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca i32, align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [8 x i8], align 8
  %v43 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 40, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v38, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v38, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v38, i64 24
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v38, i64 28
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v38, i64 32
  store i32 9, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v38, i64 36
  store i32 10, ptr %t8, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 8, i1 false)
  store ptr %v38, ptr %v39, align 8
  call void @"??$skip@UName@@@?$Serializer@$01@@QEAAXXZ"(ptr %v39)
  call void @"??$load@UName@@@?$Serializer@$01@@QEAA?AUName@@XZ"(ptr %v39, ptr sret([4 x i8]) align 4 %m0)
  %t9 = load i32, ptr %m0, align 4
  store i32 %t9, ptr %v40, align 4
  call void @"??$skip@UText@@@?$Serializer@$01@@QEAAXXZ"(ptr %v39)
  call void @"??$load@UPair@@@?$Serializer@$01@@QEAA?AUPair@@XZ"(ptr %v39, ptr sret([8 x i8]) align 4 %v41)
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 8, i1 false)
  store ptr %v38, ptr %v42, align 8
  call void @"??$skip@UText@@@?$Serializer@$00@@QEAAXXZ"(ptr %v42)
  call void @"??$load@UName@@@?$Serializer@$00@@QEAA?AUName@@XZ"(ptr %v42, ptr sret([4 x i8]) align 4 %m1)
  %t10 = load i32, ptr %m1, align 4
  store i32 %t10, ptr %v43, align 4
  %t11 = load i32, ptr %v40, align 4
  %t12 = mul nsw i32 %t11, 100000
  %t13 = load i32, ptr %v41, align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v41, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v43, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local void @"??$skip@UName@@@?$Serializer@$01@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$load@UName@@@?$Serializer@$01@@QEAA?AUName@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  ret void
}

$"??$skip@UName@@@?$Serializer@$01@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$load@UName@@@?$Serializer@$01@@QEAA?AUName@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load i32, ptr %t1, align 4
  store i32 %t4, ptr %v35, align 4
  ret void
}

$"??$load@UName@@@?$Serializer@$01@@QEAA?AUName@@XZ" = comdat any

define linkonce_odr dso_local void @"??$skip@UText@@@?$Serializer@$01@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %t0, align 8
  ret void
}

$"??$skip@UText@@@?$Serializer@$01@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$load@UPair@@@?$Serializer@$01@@QEAA?AUPair@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$load@UName@@@?$Serializer@$01@@QEAA?AUName@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  store i32 %t1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??$load@UText@@@?$Serializer@$01@@QEAA?AUText@@XZ"(ptr %t3, ptr sret([4 x i8]) align 4 %m1)
  %t4 = load i32, ptr %m1, align 4
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$load@UPair@@@?$Serializer@$01@@QEAA?AUPair@@XZ" = comdat any

define linkonce_odr dso_local void @"??$skip@UText@@@?$Serializer@$00@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %t0, align 8
  ret void
}

$"??$skip@UText@@@?$Serializer@$00@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$load@UName@@@?$Serializer@$00@@QEAA?AUName@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load i32, ptr %t1, align 4
  store i32 %t4, ptr %v35, align 4
  ret void
}

$"??$load@UName@@@?$Serializer@$00@@QEAA?AUName@@XZ" = comdat any

define linkonce_odr dso_local void @"??$load@UText@@@?$Serializer@$01@@QEAA?AUText@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  store i32 %t3, ptr %v36, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store ptr %t8, ptr %t4, align 8
  ret void
}

$"??$load@UText@@@?$Serializer@$01@@QEAA?AUText@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

