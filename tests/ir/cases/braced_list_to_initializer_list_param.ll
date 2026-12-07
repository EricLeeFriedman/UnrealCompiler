target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 1, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 20, ptr %v34, align 4
  store ptr %v33, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v34, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"??$sum@H@@YAHHV?$initializer_list@PEAUR@@@std@@@Z"(i32 100, ptr %m0)
  store ptr null, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t4, align 8
  %t5 = call i32 @"??$sum@H@@YAHHV?$initializer_list@PEAUR@@@std@@@Z"(i32 1000, ptr %m2)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$sum@H@@YAHHV?$initializer_list@PEAUR@@@std@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  store ptr %a1, ptr %v27, align 8
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %v30, align 4
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"?begin@?$initializer_list@PEAUR@@@std@@QEBAPEBQEAUR@@XZ"(ptr %t1)
  store ptr %t2, ptr %m0, align 8
  %t3 = call ptr @"?end@?$initializer_list@PEAUR@@@std@@QEBAPEBQEAUR@@XZ"(ptr %t1)
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %t7, align 8
  store ptr %t8, ptr %v31, align 8
  %t9 = load ptr, ptr %v31, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load i32, ptr %v30, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v30, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v30, align 4
  ret i32 %t15
}

$"??$sum@H@@YAHHV?$initializer_list@PEAUR@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUR@@@std@@QEBAPEBQEAUR@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUR@@@std@@QEBAPEBQEAUR@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEAUR@@@std@@QEBAPEBQEAUR@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@PEAUR@@@std@@QEBAPEBQEAUR@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

