target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2V12@B" = comdat any

@"?less@partial_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2V12@B" = comdat any

@"?equivalent@partial_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2V12@B" = comdat any

@"?greater@partial_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2V12@B" = comdat any

@"?unordered@partial_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\81", comdat, align 1

$"?less@strong_ordering@std@@2V12@B" = comdat any

@"?less@strong_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2V12@B" = comdat any

@"?equal@strong_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2V12@B" = comdat any

@"?equivalent@strong_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2V12@B" = comdat any

@"?greater@strong_ordering@std@@2V12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?minus_one@@3Usigned128@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?minus_one@@3Usigned128@@B", i8 0, i64 16, i1 false)
  %t0 = xor i64 0, -1
  store i64 %t0, ptr @"?minus_one@@3Usigned128@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?minus_one@@3Usigned128@@B", i64 8
  %t2 = sub nsw i32 0, 1
  %t3 = sext i32 %t2 to i64
  store i64 %t3, ptr %t1, align 8
  ret void
}

@"?minus_one@@3Usigned128@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?zero@@3Usigned128@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?zero@@3Usigned128@@B", i8 0, i64 16, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"?zero@@3Usigned128@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?zero@@3Usigned128@@B", i64 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  ret void
}

@"?zero@@3Usigned128@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %v111 = alloca [2 x i32], align 4
  %v112 = alloca [8 x i8], align 8
  %v113 = alloca [8 x i8], align 8
  %v114 = alloca [8 x i8], align 8
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca [4 x i8], align 4
  %v117 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v111, i8 0, i64 8, i1 false)
  store i32 5, ptr %v111, align 4
  %t0 = getelementptr inbounds i8, ptr %v111, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v111, i64 %t2
  %t4 = call ptr @"??0?$holder@PEAH@@QEAA@PEAH@Z"(ptr %v112, ptr %t3)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v111, i64 %t6
  %t8 = call ptr @"??0?$holder@PEAH@@QEAA@PEAH@Z"(ptr %v113, ptr %t7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v114, ptr align 8 %v112, i64 8, i1 false)
  %t9 = call ptr @"??0maybe@@QEAA@XZ"(ptr %v115)
  %t10 = call ptr @"??0maybe@@QEAA@H@Z"(ptr %m0, i32 7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v115, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v116, i8 0, i64 4, i1 false)
  store i32 4, ptr %v116, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v117, i8 0, i64 4, i1 false)
  store i32 4, ptr %v117, align 4
  %t11 = load ptr, ptr %v112, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v113, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v114, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t16, %t19
  %t21 = load i32, ptr %v115, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t20, %t22
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v117, i64 4, i1 false)
  %t24 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v116, i64 4, i1 false)
  %t25 = load i32, ptr %m2, align 4
  %t26 = call zeroext i1 @"??8@YA_NUby_value@@0@Z"(i32 %t25, i32 %t24)
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 10000
  %t29 = add nsw i32 %t23, %t28
  call void @"??__M@YA?AVstrong_ordering@std@@AEBUsigned128@@0@Z"(ptr sret([1 x i8]) align 1 %m3, ptr @"?minus_one@@3Usigned128@@B", ptr @"?zero@@3Usigned128@@B")
  %t31 = load i8, ptr %m3, align 1
  %t30 = icmp eq i8 %t31, -1
  %t32 = zext i1 %t30 to i32
  %t33 = mul nsw i32 %t32, 100000
  %t34 = add nsw i32 %t29, %t33
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0?$holder@PEAH@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v66, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$holder@PEAH@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0maybe@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0maybe@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0maybe@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v85, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0maybe@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NUby_value@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v98, align 4
  store i32 %a1, ptr %v99, align 4
  %t0 = load i32, ptr %v98, align 4
  %t1 = load i32, ptr %v99, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L2, label %L1
L2:
  ret i1 true
L1:
  ret i1 false
}

$"??8@YA_NUby_value@@0@Z" = comdat any

define linkonce_odr dso_local void @"??__M@YA?AVstrong_ordering@std@@AEBUsigned128@@0@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v80 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v77, align 8
  store ptr %a1, ptr %v78, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = load ptr, ptr %v78, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = icmp slt i64 %t2, %t5
  %t7 = icmp sgt i64 %t2, %t5
  %t8 = zext i1 %t6 to i8
  %t9 = zext i1 %t7 to i8
  %t10 = sub i8 %t9, %t8
  store i8 %t10, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v80, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"?equal@strong_ordering@std@@2V12@B", i64 1, i1 false)
  %t11 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v80, i64 1, i1 false)
  %t12 = load i8, ptr %m2, align 1
  %t13 = call zeroext i1 @"??8std@@YA_NVstrong_ordering@0@0@Z"(i8 %t12, i8 %t11)
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = load ptr, ptr %v77, align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = load ptr, ptr %v78, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = icmp ult i64 %t15, %t17
  %t19 = icmp ugt i64 %t15, %t17
  %t20 = zext i1 %t18 to i8
  %t21 = zext i1 %t19 to i8
  %t22 = sub i8 %t21, %t20
  store i8 %t22, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v80, ptr align 1 %m3, i64 1, i1 false)
  br label %L2
L2:
  ret void
}

$"??__M@YA?AVstrong_ordering@std@@AEBUsigned128@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8std@@YA_NVstrong_ordering@0@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v48 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v48, align 1
  store i8 %a1, ptr %v49, align 1
  %t0 = load i8, ptr %v48, align 1
  %t1 = load i8, ptr %v49, align 1
  %t2 = icmp eq i8 %t0, %t1
  br i1 %t2, label %L2, label %L1
L2:
  ret i1 true
L1:
  ret i1 false
}

$"??8std@@YA_NVstrong_ordering@0@0@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

