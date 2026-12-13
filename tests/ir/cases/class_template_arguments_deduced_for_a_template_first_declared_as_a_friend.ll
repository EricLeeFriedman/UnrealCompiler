target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hp@@3PEAV?$Holder@H@@EA" = dso_local global ptr null, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v77 = alloca [24 x i8], align 8
  store i32 7, ptr %m0, align 4
  %t0 = call ptr @"??0?$Ext@H@@QEAA@AEBHPEBDW4EFlags@@@Z"(ptr %v77, ptr %m0, ptr @.str.0, i32 0)
  %t1 = call i32 @"??$make@H@@YAHPEAU?$Ext@H@@@Z"(ptr %v77)
  call void @"??1IVar@@UEAA@XZ"(ptr %v77)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Ext@H@@QEAA@AEBHPEBDW4EFlags@@@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  store i32 %a2, ptr %v42, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load i32, ptr %v42, align 4
  %t3 = call ptr @"??0VBase@@QEAA@PEBDW4EFlags@@@Z"(ptr %t0, ptr %t1, i32 %t2)
  store ptr @"??_7?$Ext@H@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load ptr, ptr %v40, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Ext@H@@QEAA@AEBHPEBDW4EFlags@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make@H@@YAHPEAU?$Ext@H@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v71 = alloca ptr, align 8
  %v74 = alloca [8 x i8], align 8
  %v75 = alloca i32, align 4
  store ptr %a0, ptr %v71, align 8
  %t0 = call ptr @"??0?$SP@UIVar@@@@QEAA@XZ"(ptr %v74)
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t2 = load ptr, ptr %v71, align 8
  %t3 = call i32 @"?GetDef@?$Ext@H@@QEAAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %v71, align 8
  %t5 = call i32 @"?GetFlags@?$Ext@H@@QEBAHXZ"(ptr %t4)
  %t6 = xor i32 6, -1
  %t7 = and i32 %t5, %t6
  %t8 = load ptr, ptr %v71, align 8
  %t9 = call ptr @"??0?$Var@H@@QEAA@HPEBDW4EFlags@@PEAUIVar@@@Z"(ptr %t1, i32 %t3, ptr @.str.1, i32 %t7, ptr %t8)
  %t10 = call ptr @"??$?0V?$Var@H@@@?$SP@UIVar@@@@QEAA@PEAV?$Var@H@@@Z"(ptr %m0, ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 %m0, i64 8, i1 false)
  %t11 = load ptr, ptr %v74, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds ptr, ptr %t12, i64 1
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 %t14(ptr %t11)
  store i32 %t15, ptr %v75, align 4
  %t16 = load ptr, ptr %v74, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L1, label %L2
L1:
  %t18 = load ptr, ptr %t16, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 0
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call ptr %t20(ptr %t16, i32 1)
  br label %L2
L2:
  %t22 = load i32, ptr %v75, align 4
  ret i32 %t22
}

$"??$make@H@@YAHPEAU?$Ext@H@@@Z" = comdat any

define linkonce_odr dso_local void @"??1IVar@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7IVar@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1IVar@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0VBase@@QEAA@PEBDW4EFlags@@@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7IVar@@6B@", ptr %t0, align 8
  store ptr @"??_7VBase@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v32, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0VBase@@QEAA@PEBDW4EFlags@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$SP@UIVar@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$SP@UIVar@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?GetDef@?$Ext@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?GetDef@?$Ext@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?GetFlags@?$Ext@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?GetFlags@?$Ext@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Var@H@@QEAA@HPEBDW4EFlags@@PEAUIVar@@@Z"(ptr %this, i32 %a0, ptr %a1, i32 %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store ptr %a1, ptr %v54, align 8
  store i32 %a2, ptr %v55, align 4
  store ptr %a3, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i32, ptr %v55, align 4
  %t3 = call ptr @"??0?$Ext@H@@QEAA@AEBHPEBDW4EFlags@@@Z"(ptr %t0, ptr %v53, ptr %t1, i32 %t2)
  store ptr @"??_7?$Var@H@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  %t6 = load i32, ptr %v53, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Var@H@@QEAA@HPEBDW4EFlags@@PEAUIVar@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V?$Var@H@@@?$SP@UIVar@@@@QEAA@PEAV?$Var@H@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??$?0V?$Var@H@@@?$SP@UIVar@@@@QEAA@PEAV?$Var@H@@@Z" = comdat any

@"??_7?$Ext@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$Ext@H@@UEAAPEAXI@Z", ptr @"?get@?$Ext@H@@UEAAHXZ"], comdat, align 8

$"??_7?$Ext@H@@6B@" = comdat any

@"??_7IVar@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GIVar@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7IVar@@6B@" = comdat any

@"??_7VBase@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GVBase@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7VBase@@6B@" = comdat any

@"??_7?$Var@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$Var@H@@UEAAPEAXI@Z", ptr @"?get@?$Var@H@@UEAAHXZ"], comdat, align 8

$"??_7?$Var@H@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Ext@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IVar@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Ext@H@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GIVar@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IVar@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GIVar@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IVar@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Var@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IVar@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Var@H@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Ext@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?get@?$Ext@H@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Var@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@?$Var@H@@UEAAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"h\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

