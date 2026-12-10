target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 5, ptr %v52, align 4
  %t0 = call ptr @"??0?$Alloc@G@@QEAA@PEAURes@@@Z"(ptr %m0, ptr %v52)
  %t1 = call ptr @"??0?$Set@G@@QEAA@AEBU?$Alloc@G@@@Z"(ptr %v53, ptr %m0)
  store ptr null, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr null, ptr %t2, align 8
  %t3 = call ptr @"??0?$Alloc@G@@QEAA@PEAURes@@@Z"(ptr %m2, ptr null)
  %t4 = call ptr @"??0?$Set@G@@QEAA@V?$initializer_list@G@std@@IAEBU?$Alloc@G@@@Z"(ptr %v54, ptr %m1, i32 4, ptr %m2)
  %t5 = load i32, ptr %v53, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = getelementptr inbounds i8, ptr %v53, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t6, %t10
  %t12 = load i32, ptr %v54, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = getelementptr inbounds i8, ptr %v54, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0?$Alloc@G@@QEAA@PEAURes@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Alloc@G@@QEAA@PEAURes@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Set@G@@QEAA@AEBU?$Alloc@G@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 8, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Set@G@@QEAA@AEBU?$Alloc@G@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Set@G@@QEAA@V?$initializer_list@G@std@@IAEBU?$Alloc@G@@@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  store i32 %a1, ptr %v40, align 4
  store ptr %a2, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v39, align 8
  %t4 = call i64 @"?size@?$initializer_list@G@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %t2, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load ptr, ptr %v41, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t6, ptr align 8 %t7, i64 8, i1 false)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Set@G@@QEAA@V?$initializer_list@G@std@@IAEBU?$Alloc@G@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@G@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 2
  ret i64 %t8
}

$"?size@?$initializer_list@G@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

