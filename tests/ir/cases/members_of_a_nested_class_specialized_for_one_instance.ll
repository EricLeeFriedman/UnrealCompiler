target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHPEBUMD@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v59 = alloca ptr, align 8
  %v61 = alloca [8 x i8], align 8
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call ptr @"??0?$CS@UMD@@PEBH@@QEAA@PEBUMD@@@Z"(ptr %v61, ptr %t0)
  store i32 0, ptr %v62, align 4
  call void @"?begin@?$CS@UMD@@PEBH@@QEBA?AUIt@1@XZ"(ptr %v61, ptr sret([16 x i8]) align 8 %m0)
  call void @"?end@?$CS@UMD@@PEBH@@QEBA?AUIt@1@XZ"(ptr %v61, ptr sret([16 x i8]) align 8 %m1)
  br label %L1
L1:
  %t2 = call zeroext i1 @"??9It@?$CS@UMD@@PEBH@@QEAA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call i32 @"??DIt@?$CS@UMD@@PEBH@@QEAAHXZ"(ptr %m0)
  store i32 %t3, ptr %v63, align 4
  %t4 = load i32, ptr %v63, align 4
  %t5 = load i32, ptr %v62, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v62, align 4
  br label %L3
L3:
  call void @"??EIt@?$CS@UMD@@PEBH@@QEAAXXZ"(ptr %m0)
  br label %L1
L4:
  %t7 = load i32, ptr %v62, align 4
  ret i32 %t7
}

define dso_local ptr @"??0It@?$CS@UMD@@PEBH@@QEAA@PEBUMD@@_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v65, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v64, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = load i8, ptr %v65, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %v64, align 8
  %t8 = sext i32 3 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  br label %L3
L2:
  %t11 = load ptr, ptr %v64, align 8
  br label %L3
L3:
  %t12 = phi ptr [ %t10, %L1 ], [ %t11, %L2 ]
  store ptr %t12, ptr %t4, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

define dso_local i32 @"??DIt@?$CS@UMD@@PEBH@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v69 = alloca [12 x i8], align 4
  %v70 = alloca [2 x i32], align 4
  %v71 = alloca [16 x i8], align 8
  %v72 = alloca [8 x i8], align 8
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 12, i1 false)
  store i32 1, ptr %v69, align 4
  %t0 = getelementptr inbounds i8, ptr %v69, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v69, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  store i32 5, ptr %v70, align 4
  %t2 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 6, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 16, i1 false)
  store ptr %v70, ptr %v71, align 8
  %t3 = getelementptr inbounds i8, ptr %v71, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = call ptr @"??0?$CS@UMI@@PEAH@@QEAA@PEBUMI@@@Z"(ptr %v72, ptr %v71)
  store i32 0, ptr %v73, align 4
  call void @"?begin@?$CS@UMI@@PEAH@@QEBA?AUIt@1@XZ"(ptr %v72, ptr sret([16 x i8]) align 8 %m0)
  call void @"?end@?$CS@UMI@@PEAH@@QEBA?AUIt@1@XZ"(ptr %v72, ptr sret([16 x i8]) align 8 %m1)
  br label %L1
L1:
  %t5 = call zeroext i1 @"??9It@?$CS@UMI@@PEAH@@QEAA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call i32 @"??DIt@?$CS@UMI@@PEAH@@QEAAHXZ"(ptr %m0)
  store i32 %t6, ptr %v74, align 4
  %t7 = load i32, ptr %v74, align 4
  %t8 = load i32, ptr %v73, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v73, align 4
  br label %L3
L3:
  call void @"??EIt@?$CS@UMI@@PEAH@@QEAAXXZ"(ptr %m0)
  br label %L1
L4:
  %t10 = call i32 @"?sum@@YAHPEBUMD@@@Z"(ptr %v69)
  %t11 = load i32, ptr %v73, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0?$CS@UMD@@PEBH@@QEAA@PEBUMD@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$CS@UMD@@PEBH@@QEAA@PEBUMD@@@Z" = comdat any

define linkonce_odr dso_local void @"?begin@?$CS@UMD@@PEBH@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @"??0It@?$CS@UMD@@PEBH@@QEAA@PEBUMD@@_N@Z"(ptr %ret, ptr %t1, i1 zeroext false)
  ret void
}

$"?begin@?$CS@UMD@@PEBH@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$CS@UMD@@PEBH@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @"??0It@?$CS@UMD@@PEBH@@QEAA@PEBUMD@@_N@Z"(ptr %ret, ptr %t1, i1 zeroext true)
  ret void
}

$"?end@?$CS@UMD@@PEBH@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@?$CS@UMD@@PEBH@@QEAA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v39, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t2, %t5
  ret i1 %t6
}

$"??9It@?$CS@UMD@@PEBH@@QEAA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"??EIt@?$CS@UMD@@PEBH@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = mul i64 1, 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  store ptr %t4, ptr %t1, align 8
  ret void
}

$"??EIt@?$CS@UMD@@PEBH@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$CS@UMI@@PEAH@@QEAA@PEBUMI@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$CS@UMI@@PEAH@@QEAA@PEBUMI@@@Z" = comdat any

define linkonce_odr dso_local void @"?begin@?$CS@UMI@@PEAH@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @"??0It@?$CS@UMI@@PEAH@@QEAA@PEBUMI@@_N@Z"(ptr %ret, ptr %t1, i1 zeroext false)
  ret void
}

$"?begin@?$CS@UMI@@PEAH@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$CS@UMI@@PEAH@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @"??0It@?$CS@UMI@@PEAH@@QEAA@PEBUMI@@_N@Z"(ptr %ret, ptr %t1, i1 zeroext true)
  ret void
}

$"?end@?$CS@UMI@@PEAH@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@?$CS@UMI@@PEAH@@QEAA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v39, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t2, %t5
  ret i1 %t6
}

$"??9It@?$CS@UMI@@PEAH@@QEAA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DIt@?$CS@UMI@@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??DIt@?$CS@UMI@@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??EIt@?$CS@UMI@@PEAH@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = mul i64 1, 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  store ptr %t4, ptr %t1, align 8
  ret void
}

$"??EIt@?$CS@UMI@@PEAH@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0It@?$CS@UMI@@PEAH@@QEAA@PEBUMI@@_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v47, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v46, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %v46, align 8
  %t5 = icmp ne ptr %t4, null
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr null, ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
L2:
  %t10 = load i8, ptr %v47, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = load ptr, ptr %v46, align 8
  %t13 = call ptr @"?end@IN@@QEBAPEAHXZ"(ptr %t12)
  br label %L5
L4:
  %t14 = load ptr, ptr %v46, align 8
  %t15 = call ptr @"?begin@IN@@QEBAPEAHXZ"(ptr %t14)
  br label %L5
L5:
  %t16 = phi ptr [ %t13, %L3 ], [ %t15, %L4 ]
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  store ptr %t16, ptr %t18, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0It@?$CS@UMI@@PEAH@@QEAA@PEBUMI@@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@IN@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  ret ptr %t7
}

$"?end@IN@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@IN@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@IN@@QEBAPEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

