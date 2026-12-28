target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr @"??_7Provider@@6B@", ptr %v64, align 8
  store ptr @"??_7ProviderET@@6B@", ptr %v64, align 8
  store ptr @"??_7Real@@6B@", ptr %v64, align 8
  %t0 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 0, ptr %t0, align 4
  store ptr %v64, ptr %v65, align 8
  store i32 0, ptr %v66, align 4
  %t1 = load ptr, ptr %v65, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 5
  %t4 = load ptr, ptr %t3, align 8
  call void %t4(ptr %t1, ptr %m1, ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %v64, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t6, 30
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i32, ptr %v66, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v66, align 4
  br label %L2
L2:
  %t10 = load ptr, ptr %v65, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds ptr, ptr %t11, i64 6
  %t13 = load ptr, ptr %t12, align 8
  call void %t13(ptr %t10, ptr %m3, ptr %m2, i32 2)
  %t14 = getelementptr inbounds i8, ptr %v64, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp eq i32 %t15, 22
  br i1 %t16, label %L3, label %L4
L3:
  %t17 = load i32, ptr %v66, align 4
  %t18 = add nsw i32 %t17, 2
  store i32 %t18, ptr %v66, align 4
  br label %L4
L4:
  %t19 = load ptr, ptr %v65, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 1
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call zeroext i1 %t22(ptr %t19, ptr %m4)
  %t24 = getelementptr inbounds i8, ptr %v64, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp eq i32 %t25, 11
  br i1 %t26, label %L5, label %L6
L5:
  %t27 = load i32, ptr %v66, align 4
  %t28 = add nsw i32 %t27, 4
  store i32 %t28, ptr %v66, align 4
  br label %L6
L6:
  %t29 = load ptr, ptr %v65, align 8
  %t30 = load ptr, ptr %t29, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 7
  %t32 = load ptr, ptr %t31, align 8
  call void %t32(ptr %t29)
  %t33 = getelementptr inbounds i8, ptr %v64, i64 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp eq i32 %t34, 9
  br i1 %t35, label %L7, label %L8
L7:
  %t36 = load i32, ptr %v66, align 4
  %t37 = add nsw i32 %t36, 8
  store i32 %t37, ptr %v66, align 4
  br label %L8
L8:
  %t38 = load i32, ptr %v66, align 4
  call void @"??1Provider@@UEAA@XZ"(ptr %v64)
  ret i32 %t38
}

define linkonce_odr dso_local void @"??1Provider@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Provider@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Provider@@UEAA@XZ" = comdat any

@"??_7Provider@@6B@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"??_GProvider@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"?RecordEvent@Provider@@UEAAXAEBUName@@AEBUAttrs@@H@Z", ptr @"_purecall"], comdat, align 8

$"??_7Provider@@6B@" = comdat any

@"??_7ProviderET@@6B@" = linkonce_odr dso_local unnamed_addr constant [9 x ptr] [ptr @"??_GProviderET@@UEAAPEAXI@Z", ptr @"?StartSession@ProviderET@@UEAA_NAEBUAttrs@@@Z", ptr @"?RecordEvent@Provider@@UEAAXAEBUName@@AEBUAttrs@@H@Z", ptr @"?RecordEvent@ProviderET@@UEAAXAEBUName@@AEBUAttrs@@@Z", ptr @"_purecall", ptr @"_purecall", ptr @"_purecall", ptr @"_purecall", ptr @"?Mode2@ProviderET@@UEAAHXZ"], comdat, align 8

$"??_7ProviderET@@6B@" = comdat any

@"??_7Real@@6B@" = linkonce_odr dso_local unnamed_addr constant [9 x ptr] [ptr @"??_GReal@@UEAAPEAXI@Z", ptr @"?StartSession@ProviderET@@UEAA_NAEBUAttrs@@@Z", ptr @"?RecordEvent@Provider@@UEAAXAEBUName@@AEBUAttrs@@H@Z", ptr @"?RecordEvent@ProviderET@@UEAAXAEBUName@@AEBUAttrs@@@Z", ptr @"?StartSession@Real@@UEAA_NHAEBUAttrs@@@Z", ptr @"?RecordEvent@Real@@UEAAX$$QEAUName@@AEBUAttrs@@@Z", ptr @"?RecordEvent@Real@@UEAAX$$QEAUName@@AEBUAttrs@@H@Z", ptr @"?Flush@Real@@UEAAXXZ", ptr @"?Mode2@ProviderET@@UEAAHXZ"], comdat, align 8

$"??_7Real@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GProvider@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Provider@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GProvider@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GProviderET@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Provider@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GProviderET@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GReal@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Provider@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GReal@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?RecordEvent@Provider@@UEAAXAEBUName@@AEBUAttrs@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store i32 %a2, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 3
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %t0, ptr %m1, ptr %m0)
  ret void
}

$"?RecordEvent@Provider@@UEAAXAEBUName@@AEBUAttrs@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?StartSession@ProviderET@@UEAA_NAEBUAttrs@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 4
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call zeroext i1 %t4(ptr %t0, i32 1, ptr %t1)
  ret i1 %t5
}

$"?StartSession@ProviderET@@UEAA_NAEBUAttrs@@@Z" = comdat any

define linkonce_odr dso_local void @"?RecordEvent@ProviderET@@UEAAXAEBUName@@AEBUAttrs@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 6
  %t4 = load ptr, ptr %t3, align 8
  call void %t4(ptr %t0, ptr %m0, ptr %t1, i32 1)
  ret void
}

$"?RecordEvent@ProviderET@@UEAAXAEBUName@@AEBUAttrs@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Mode2@ProviderET@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?Mode2@ProviderET@@UEAAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?StartSession@Real@@UEAA_NHAEBUAttrs@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store ptr %a1, ptr %v54, align 8
  %t0 = load i32, ptr %v53, align 4
  %t1 = add nsw i32 10, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 %t1, ptr %t3, align 4
  ret i1 true
}

$"?StartSession@Real@@UEAA_NHAEBUAttrs@@@Z" = comdat any

define linkonce_odr dso_local void @"?RecordEvent@Real@@UEAAX$$QEAUName@@AEBUAttrs@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 30, ptr %t1, align 4
  ret void
}

$"?RecordEvent@Real@@UEAAX$$QEAUName@@AEBUAttrs@@@Z" = comdat any

define linkonce_odr dso_local void @"?RecordEvent@Real@@UEAAX$$QEAUName@@AEBUAttrs@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store i32 %a2, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = add nsw i32 20, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?RecordEvent@Real@@UEAAX$$QEAUName@@AEBUAttrs@@H@Z" = comdat any

define linkonce_odr dso_local void @"?Flush@Real@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 9, ptr %t1, align 4
  ret void
}

$"?Flush@Real@@UEAAXXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

