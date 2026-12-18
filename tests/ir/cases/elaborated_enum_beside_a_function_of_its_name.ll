target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  call void @"?set@Table@@QEAAXW4Kind@@@Z"(ptr %v25, i32 1)
  %t0 = call i32 @"?bump@Array@@QEAAHXZ"(ptr %v25)
  %t1 = call i32 @"?Kind@Table@@QEAA?AW40@XZ"(ptr %v25)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?bump@Array@@QEAAHXZ"(ptr %v25)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"?set@Table@@QEAAXW4Kind@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@Table@@QEAAXW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?bump@Array@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  ret i32 %t4
}

$"?bump@Array@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Kind@Table@@QEAA?AW40@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Kind@Table@@QEAA?AW40@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

