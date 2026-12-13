target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$GetSubsystem@UUGameSub@@@Instance@@QEBAPEAUUGameSub@@XZ"(ptr %v57)
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??$GetSubsystem@UUSub@@@Instance@@QEBAPEAUUSub@@XZ"(ptr %v57)
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$GetSubsystem@UUGameSub@@@Instance@@QEBAPEAUUGameSub@@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?StaticClass@UGameSub@@SAPEAUUClass@@XZ"()
  %t2 = call ptr @"??0?$TSubclassOf@UUGameSub@@@@QEAA@PEAUUClass@@@Z"(ptr %m0, ptr %t1)
  %t3 = call ptr @"??$GetSubsystem@UUGameSub@@@?$Collection@UUSub@@@@QEBAPEAUUGameSub@@AEBU?$TSubclassOf@UUGameSub@@@@@Z"(ptr %t0, ptr %m0)
  ret ptr %t3
}

$"??$GetSubsystem@UUGameSub@@@Instance@@QEBAPEAUUGameSub@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$GetSubsystem@UUSub@@@Instance@@QEBAPEAUUSub@@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?StaticClass@USub@@SAPEAUUClass@@XZ"()
  %t2 = call ptr @"??0?$TSubclassOf@UUSub@@@@QEAA@PEAUUClass@@@Z"(ptr %m0, ptr %t1)
  %t3 = call ptr @"??$GetSubsystem@UUSub@@@?$Collection@UUSub@@@@QEBAPEAUUSub@@AEBU?$TSubclassOf@UUSub@@@@@Z"(ptr %t0, ptr %m0)
  ret ptr %t3
}

$"??$GetSubsystem@UUSub@@@Instance@@QEBAPEAUUSub@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?StaticClass@UGameSub@@SAPEAUUClass@@XZ"() comdat {
L0:
  ret ptr @"?c@?1??StaticClass@UGameSub@@SAPEAUUClass@@XZ@4U3@A"
}

$"?StaticClass@UGameSub@@SAPEAUUClass@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TSubclassOf@UUGameSub@@@@QEAA@PEAUUClass@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$TSubclassOf@UUGameSub@@@@QEAA@PEAUUClass@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$GetSubsystem@UUGameSub@@@?$Collection@UUSub@@@@QEBAPEAUUGameSub@@AEBU?$TSubclassOf@UUGameSub@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = call ptr @"??B?$TSubclassOf@UUGameSub@@@@QEBAPEAUUClass@@XZ"(ptr %t1)
  %t3 = call ptr @"?GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z"(ptr %t0, ptr %t2)
  ret ptr %t3
}

$"??$GetSubsystem@UUGameSub@@@?$Collection@UUSub@@@@QEBAPEAUUGameSub@@AEBU?$TSubclassOf@UUGameSub@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?StaticClass@USub@@SAPEAUUClass@@XZ"() comdat {
L0:
  ret ptr @"?c@?1??StaticClass@USub@@SAPEAUUClass@@XZ@4U3@A"
}

$"?StaticClass@USub@@SAPEAUUClass@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TSubclassOf@UUSub@@@@QEAA@PEAUUClass@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$TSubclassOf@UUSub@@@@QEAA@PEAUUClass@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$GetSubsystem@UUSub@@@?$Collection@UUSub@@@@QEBAPEAUUSub@@AEBU?$TSubclassOf@UUSub@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = call ptr @"??B?$TSubclassOf@UUSub@@@@QEBAPEAUUClass@@XZ"(ptr %t1)
  %t3 = call ptr @"?GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z"(ptr %t0, ptr %t2)
  ret ptr %t3
}

$"??$GetSubsystem@UUSub@@@?$Collection@UUSub@@@@QEBAPEAUUSub@@AEBU?$TSubclassOf@UUSub@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$TSubclassOf@UUGameSub@@@@QEBAPEAUUClass@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$TSubclassOf@UUGameSub@@@@QEBAPEAUUClass@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?s@?1??GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z@4U3@A", align 4
  ret ptr @"?s@?1??GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z@4U3@A"
}

$"?GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$TSubclassOf@UUSub@@@@QEBAPEAUUClass@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$TSubclassOf@UUSub@@@@QEBAPEAUUClass@@XZ" = comdat any

$"?c@?1??StaticClass@UGameSub@@SAPEAUUClass@@XZ@4U3@A" = comdat any

@"?c@?1??StaticClass@UGameSub@@SAPEAUUClass@@XZ@4U3@A" = linkonce_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

$"?c@?1??StaticClass@USub@@SAPEAUUClass@@XZ@4U3@A" = comdat any

@"?c@?1??StaticClass@USub@@SAPEAUUClass@@XZ@4U3@A" = linkonce_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

$"?s@?1??GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z@4U3@A" = comdat any

@"?s@?1??GetSubsystemInternal@CollectionBase@@QEBAPEAUUSub@@PEAUUClass@@@Z@4U3@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

