target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Use@@YAHUIdentifier@@@Z"(i64 %a0) {
L0:
  %v57 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = getelementptr inbounds i8, ptr %v57, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v60 = alloca [8 x i8], align 4
  %v61 = alloca i32, align 4
  %v62 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 4, ptr %v60, align 4
  %t0 = call ptr @"??$?0UOutputSelector@@$00@Identifier@@QEAA@AEBUOutputSelector@@H@Z"(ptr %m0, ptr %v60, i32 1)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"?Use@@YAHUIdentifier@@@Z"(i64 %t1)
  store i32 %t2, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 7, ptr %v62, align 4
  %t3 = call ptr @"??$?0USelector@@$00@Identifier@@QEAA@AEBUSelector@@H@Z"(ptr %m1, ptr %v62, i32 3)
  %t4 = load i64, ptr %m1, align 4
  %t5 = call i32 @"?Use@@YAHUIdentifier@@@Z"(i64 %t4)
  %t6 = load i32, ptr %v61, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 5, ptr %m3, align 4
  %t8 = call ptr @"??0Identifier@@QEAA@AEBUUnrelated@@@Z"(ptr %m2, ptr %m3)
  %t9 = load i64, ptr %m2, align 4
  %t10 = call i32 @"?Use@@YAHUIdentifier@@@Z"(i64 %t9)
  %t11 = load i32, ptr %v61, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v61, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t14 = load i32, ptr %v61, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v61, align 4
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t16 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t17 = load i32, ptr %v61, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v61, align 4
  %t19 = load i32, ptr %v61, align 4
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$?0UOutputSelector@@$00@Identifier@@QEAA@AEBUOutputSelector@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  call void @"??BSelector@@QEBA?AUName@@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v52, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UOutputSelector@@$00@Identifier@@QEAA@AEBUOutputSelector@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0USelector@@$00@Identifier@@QEAA@AEBUSelector@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  call void @"??BSelector@@QEBA?AUName@@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v52, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0USelector@@$00@Identifier@@QEAA@AEBUSelector@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Identifier@@QEAA@AEBUUnrelated@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  %t5 = call ptr @"??0Name@@QEAA@H@Z"(ptr %t1, i32 %t4)
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Identifier@@QEAA@AEBUUnrelated@@@Z" = comdat any

define linkonce_odr dso_local void @"??BSelector@@QEBA?AUName@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = call ptr @"??0Name@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??BSelector@@QEBA?AUName@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

