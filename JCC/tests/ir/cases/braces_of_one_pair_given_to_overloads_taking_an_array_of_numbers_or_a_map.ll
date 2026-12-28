target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [36 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v76 = alloca [40 x i8], align 8
  %v77 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$TArr@_J@@QEAA@XZ"(ptr %v76)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %v76, i64 %t2
  %t4 = sext i32 1 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v76, i64 %t6
  %t8 = sext i32 2 to i64
  store i64 %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %v76, i64 32
  store i32 2, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 3, ptr %m3, align 4
  %t10 = call ptr @"??0?$TView@_J@@QEAA@AEBU?$TArr@_J@@@Z"(ptr %m4, ptr %v76)
  %t11 = call ptr @"??0?$TPairInit@UFDomain@@U?$TView@_J@@@@QEAA@AEBUFDomain@@AEBU?$TView@_J@@@Z"(ptr %m2, ptr %m3, ptr %m4)
  store ptr %m2, ptr %m1, align 8
  %t12 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m1, i64 16, i1 false)
  %t13 = call ptr @"??0?$TMap@UFDomain@@U?$TView@_J@@@@QEAA@V?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@@Z"(ptr %m0, ptr %m5)
  %t14 = call i32 @"?Flatten@FMeta@@QEAAHAEBU?$TMap@UFDomain@@U?$TView@_J@@@@@Z"(ptr %v77, ptr %m0)
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0?$TArr@_J@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TArr@_J@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TView@_J@@QEAA@AEBU?$TArr@_J@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v46, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 32
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$TView@_J@@QEAA@AEBU?$TArr@_J@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TPairInit@UFDomain@@U?$TView@_J@@@@QEAA@AEBUFDomain@@AEBU?$TView@_J@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v56, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 16, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TPairInit@UFDomain@@U?$TView@_J@@@@QEAA@AEBUFDomain@@AEBU?$TView@_J@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TMap@UFDomain@@U?$TView@_J@@@@QEAA@V?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load ptr, ptr %v66, align 8
  %t4 = call i64 @"?size@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %t2, align 4
  store i32 0, ptr %v68, align 4
  br label %L1
L1:
  %t6 = load i32, ptr %v68, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 32
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp slt i32 %t6, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %v66, align 8
  %t12 = call ptr @"?begin@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBAPEBU?$TPairInit@UFDomain@@U?$TView@_J@@@@XZ"(ptr %t11)
  %t13 = load i32, ptr %v68, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 24
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = load i32, ptr %v68, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t21, ptr align 4 %t16, i64 4, i1 false)
  %t22 = load ptr, ptr %v66, align 8
  %t23 = call ptr @"?begin@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBAPEBU?$TPairInit@UFDomain@@U?$TView@_J@@@@XZ"(ptr %t22)
  %t24 = load i32, ptr %v68, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = mul i64 %t25, 24
  %t27 = getelementptr inbounds i8, ptr %t23, i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = load ptr, ptr %this.addr, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 16
  %t33 = load i32, ptr %v68, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t32, i64 %t35
  store i32 %t30, ptr %t36, align 4
  br label %L3
L3:
  %t37 = load i32, ptr %v68, align 4
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %v68, align 4
  br label %L1
L4:
  %t39 = load ptr, ptr %this.addr, align 8
  ret ptr %t39
}

$"??0?$TMap@UFDomain@@U?$TView@_J@@@@QEAA@V?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Flatten@FMeta@@QEAAHAEBU?$TMap@UFDomain@@U?$TView@_J@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 100, %t5
  %t7 = load ptr, ptr %v73, align 8
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

$"?Flatten@FMeta@@QEAAHAEBU?$TMap@UFDomain@@U?$TView@_J@@@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBAPEBU?$TPairInit@UFDomain@@U?$TView@_J@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$TPairInit@UFDomain@@U?$TView@_J@@@@@std@@QEBAPEBU?$TPairInit@UFDomain@@U?$TView@_J@@@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

