target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run_list@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v31 = alloca [16 x i8], align 8
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 16, i1 false)
  store i32 3, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 16, i1 false)
  store i32 2, ptr %v32, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr %v31, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 16, i1 false)
  store i32 1, ptr %v33, align 4
  %t2 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr %v32, ptr %t2, align 8
  store i32 0, ptr %v34, align 4
  %t3 = call ptr @"??0?$ListIt@UNode@@$07@@QEAA@PEAUNode@@@Z"(ptr %m0, ptr %v33)
  call void @"?begin@?$ListIt@UNode@@$07@@QEAA?AU1@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m1)
  call void @"?end@?$ListIt@UNode@@$07@@QEAA?AU1@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m2)
  br label %L1
L1:
  %t4 = call zeroext i1 @"??8?$ListIt@UNode@@$07@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  %t5 = xor i1 %t4, true
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call ptr @"??D?$ListIt@UNode@@$07@@QEBAPEAUNode@@XZ"(ptr %m1)
  store ptr %t6, ptr %v35, align 8
  %t7 = load i32, ptr %v34, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v35, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v34, align 4
  br label %L3
L3:
  %t12 = call ptr @"??E?$ListIt@UNode@@$07@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  %t13 = load i32, ptr %v34, align 4
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 16, i1 false)
  store i32 30, ptr %v54, align 4
  %t0 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  store ptr null, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 16, i1 false)
  store i32 20, ptr %v55, align 4
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  store ptr %v54, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 16, i1 false)
  store i32 10, ptr %v56, align 4
  %t2 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 8, i1 false)
  store ptr %v55, ptr %t2, align 8
  %t3 = call i32 @"?run_list@@YAHXZ"()
  %t4 = call i32 @"?sum@?$Walk@UPNode@@$07@@SAHPEAUPNode@@@Z"(ptr %v56)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$ListIt@UNode@@$07@@QEAA@PEAUNode@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ListIt@UNode@@$07@@QEAA@PEAUNode@@@Z" = comdat any

define linkonce_odr dso_local void @"?begin@?$ListIt@UNode@@$07@@QEAA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 8, i1 false)
  ret void
}

$"?begin@?$ListIt@UNode@@$07@@QEAA?AU1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$ListIt@UNode@@$07@@QEAA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  store ptr null, ptr %ret, align 8
  ret void
}

$"?end@?$ListIt@UNode@@$07@@QEAA?AU1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8?$ListIt@UNode@@$07@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??8?$ListIt@UNode@@$07@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??D?$ListIt@UNode@@$07@@QEBAPEAUNode@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??D?$ListIt@UNode@@$07@@QEBAPEAUNode@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??E?$ListIt@UNode@@$07@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 8 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??E?$ListIt@UNode@@$07@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Walk@UPNode@@$07@@SAHPEAUPNode@@@Z"(ptr %a0) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %a0, ptr %v50, align 8
  store i32 0, ptr %v52, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v50, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v52, align 4
  br label %L3
L3:
  %t6 = load ptr, ptr %v50, align 8
  %t7 = sext i32 8 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  store ptr %t9, ptr %v50, align 8
  br label %L1
L4:
  %t10 = load i32, ptr %v52, align 4
  ret i32 %t10
}

$"?sum@?$Walk@UPNode@@$07@@SAHPEAUPNode@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

