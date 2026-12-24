target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v133 = alloca [1 x i8], align 1
  %t0 = call i32 @"?go@G@@QEAAHXZ"(ptr %v133)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?go@G@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v130 = alloca [16 x i8], align 8
  %v131 = alloca [16 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0SR@@QEAA@PEBD@Z"(ptr %v130, ptr @.str.0)
  call void @llvm.memset.p0.i64(ptr align 4 %v131, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v131, i8 0, i64 16, i1 false)
  store i32 2, ptr %v131, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v130, i64 16, i1 false)
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 16
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0?$AR@USR@@@@QEAA@V?$initializer_list@USR@@@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = call i32 @"?f@G@@QEAAHU?$AR@USR@@@@@Z"(ptr %t1, ptr %m0)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v131, i64 16, i1 false)
  %t8 = call i32 @"?f@G@@QEAAHU?$array@I$03@std@@@Z"(ptr %t7, ptr %m4)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?go@G@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0SR@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v113, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v113, align 8
  %t5 = call i64 @strlen(ptr %t4)
  store i64 %t5, ptr %t3, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0SR@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@USR@@@@QEAA@V?$initializer_list@USR@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v96, align 8
  %t3 = call ptr @"?begin@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ"(ptr %t2)
  %t4 = load ptr, ptr %v96, align 8
  %t5 = call ptr @"?end@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ"(ptr %t4)
  %t6 = icmp eq ptr %t3, %t5
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  %t7 = load ptr, ptr %v96, align 8
  %t8 = call ptr @"?begin@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ"(ptr %t7)
  br label %L3
L3:
  %t9 = phi ptr [ null, %L1 ], [ %t8, %L2 ]
  store ptr %t9, ptr %t1, align 8
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  %t11 = load ptr, ptr %v96, align 8
  %t12 = call i64 @"?size@?$initializer_list@USR@@@std@@QEBA_KXZ"(ptr %t11)
  store i64 %t12, ptr %t10, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0?$AR@USR@@@@QEAA@V?$initializer_list@USR@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@G@@QEAAHU?$AR@USR@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v125, align 8
  %t0 = load ptr, ptr %v125, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = sext i32 100 to i64
  %t4 = mul i64 %t2, %t3
  %t5 = sext i32 10 to i64
  %t6 = add i64 %t5, %t4
  %t7 = load ptr, ptr %v125, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i64, ptr %t12, align 8
  %t14 = add i64 %t6, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

$"?f@G@@QEAAHU?$AR@USR@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@G@@QEAAHU?$array@I$03@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul i32 %t4, 10
  %t6 = add i32 3, %t5
  ret i32 %t6
}

$"?f@G@@QEAAHU?$array@I$03@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@USR@@@std@@QEBAPEBUSR@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@USR@@@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 16
  ret i64 %t8
}

$"?size@?$initializer_list@USR@@@std@@QEBA_KXZ" = comdat any

declare i64 @strlen(ptr)

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

