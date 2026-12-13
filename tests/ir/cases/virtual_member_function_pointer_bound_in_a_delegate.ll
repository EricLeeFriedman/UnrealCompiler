target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [16 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  store ptr @"??_7B@@6B@", ptr %v54, align 8
  %t0 = getelementptr inbounds i8, ptr %v54, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0?$TDelegate@$$A6AHH@Z@@QEAA@XZ"(ptr %v56)
  call void @"??$BindRaw@UB@@@?$TDelegate@$$A6AHH@Z@@QEAAXPEAUB@@P81@EAAHH@Z@Z"(ptr %v56, ptr %v54, ptr @"??_9B@@$BA@AA")
  %t2 = call i32 @"?Execute@?$TDelegate@$$A6AHH@Z@@QEBAHH@Z"(ptr %v56, i32 5)
  call void @"??1?$TDelegate@$$A6AHH@Z@@QEAA@XZ"(ptr %v56)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0?$TDelegate@$$A6AHH@Z@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TDelegate@$$A6AHH@Z@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$BindRaw@UB@@@?$TDelegate@$$A6AHH@Z@@QEAAXPEAUB@@P81@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t1, i32 1)
  br label %L2
L2:
  %t7 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t8 = load ptr, ptr %v46, align 8
  %t9 = load ptr, ptr %v48, align 8
  %t10 = call ptr @"??0?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@QEAA@PEAUB@@P82@EAAHH@Z@Z"(ptr %t7, ptr %t8, ptr %t9)
  %t11 = load ptr, ptr %this.addr, align 8
  store ptr %t7, ptr %t11, align 8
  ret void
}

$"??$BindRaw@UB@@@?$TDelegate@$$A6AHH@Z@@QEAAXPEAUB@@P81@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?Execute@?$TDelegate@$$A6AHH@Z@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v58, align 4
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t1, i32 %t2)
  ret i32 %t6
}

$"?Execute@?$TDelegate@$$A6AHH@Z@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1?$TDelegate@$$A6AHH@Z@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t1, i32 1)
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TDelegate@$$A6AHH@Z@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@QEAA@PEAUB@@P82@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7IInst@?$TDelegate@$$A6AHH@Z@@6B@", ptr %t0, align 8
  store ptr @"??_7?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v36, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = load ptr, ptr %v38, align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@QEAA@PEAUB@@P82@EAAHH@Z@Z" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?H@B@@UEAAHH@Z"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7IInst@?$TDelegate@$$A6AHH@Z@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_GIInst@?$TDelegate@$$A6AHH@Z@@UEAAPEAXI@Z"], comdat, align 8

$"??_7IInst@?$TDelegate@$$A6AHH@Z@@6B@" = comdat any

@"??_7?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Exec@?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@UEAAHH@Z", ptr @"??_G?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GIInst@?$TDelegate@$$A6AHH@Z@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IInst@?$TDelegate@$$A6AHH@Z@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GIInst@?$TDelegate@$$A6AHH@Z@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IInst@?$TDelegate@$$A6AHH@Z@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?H@B@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t0, %t3
  ret i32 %t4
}

$"?H@B@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Exec@?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %v58, align 4
  %t7 = call i32 %t5(ptr %t2, i32 %t6)
  ret i32 %t7
}

$"?Exec@?$TInst@UB@@@?$TDelegate@$$A6AHH@Z@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1IInst@?$TDelegate@$$A6AHH@Z@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7IInst@?$TDelegate@$$A6AHH@Z@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1IInst@?$TDelegate@$$A6AHH@Z@@UEAA@XZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_9B@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9B@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

