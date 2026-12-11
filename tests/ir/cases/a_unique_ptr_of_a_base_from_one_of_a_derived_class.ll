target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  store ptr @"??_7Dd@@6B@", ptr %t0, align 8
  %t1 = call ptr @"??$?0U?$del@UDd@@@@$0A@@?$up@UDd@@U?$del@UDd@@@@@@QEAA@PEAUDd@@@Z"(ptr %v55, ptr %t0)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 6, ptr %t3, align 4
  %t4 = call ptr @"??$mv@U?$up@UDd@@U?$del@UDd@@@@@@@@YA$$QEAU?$up@UDd@@U?$del@UDd@@@@@@AEAU0@@Z"(ptr %v55)
  %t5 = call ptr @"??$?0UDd@@U?$del@UDd@@@@$0A@@?$up@UB@@U?$del@UB@@@@@@QEAA@$$QEAU?$up@UDd@@U?$del@UDd@@@@@@@Z"(ptr %v56, ptr %t4)
  %t6 = load ptr, ptr %v56, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %v55, align 8
  %t10 = icmp eq ptr %t9, null
  br i1 %t10, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t12 = add nsw i32 %t8, %t11
  call void @"??1?$up@UB@@U?$del@UB@@@@@@QEAA@XZ"(ptr %v56)
  call void @"??1?$up@UDd@@U?$del@UDd@@@@@@QEAA@XZ"(ptr %v55)
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??$?0U?$del@UDd@@@@$0A@@?$up@UDd@@U?$del@UDd@@@@@@QEAA@PEAUDd@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0U?$del@UDd@@@@$0A@@?$up@UDd@@U?$del@UDd@@@@@@QEAA@PEAUDd@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@U?$up@UDd@@U?$del@UDd@@@@@@@@YA$$QEAU?$up@UDd@@U?$del@UDd@@@@@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$mv@U?$up@UDd@@U?$del@UDd@@@@@@@@YA$$QEAU?$up@UDd@@U?$del@UDd@@@@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDd@@U?$del@UDd@@@@$0A@@?$up@UB@@U?$del@UB@@@@@@QEAA@$$QEAU?$up@UDd@@U?$del@UDd@@@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v43, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UDd@@U?$del@UDd@@@@$0A@@?$up@UB@@U?$del@UB@@@@@@QEAA@$$QEAU?$up@UDd@@U?$del@UDd@@@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$up@UB@@U?$del@UB@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??R?$del@UB@@@@QEBAXPEAUB@@@Z"(ptr %m0, ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$up@UB@@U?$del@UB@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$up@UDd@@U?$del@UDd@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??R?$del@UDd@@@@QEBAXPEAUDd@@@Z"(ptr %m0, ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$up@UDd@@U?$del@UDd@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??R?$del@UB@@@@QEBAXPEAUB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr %t4(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

$"??R?$del@UB@@@@QEBAXPEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"??R?$del@UDd@@@@QEBAXPEAUDd@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr %t4(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

$"??R?$del@UDd@@@@QEBAXPEAUDd@@@Z" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7Dd@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDd@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Dd@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDd@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDd@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

