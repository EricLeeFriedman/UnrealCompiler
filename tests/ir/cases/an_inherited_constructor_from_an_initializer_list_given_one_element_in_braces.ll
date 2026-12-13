target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?create@@YAHAEBUView@@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 7
  ret i32 %t4
}

define dso_local i32 @"?create@@YAHAEBUBitSet@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 9
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [40 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca ptr, align 8
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca ptr, align 8
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [40 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 4, ptr %v77, align 4
  store ptr %v77, ptr %v78, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 4, i1 false)
  store i32 2, ptr %v79, align 4
  store ptr %v79, ptr %v80, align 8
  %t0 = load ptr, ptr %v78, align 8
  store ptr %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load ptr, ptr %v78, align 8
  store ptr %t2, ptr %t1, align 8
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0?$Array@PEBUMaterial@@@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z"(ptr %v82, ptr %m2)
  %t5 = load ptr, ptr %v80, align 8
  %t6 = load ptr, ptr %v78, align 8
  store ptr %t6, ptr %m5, align 8
  store ptr %m5, ptr %m4, align 8
  %t7 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 1, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t8 = call ptr @"??0?$Array@PEBUMaterial@@@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z"(ptr %m3, ptr %m6)
  %t9 = sub nsw i32 0, 1
  %t10 = call i32 @"?Add@Builder@@QEAAHPEBUMesh@@AEBVMaterialArray@@H@Z"(ptr %v81, ptr %t5, ptr %m3, i32 %t9)
  %t11 = call i32 @"?Num@?$Array@PEBUMaterial@@@@QEBAHXZ"(ptr %v82)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr %v78, align 8
  store ptr %t14, ptr %m9, align 8
  store ptr %m9, ptr %m8, align 8
  %t15 = getelementptr inbounds i8, ptr %m8, i64 8
  store i64 1, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m8, i64 16, i1 false)
  %t16 = call ptr @"??0View@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z"(ptr %m7, ptr %m10)
  %t17 = call i32 @"?create@@YAHAEBUView@@@Z"(ptr %m7)
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0?$Array@PEBUMaterial@@@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v43 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %v43, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %v43, align 8
  %t5 = load ptr, ptr %v40, align 8
  %t6 = call i64 @"?size@?$initializer_list@PEBUMaterial@@@std@@QEBA_KXZ"(ptr %t5)
  %t7 = icmp ult i64 %t4, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %v40, align 8
  %t9 = call ptr @"?begin@?$initializer_list@PEBUMaterial@@@std@@QEBAPEBQEBUMaterial@@XZ"(ptr %t8)
  %t10 = load i64, ptr %v43, align 8
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 32
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %t16, align 4
  %t19 = sext i32 %t17 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t14, i64 %t20
  store ptr %t13, ptr %t21, align 8
  br label %L3
L3:
  %t22 = load i64, ptr %v43, align 8
  %t23 = add i64 %t22, 1
  store i64 %t23, ptr %v43, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0?$Array@PEBUMaterial@@@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Add@Builder@@QEAAHPEBUMesh@@AEBVMaterialArray@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  store i32 %a2, ptr %v51, align 4
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call i32 @"?Num@?$Array@PEBUMaterial@@@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v50, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t2, %t8
  %t10 = load i32, ptr %v51, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

$"?Add@Builder@@QEAAHPEBUMesh@@AEBVMaterialArray@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Array@PEBUMaterial@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@?$Array@PEBUMaterial@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v70, align 8
  %t3 = call ptr @"?begin@?$initializer_list@PEBUMaterial@@@std@@QEBAPEBQEBUMaterial@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v70, align 8
  %t6 = call i64 @"?size@?$initializer_list@PEBUMaterial@@@std@@QEBA_KXZ"(ptr %t5)
  store i64 %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0View@@QEAA@V?$initializer_list@PEBUMaterial@@@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEBUMaterial@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@PEBUMaterial@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBUMaterial@@@std@@QEBAPEBQEBUMaterial@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBUMaterial@@@std@@QEBAPEBQEBUMaterial@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

