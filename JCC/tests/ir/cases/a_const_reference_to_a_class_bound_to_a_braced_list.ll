target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHPEAUO@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v33 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %m2, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0?$TA@PEAUO@@@@QEAA@V?$initializer_list@PEAUO@@@std@@@Z"(ptr %m0, ptr %m3)
  store ptr %m0, ptr %v35, align 8
  %t3 = load ptr, ptr %v35, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v35, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  call void @"??1?$TA@PEAUO@@@@QEAA@XZ"(ptr %m0)
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 7, ptr %v37, align 4
  %t0 = call i32 @"?g@@YAHPEAUO@@@Z"(ptr %v37)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0?$TA@PEAUO@@@@QEAA@V?$initializer_list@PEAUO@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i64 @"?size@?$initializer_list@PEAUO@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load ptr, ptr %v30, align 8
  %t7 = call ptr @"?begin@?$initializer_list@PEAUO@@@std@@QEBAPEBQEAUO@@XZ"(ptr %t6)
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t5, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$TA@PEAUO@@@@QEAA@V?$initializer_list@PEAUO@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$TA@PEAUO@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TA@PEAUO@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEAUO@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@PEAUO@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUO@@@std@@QEBAPEBQEAUO@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUO@@@std@@QEBAPEBQEAUO@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

