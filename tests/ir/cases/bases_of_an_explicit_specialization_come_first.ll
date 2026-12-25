target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v96 = alloca [32 x i8], align 8
  %v97 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$Cmd@$0N@@@QEAA@UStr@@I@Z"(ptr %v96, i32 %t0, i32 3)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 9, ptr %m1, align 4
  %t2 = load i32, ptr %m1, align 4
  %t3 = call ptr @"??0?$Cmd@$0IAAAAABM@@@QEAA@UStr@@@Z"(ptr %v97, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %v96, i64 12
  %t5 = load i32, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v96, i64 16
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul i32 %t8, 100
  %t10 = add i32 %t5, %t9
  %t11 = getelementptr inbounds i8, ptr %v97, i64 12
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul i32 %t12, 7
  %t14 = add i32 %t10, %t13
  %t15 = load ptr, ptr %v97, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 1
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i64 %t17(ptr %v97)
  %t19 = trunc i64 %t18 to i32
  %t20 = add i32 %t14, %t19
  call void @"??1Base@@UEAA@XZ"(ptr %v97)
  %t21 = getelementptr inbounds i8, ptr %v97, i64 8
  call void @"??1Base@@UEAA@XZ"(ptr %v96)
  %t22 = getelementptr inbounds i8, ptr %v96, i64 8
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0?$Cmd@$0N@@@QEAA@UStr@@I@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 24, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = call ptr @"??$?0Udylib@MachO@@@?$IB@$0N@@@QEAA@$$QEAUdylib@MachO@@@Z"(ptr %t0, ptr %m0)
  store ptr @"??_7?$Cmd@$0N@@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  %t6 = call ptr @"??$fwd@UStr@@@@YA$$QEAUStr@@AEAU0@@Z"(ptr %v86)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t6, i64 4, i1 false)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  %t9 = call i64 @"?size@Str@@QEBA_KXZ"(ptr %t8)
  %t10 = sext i32 1 to i64
  %t11 = add i64 %t9, %t10
  %t12 = sext i32 3 to i64
  %t13 = add i64 %t11, %t12
  %t14 = xor i32 3, -1
  %t15 = sext i32 %t14 to i64
  %t16 = and i64 %t13, %t15
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 12
  %t19 = load i32, ptr %t18, align 4
  %t20 = zext i32 %t19 to i64
  %t21 = add i64 %t20, %t16
  %t22 = trunc i64 %t21 to i32
  store i32 %t22, ptr %t18, align 4
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??0?$Cmd@$0N@@@QEAA@UStr@@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Cmd@$0IAAAAABM@@@QEAA@UStr@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v92 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 12, ptr %m0, align 4
  %t1 = call ptr @"??$?0I@?$IB@$0IAAAAABM@@@QEAA@$$QEAI@Z"(ptr %t0, ptr %m0)
  store ptr @"??_7?$Cmd@$0IAAAAABM@@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = call ptr @"??$fwd@UStr@@@@YA$$QEAUStr@@AEAU0@@Z"(ptr %v92)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 4, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 24
  %t7 = call i64 @"?size@Str@@QEBA_KXZ"(ptr %t6)
  %t8 = sext i32 1 to i64
  %t9 = add i64 %t7, %t8
  %t10 = sext i32 3 to i64
  %t11 = add i64 %t9, %t10
  %t12 = xor i32 3, -1
  %t13 = sext i32 %t12 to i64
  %t14 = and i64 %t11, %t13
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 12
  %t17 = load i32, ptr %t16, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = add i64 %t18, %t14
  %t20 = trunc i64 %t19 to i32
  store i32 %t20, ptr %t16, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Cmd@$0IAAAAABM@@@QEAA@UStr@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0Udylib@MachO@@@?$IB@$0N@@@QEAA@$$QEAUdylib@MachO@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  store i32 13, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = trunc i64 16 to i32
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v99, align 8
  %t6 = call ptr @"??$fwd@Udylib@MachO@@@@YA$$QEAUdylib@MachO@@AEAU01@@Z"(ptr %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %t6, i64 8, i1 false)
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  store ptr @"??_7?$IB@$0N@@@6B@", ptr %t0, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0Udylib@MachO@@@?$IB@$0N@@@QEAA@$$QEAUdylib@MachO@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@UStr@@@@YA$$QEAUStr@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$fwd@UStr@@@@YA$$QEAUStr@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@Str@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  ret i64 %t2
}

$"?size@Str@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0I@?$IB@$0IAAAAABM@@@QEAA@$$QEAI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 2147483676, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = trunc i64 12 to i32
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v99, align 8
  %t6 = call ptr @"??$fwd@I@@YA$$QEAIAEAI@Z"(ptr %t5)
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  store ptr @"??_7?$IB@$0IAAAAABM@@@6B@", ptr %t0, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0I@?$IB@$0IAAAAABM@@@QEAA@$$QEAI@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@Udylib@MachO@@@@YA$$QEAUdylib@MachO@@AEAU01@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$fwd@Udylib@MachO@@@@YA$$QEAUdylib@MachO@@AEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@I@@YA$$QEAIAEAI@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$fwd@I@@YA$$QEAIAEAI@Z" = comdat any

@"??_7?$Cmd@$0N@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$Cmd@$0N@@@UEAAPEAXI@Z", ptr @"?size@?$IB@$0N@@@UEBA_KXZ"], comdat, align 8

$"??_7?$Cmd@$0N@@@6B@" = comdat any

@"??_7?$Cmd@$0IAAAAABM@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$Cmd@$0IAAAAABM@@@UEAAPEAXI@Z", ptr @"?size@?$IB@$0IAAAAABM@@@UEBA_KXZ"], comdat, align 8

$"??_7?$Cmd@$0IAAAAABM@@@6B@" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7?$IB@$0N@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$IB@$0N@@@UEAAPEAXI@Z", ptr @"?size@?$IB@$0N@@@UEBA_KXZ"], comdat, align 8

$"??_7?$IB@$0N@@@6B@" = comdat any

@"??_7?$IB@$0IAAAAABM@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$IB@$0IAAAAABM@@@UEAAPEAXI@Z", ptr @"?size@?$IB@$0IAAAAABM@@@UEBA_KXZ"], comdat, align 8

$"??_7?$IB@$0IAAAAABM@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Cmd@$0N@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Cmd@$0N@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Cmd@$0IAAAAABM@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Cmd@$0IAAAAABM@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$IB@$0N@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$IB@$0N@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$IB@$0IAAAAABM@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$IB@$0IAAAAABM@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$IB@$0N@@@UEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i32 %t2 to i64
  ret i64 %t3
}

$"?size@?$IB@$0N@@@UEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$IB@$0IAAAAABM@@@UEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i32 %t2 to i64
  ret i64 %t3
}

$"?size@?$IB@$0IAAAAABM@@@UEBA_KXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

