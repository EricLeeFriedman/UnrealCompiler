target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?make@@YAPEAUAttr@@XZ"() {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t1 = call ptr @"??0?$TA@UStr@@@@QEAA@XZ"(ptr %t0)
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$TA@H@@QEAA@XZ"(ptr %v43)
  %t1 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %v43, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  call void %t4(ptr %v43, ptr %v42)
  %t5 = load i32, ptr %v42, align 4
  %t6 = load ptr, ptr %v43, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 2
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %v43)
  %t10 = add nsw i32 %t5, %t9
  call void @"??1Attr@@UEAA@XZ"(ptr %v43)
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$TA@UStr@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Attr@@6B@", ptr %t0, align 8
  store ptr @"??_7?$TA@UStr@@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TA@UStr@@@@QEAA@XZ" = comdat any

define weak_odr dso_local ptr @"??0?$TA@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Attr@@6B@", ptr %t0, align 8
  store ptr @"??_7?$TA@H@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TA@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Attr@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Attr@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Attr@@UEAA@XZ" = comdat any

define weak_odr dso_local void @"?w@?$TA@H@@UEBAXAEAUOS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?write@@YAXAEAUOS@@H@Z"(ptr %t0, i32 %t3)
  ret void
}

$"?w@?$TA@H@@UEBAXAEAUOS@@@Z" = comdat any

define weak_odr dso_local i32 @"?size@?$TA@H@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?size@?$TA@H@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?write@@YAXAEAUOS@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?write@@YAXAEAUOS@@H@Z" = comdat any

@"??_7Attr@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GAttr@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7Attr@@6B@" = comdat any

@"??_7?$TA@UStr@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_G?$TA@UStr@@@@UEAAPEAXI@Z", ptr @"?w@?$TA@UStr@@@@UEBAXAEAUOS@@@Z", ptr @"?size@?$TA@UStr@@@@UEBAHXZ"], comdat, align 8

$"??_7?$TA@UStr@@@@6B@" = comdat any

@"??_7?$TA@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_G?$TA@H@@UEAAPEAXI@Z", ptr @"?w@?$TA@H@@UEBAXAEAUOS@@@Z", ptr @"?size@?$TA@H@@UEBAHXZ"], comdat, align 8

$"??_7?$TA@H@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GAttr@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Attr@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GAttr@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TA@UStr@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Attr@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TA@UStr@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TA@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Attr@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TA@H@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$TA@UStr@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?size@?$TA@UStr@@@@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local void @"?w@?$TA@UStr@@@@UEBAXAEAUOS@@@Z"(ptr, ptr)

