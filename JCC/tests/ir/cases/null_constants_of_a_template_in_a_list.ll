target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = call i32 @"??$ta@UZ@@@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr %v57, align 4
  %t3 = call i32 @"??$tb@UZ@@@@YAHH@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v57, align 4
  %t6 = call i32 @"??$tc@UZ@@@@YAHH@Z"(i32 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v57, align 4
  %t9 = call i32 @"??$td@UZ@@@@YAHH@Z"(i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$te@UZ@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 4)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$ta@UZ@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  store ptr null, ptr %m1, align 8
  %t1 = call ptr @"??0P2@@QEAA@AEBQEAHH@Z"(ptr %m0, ptr %m1, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$ta@UZ@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tb@UZ@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v41 = alloca i32, align 4
  %v44 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  store ptr null, ptr %m0, align 8
  %t1 = call ptr @"??0P1@@QEAA@$$QEAPEAHH@Z"(ptr %v44, ptr %m0, i32 %t0)
  %t2 = load i32, ptr %v44, align 4
  ret i32 %t2
}

$"??$tb@UZ@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tc@UZ@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  store ptr null, ptr %m1, align 8
  %t0 = call ptr @"??0P1@@QEAA@$$QEAPEAHH@Z"(ptr %m0, ptr %m1, i32 5)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$tc@UZ@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$td@UZ@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  store ptr null, ptr %m1, align 8
  %t0 = call ptr @"??0P2@@QEAA@AEBQEAHH@Z"(ptr %m0, ptr %m1, i32 5)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$td@UZ@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$te@UZ@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = call ptr @"??0P3@@QEAA@AEBQEAH@Z"(ptr %v56, ptr %m0)
  %t1 = load i32, ptr %v56, align 4
  ret i32 %t1
}

$"??$te@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0P2@@QEAA@AEBQEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v25, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0P2@@QEAA@AEBQEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P1@@QEAA@$$QEAPEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v18, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0P1@@QEAA@$$QEAPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P3@@QEAA@AEBQEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 3, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0P3@@QEAA@AEBQEAH@Z" = comdat any

