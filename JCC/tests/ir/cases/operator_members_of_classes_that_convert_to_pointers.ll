target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [8 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 1, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 2, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  store ptr %v30, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store ptr %v30, ptr %v33, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %v34, align 8
  %t0 = call zeroext i1 @"?same@Client@@QEBA_NAEBU?$ComPtr@UIDev@@@@@Z"(ptr %v32, ptr %v33)
  %t1 = call zeroext i1 @"?same@Client@@QEBA_NAEBU?$ComPtr@UIDev@@@@@Z"(ptr %v32, ptr %v34)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call ptr @"??B?$ComPtr@UIDev@@@@QEBAPEAUIDev@@XZ"(ptr %v34)
  %t7 = call zeroext i1 @"??9?$ComPtr@UIDev@@@@QEBA_NQEAUIDev@@@Z"(ptr %v33, ptr %t6)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local zeroext i1 @"?same@Client@@QEBA_NAEBU?$ComPtr@UIDev@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??B?$ComPtr@UIDev@@@@QEBAPEAUIDev@@XZ"(ptr %t1)
  %t3 = call zeroext i1 @"??8?$ComPtr@UIDev@@@@QEBA_NQEAUIDev@@@Z"(ptr %t0, ptr %t2)
  ret i1 %t3
}

$"?same@Client@@QEBA_NAEBU?$ComPtr@UIDev@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$ComPtr@UIDev@@@@QEBAPEAUIDev@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$ComPtr@UIDev@@@@QEBAPEAUIDev@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9?$ComPtr@UIDev@@@@QEBA_NQEAUIDev@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = icmp ne ptr %t1, %t2
  ret i1 %t3
}

$"??9?$ComPtr@UIDev@@@@QEBA_NQEAUIDev@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8?$ComPtr@UIDev@@@@QEBA_NQEAUIDev@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

$"??8?$ComPtr@UIDev@@@@QEBA_NQEAUIDev@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

