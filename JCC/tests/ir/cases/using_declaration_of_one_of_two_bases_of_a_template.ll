target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [1 x i8], align 1
  %v49 = alloca [8 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v48, i64 1
  %t1 = getelementptr inbounds i8, ptr %v48, i64 1
  call void @"?find@?$Mixin@U?$TypedBase@DUList@@@@U?$Ptr@D@@@@QEBA?AU?$Ptr@D@@H@Z"(ptr %t1, ptr sret([8 x i8]) align 8 %v49, i32 2)
  %t2 = load i64, ptr %v49, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = getelementptr inbounds i8, ptr %v48, i64 1
  %t5 = call i32 @"?all@?$Mixin@U?$TypedBase@DUList@@@@U?$Ptr@D@@@@QEBAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = trunc i64 8 to i32
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"?find@?$Mixin@U?$TypedBase@DUList@@@@U?$Ptr@D@@@@QEBA?AU?$Ptr@D@@H@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 -1
  %t3 = select i1 %t1, ptr null, ptr %t2
  %t4 = call i32 @"?first@?$TypedBase@DUList@@@@QEBAHXZ"(ptr %t3)
  %t5 = load i32, ptr %v17, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = sext i32 %t6 to i64
  store i64 %t7, ptr %ret, align 8
  ret void
}

$"?find@?$Mixin@U?$TypedBase@DUList@@@@U?$Ptr@D@@@@QEBA?AU?$Ptr@D@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?all@?$Mixin@U?$TypedBase@DUList@@@@U?$Ptr@D@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 -1
  %t3 = select i1 %t1, ptr null, ptr %t2
  %t4 = call i32 @"?first@?$TypedBase@DUList@@@@QEBAHXZ"(ptr %t3)
  %t5 = trunc i64 8 to i32
  %t6 = mul nsw i32 %t4, %t5
  ret i32 %t6
}

$"?all@?$Mixin@U?$TypedBase@DUList@@@@U?$Ptr@D@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@?$TypedBase@DUList@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 50
}

$"?first@?$TypedBase@DUList@@@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

