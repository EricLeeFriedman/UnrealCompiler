target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v53 = alloca [12 x i8], align 4
  %v54 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Cached@UPin@@UName@@@@QEAA@XZ"(ptr %v53)
  store ptr @.str.0, ptr %v54, align 8
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call ptr @"??0Name@@QEAA@PEB_WW4EFind@@@Z"(ptr %m0, ptr %t1, i32 0)
  %t3 = call ptr @"??4?$Cached@UPin@@UName@@@@QEAAAEAV0@AEBUName@@@Z"(ptr %v53, ptr %m0)
  %t4 = load i32, ptr %v53, align 4
  %t5 = getelementptr inbounds i8, ptr %v53, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$Cached@UPin@@UName@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Opt@UName@@@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Cached@UPin@@UName@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEB_WW4EFind@@@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i16, ptr %t5, align 2
  %t7 = load i32, ptr %v18, align 4
  %t8 = zext i16 %t6 to i32
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Name@@QEAA@PEB_WW4EFind@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Cached@UPin@@UName@@@@QEAAAEAV0@AEBUName@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v45, align 8
  call void @"?Set@?$Cached@UPin@@UName@@@@QEAAXAEBUName@@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4?$Cached@UPin@@UName@@@@QEAAAEAV0@AEBUName@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@UName@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Name@@QEAA@PEB_WW4EFind@@@Z"(ptr %t1, ptr @.str.1, i32 0)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Opt@UName@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@?$Cached@UPin@@UName@@@@QEAAXAEBUName@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v43, align 8
  call void @"?Emplace@?$Opt@UName@@@@QEAAXAEBUName@@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  ret void
}

$"?Set@?$Cached@UPin@@UName@@@@QEAAXAEBUName@@@Z" = comdat any

define linkonce_odr dso_local void @"?Emplace@?$Opt@UName@@@@QEAAXAEBUName@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  ret void
}

$"?Emplace@?$Opt@UName@@@@QEAAXAEBUName@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i16] [i16 120, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 97, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

