target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Counter@@QEAA@I@Z"(ptr %m1, i32 32)
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0?$RB@UCounter@@@@QEAA@V?$initializer_list@UCounter@@@std@@@Z"(ptr %v53, ptr %m2)
  call void @"??1Counter@@QEAA@XZ"(ptr %m1)
  %t3 = call ptr @"??0Counter@@QEAA@I@Z"(ptr %m4, i32 32)
  %t4 = getelementptr inbounds i8, ptr %m4, i64 4
  %t5 = call ptr @"??0Counter@@QEAA@I@Z"(ptr %t4, i32 33)
  store ptr %m4, ptr %m3, align 8
  %t6 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t7 = call ptr @"??0?$RB@UCounter@@@@QEAA@V?$initializer_list@UCounter@@@std@@@Z"(ptr %v54, ptr %m5)
  %t8 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1Counter@@QEAA@XZ"(ptr %t8)
  call void @"??1Counter@@QEAA@XZ"(ptr %m4)
  %t9 = load i32, ptr %v53, align 4
  %t10 = getelementptr inbounds i8, ptr %v53, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul i32 %t11, 10
  %t13 = add i32 %t9, %t12
  %t14 = load i32, ptr %v54, align 4
  %t15 = mul i32 %t14, 100000
  %t16 = add i32 %t13, %t15
  call void @"??1?$RB@UCounter@@@@QEAA@XZ"(ptr %v54)
  call void @"??1?$RB@UCounter@@@@QEAA@XZ"(ptr %v53)
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counter@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$RB@UCounter@@@@QEAA@V?$initializer_list@UCounter@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$RB@UCounter@@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v45, align 8
  %t3 = call i64 @"?size@?$initializer_list@UCounter@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %v45, align 8
  %t7 = call ptr @"?begin@?$initializer_list@UCounter@@@std@@QEBAPEBUCounter@@XZ"(ptr %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = call ptr @"??4Counter@@QEAAAEAU0@AEBU0@@Z"(ptr %t9, ptr %t7)
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0?$RB@UCounter@@@@QEAA@V?$initializer_list@UCounter@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counter@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$RB@UCounter@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1Counter@@QEAA@XZ"(ptr %t1)
  ret void
}

$"??1?$RB@UCounter@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$RB@UCounter@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0Counter@@QEAA@I@Z"(ptr %t2, i32 5)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$RB@UCounter@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UCounter@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UCounter@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UCounter@@@std@@QEBAPEBUCounter@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UCounter@@@std@@QEBAPEBUCounter@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Counter@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Counter@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

