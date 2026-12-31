target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v88 = alloca i32, align 4
  %v89 = alloca [52 x i8], align 4
  store i32 7, ptr %v88, align 4
  %t0 = sub nsw i32 0, 1
  store i32 %t0, ptr %m2, align 4
  call void @"??$make@HAEAH@@YA?AU?$Tup@HH@@$$QEAHAEAH@Z"(ptr sret([12 x i8]) align 4 %m1, ptr %m2, ptr %v88)
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$Arr@U?$Tup@HH@@@@QEAA@V?$initializer_list@U?$Tup@HH@@@std@@@Z"(ptr %v89, ptr %m3)
  %t4 = getelementptr inbounds i8, ptr %v89, i64 48
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 12
  %t9 = getelementptr inbounds i8, ptr %v89, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t6, %t12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 12
  %t16 = getelementptr inbounds i8, ptr %v89, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = sub nsw i32 %t13, %t17
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 12
  %t21 = getelementptr inbounds i8, ptr %v89, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t18, %t24
  ret i32 %t25
}

define linkonce_odr dso_local void @"??$make@HAEAH@@YA?AU?$Tup@HH@@$$QEAHAEAH@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  store ptr %a1, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = call ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %t0)
  %t2 = load ptr, ptr %v91, align 8
  %t3 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t2)
  call void @"??$impl@HH$$ZHAEAH@@YA?AU?$Tup@HH@@$$QEAHAEAH@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %t3, ptr %t1)
  ret void
}

$"??$make@HAEAH@@YA?AU?$Tup@HH@@$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@U?$Tup@HH@@@@QEAA@V?$initializer_list@U?$Tup@HH@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Tup@HH@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 12
  %t4 = call ptr @"??0?$Tup@HH@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 24
  %t6 = call ptr @"??0?$Tup@HH@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 36
  %t8 = call ptr @"??0?$Tup@HH@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 48
  store i32 0, ptr %t9, align 4
  %t10 = load ptr, ptr %v80, align 8
  %t11 = call ptr @"?begin@?$initializer_list@U?$Tup@HH@@@std@@QEBAPEBU?$Tup@HH@@XZ"(ptr %t10)
  store ptr %t11, ptr %v86, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %v86, align 8
  %t13 = load ptr, ptr %v80, align 8
  %t14 = call ptr @"?end@?$initializer_list@U?$Tup@HH@@@std@@QEBAPEBU?$Tup@HH@@XZ"(ptr %t13)
  %t15 = icmp ne ptr %t12, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v86, align 8
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 48
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %t19, align 4
  %t22 = sext i32 %t20 to i64
  %t23 = mul i64 %t22, 12
  %t24 = getelementptr inbounds i8, ptr %t17, i64 %t23
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t24, ptr align 4 %t16, i64 12, i1 false)
  br label %L3
L3:
  %t25 = load ptr, ptr %v86, align 8
  %t26 = mul i64 1, 12
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  store ptr %t27, ptr %v86, align 8
  br label %L1
L4:
  %t28 = load ptr, ptr %this.addr, align 8
  ret ptr %t28
}

$"??0?$Arr@U?$Tup@HH@@@@QEAA@V?$initializer_list@U?$Tup@HH@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  ret ptr %t0
}

$"??$fwd@AEAH@@YAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  ret ptr %t0
}

$"??$fwd@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$impl@HH$$ZHAEAH@@YA?AU?$Tup@HH@@$$QEAHAEAH@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  store ptr %a1, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = call ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %t0)
  %t2 = load ptr, ptr %v91, align 8
  %t3 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t2)
  %t4 = call ptr @"??$?0HAEAH@?$Tup@HH@@QEAA@$$QEAHAEAH@Z"(ptr %ret, ptr %t3, ptr %t1)
  ret void
}

$"??$impl@HH$$ZHAEAH@@YA?AU?$Tup@HH@@$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@HH@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Tup@HH@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Tup@HH@@@std@@QEBAPEBU?$Tup@HH@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Tup@HH@@@std@@QEBAPEBU?$Tup@HH@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Tup@HH@@@std@@QEBAPEBU?$Tup@HH@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@U?$Tup@HH@@@std@@QEBAPEBU?$Tup@HH@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0HAEAH@?$Tup@HH@@QEAA@$$QEAHAEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v55, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0HAEAH@?$Tup@HH@@QEAA@$$QEAHAEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

