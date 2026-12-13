target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [16 x i8], align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 8
  store ptr @"??_7?$IFilter@AEBUItem@@@@6B@", ptr %v45, align 8
  %t0 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"??_7F@@6B@", ptr %v45, align 8
  store i32 2, ptr %v46, align 4
  %t1 = call ptr @"??0?$SP@UF@@@@QEAA@PEAUF@@@Z"(ptr %v47, ptr %v45)
  %t2 = call i32 @"?Add@Coll@@QEAAHAEBU?$SP@UF@@@@@Z"(ptr %v46, ptr %v47)
  call void @"??1?$IFilter@AEBUItem@@@@UEAA@XZ"(ptr %v45)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0?$SP@UF@@@@QEAA@PEAUF@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$SP@UF@@@@QEAA@PEAUF@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Add@Coll@@QEAAHAEBU?$SP@UF@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %v43, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = call ptr @"??$?0UF@@@?$SP@U?$IFilter@AEBUItem@@@@@@QEAA@AEBU?$SP@UF@@@@@Z"(ptr %m0, ptr %t2)
  %t4 = call i32 @"?Add@?$TColl@AEBUItem@@@@QEAAHAEBU?$SP@U?$IFilter@AEBUItem@@@@@@@Z"(ptr %t1, ptr %m0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v43, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?Add@Coll@@QEAAHAEBU?$SP@UF@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$IFilter@AEBUItem@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$IFilter@AEBUItem@@@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$IFilter@AEBUItem@@@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UF@@@?$SP@U?$IFilter@AEBUItem@@@@@@QEAA@AEBU?$SP@UF@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UF@@@?$SP@U?$IFilter@AEBUItem@@@@@@QEAA@AEBU?$SP@UF@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Add@?$TColl@AEBUItem@@@@QEAAHAEBU?$SP@U?$IFilter@AEBUItem@@@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr %t4, align 4
  ret i32 %t7
}

$"?Add@?$TColl@AEBUItem@@@@QEAAHAEBU?$SP@U?$IFilter@AEBUItem@@@@@@@Z" = comdat any

@"??_7?$IFilter@AEBUItem@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_G?$IFilter@AEBUItem@@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$IFilter@AEBUItem@@@@6B@" = comdat any

@"??_7F@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GF@@UEAAPEAXI@Z"], comdat, align 8

$"??_7F@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$IFilter@AEBUItem@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$IFilter@AEBUItem@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$IFilter@AEBUItem@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GF@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$IFilter@AEBUItem@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GF@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

