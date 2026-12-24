target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca [16 x i8], align 8
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store i32 3, ptr %v86, align 4
  store i32 40, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v88, i8 0, i64 16, i1 false)
  store ptr %v86, ptr %v88, align 8
  %t0 = getelementptr inbounds i8, ptr %v88, i64 8
  store ptr %v87, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v86, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v87, ptr %t1, align 8
  %t2 = call ptr @"??$?RU?$Tuple@AEAHAEAJ@@@?$GetByIndex@$00@@QEBAAEAJ$$QEAU?$Tuple@AEAHAEAJ@@@Z"(ptr @"??$GetElementByIndex@$00@@3U?$GetByIndex@$00@@B", ptr %m0)
  store ptr %t2, ptr %v89, align 8
  %t3 = call ptr @"??$?RAEAU?$Tuple@AEAHAEAJ@@@?$GetByIndex@$0A@@@QEBAAEAHAEAU?$Tuple@AEAHAEAJ@@@Z"(ptr @"??$GetElementByIndex@$0A@@@3U?$GetByIndex@$0A@@@B", ptr %v88)
  store ptr %t3, ptr %v90, align 8
  %t4 = load ptr, ptr %v89, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v90, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??R?$Getter@$00@@QEBAHH@Z"(ptr @"??$GetIt@$00@@3U?$Getter@$00@@B", i32 3)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$?RH@?$Getter2@$01@@QEBAHH@Z"(ptr @"??$GetIt2@$01@@3U?$Getter2@$01@@B", i32 4)
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr @"??$Plain@$04@@3HA", align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?RU?$Tuple@AEAHAEAJ@@@?$GetByIndex@$00@@QEBAAEAJ$$QEAU?$Tuple@AEAHAEAJ@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call ptr @"??$Get@$00@?$Tuple@AEAHAEAJ@@QEHAA$$QEA_PXZ"(ptr %t0)
  ret ptr %t1
}

$"??$?RU?$Tuple@AEAHAEAJ@@@?$GetByIndex@$00@@QEBAAEAJ$$QEAU?$Tuple@AEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RAEAU?$Tuple@AEAHAEAJ@@@?$GetByIndex@$0A@@@QEBAAEAHAEAU?$Tuple@AEAHAEAJ@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call ptr @"??$Get@$0A@@?$Tuple@AEAHAEAJ@@QEGAA$$QEA_PXZ"(ptr %t0)
  ret ptr %t1
}

$"??$?RAEAU?$Tuple@AEAHAEAJ@@@?$GetByIndex@$0A@@@QEBAAEAHAEAU?$Tuple@AEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Getter@$00@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??R?$Getter@$00@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@?$Getter2@$01@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$?RH@?$Getter2@$01@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@?$Tuple@AEAHAEAJ@@QEHAA$$QEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"??$Get@$00@?$Tuple@AEAHAEAJ@@QEHAA$$QEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@?$Tuple@AEAHAEAJ@@QEGAA$$QEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$Get@$0A@@?$Tuple@AEAHAEAJ@@QEGAA$$QEA_PXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"??$GetElementByIndex@$00@@3U?$GetByIndex@$00@@B" = comdat any

@"??$GetElementByIndex@$00@@3U?$GetByIndex@$00@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$GetElementByIndex@$0A@@@3U?$GetByIndex@$0A@@@B" = comdat any

@"??$GetElementByIndex@$0A@@@3U?$GetByIndex@$0A@@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$GetIt@$00@@3U?$Getter@$00@@B" = comdat any

@"??$GetIt@$00@@3U?$Getter@$00@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$GetIt2@$01@@3U?$Getter2@$01@@B" = comdat any

@"??$GetIt2@$01@@3U?$Getter2@$01@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$Plain@$04@@3HA" = comdat any

@"??$Plain@$04@@3HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

