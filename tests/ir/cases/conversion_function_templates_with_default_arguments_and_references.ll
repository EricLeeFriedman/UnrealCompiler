target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v57 = alloca i32, align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca [16 x i8], align 8
  %v61 = alloca [16 x i8], align 8
  store i32 0, ptr %v57, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = load i32, ptr %v57, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v57, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v57, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v57, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v57, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 5, ptr %v58, align 4
  %t9 = call ptr @"??$?BUX@@@Box@@QEAAAEAUX@@XZ"(ptr %v58)
  store ptr %t9, ptr %v59, align 8
  %t10 = call ptr @"??0?$Arr@UObjPtr@@@@QEAA@XZ"(ptr %v60)
  %t11 = getelementptr inbounds i8, ptr %v60, i64 8
  store i32 3, ptr %t11, align 4
  %t12 = call ptr @"??$?BUObjPtr@@$0A@@?$Arr@UObjPtr@@@@QEBAAEBU?$Arr@PEAUObj@@@@XZ"(ptr %v60)
  %t13 = call ptr @"??0?$Arr@PEAUObj@@@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t12)
  %t14 = call ptr @"??0?$Arr@PEAUObj@@@@QEAA@AEBU0@@Z"(ptr %v61, ptr %m0)
  %t15 = load i32, ptr %v57, align 4
  %t16 = load ptr, ptr %v59, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  %t20 = getelementptr inbounds i8, ptr %v61, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??$?BUX@@@Box@@QEAAAEAUX@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$?BUX@@@Box@@QEAAAEAUX@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@UObjPtr@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Arr@UObjPtr@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BUObjPtr@@$0A@@?$Arr@UObjPtr@@@@QEBAAEBU?$Arr@PEAUObj@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$?BUObjPtr@@$0A@@?$Arr@UObjPtr@@@@QEBAAEBU?$Arr@PEAUObj@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@PEAUObj@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v34, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Arr@PEAUObj@@@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

