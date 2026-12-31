target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Ran@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.0"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?Ran@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?Ran@@3HA", align 4
  ret void
}

define dso_local void @"?Register@FModule@@QEAAXXZ"(ptr %this) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.53.0.guard")
  %t4 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v53 = getelementptr inbounds i8, ptr @"static.53.0", i64 0
  %t6 = call ptr @"??$?0V<lambda_1>@?1??Register@FModule@@QEAAXXZ@X@?$TFunction@$$A6AXXZ@@QEAA@$$QEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@@Z"(ptr %m0, ptr %m1)
  %t7 = load i64, ptr %m0, align 8
  %t8 = call ptr @"??0FHelper@@QEAA@W4EPhase@@U?$TFunction@$$A6AXXZ@@@Z"(ptr %v53, i32 1, i64 %t7)
  call void @_Init_thread_footer(ptr @"static.53.0.guard")
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [1 x i8], align 1
  call void @"?Register@FModule@@QEAAXXZ"(ptr %v55)
  call void @"?Register@FModule@@QEAAXXZ"(ptr %v55)
  %t0 = load i32, ptr @"?Ran@@3HA", align 4
  %t1 = icmp eq i32 %t0, 101
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??Register@FModule@@QEAAXXZ@X@?$TFunction@$$A6AXXZ@@QEAA@$$QEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"??$Thunk@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAXXZ", ptr %t1, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call ptr @"??$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ"()
  store ptr %t2, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?1??Register@FModule@@QEAAXXZ@X@?$TFunction@$$A6AXXZ@@QEAA@$$QEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FHelper@@QEAA@W4EPhase@@U?$TFunction@$$A6AXXZ@@@Z"(ptr %this, i32 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store i64 %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??R?$TFunction@$$A6AXXZ@@QEBAXXZ"(ptr %v43)
  %t2 = load i32, ptr @"?Ran@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Ran@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FHelper@@QEAA@W4EPhase@@U?$TFunction@$$A6AXXZ@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Thunk@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAXXZ"() comdat {
L0:
  %t0 = call ptr @"??$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ"()
  %t1 = load ptr, ptr %t0, align 8
  call void @"lambda.0"(ptr %t1)
  ret void
}

$"??$Thunk@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ"() comdat {
L0:
  ret ptr @"?Fun@?1???$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ@4PEAV2?1??34@QEAAXXZ@EA"
}

$"??$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ" = comdat any

define linkonce_odr dso_local void @"??R?$TFunction@$$A6AXXZ@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void %t1()
  ret void
}

$"??R?$TFunction@$$A6AXXZ@@QEBAXXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.53.0" = internal global [1 x i8] zeroinitializer, align 1

@"static.53.0.guard" = internal global i32 0, align 4

$"?Fun@?1???$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ@4PEAV2?1??34@QEAAXXZ@EA" = comdat any

@"?Fun@?1???$Held@V<lambda_1>@?1??Register@FModule@@QEAAXXZ@@?$TFunction@$$A6AXXZ@@SAAEAPEAV<lambda_1>@?1??Register@FModule@@QEAAXXZ@XZ@4PEAV2?1??34@QEAAXXZ@EA" = linkonce_odr dso_local global ptr null, comdat, align 8

