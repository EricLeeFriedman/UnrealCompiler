target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr @.str.0, ptr %v32, align 8
  %t0 = call ptr @"??$info_of@H@@YAPEAXH@Z"(i32 1)
  store ptr %t0, ptr %v33, align 8
  %t1 = call ptr @"??$info_of@H@@YAPEAXH@Z"(i32 2)
  store ptr %t1, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??$info_of@UPlain@@@@YAPEAXUPlain@@@Z"(i32 %t2)
  store ptr %t3, ptr %v35, align 8
  %t4 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m1, i32 4)
  %t5 = call ptr @"??$info_of@UCounted@@@@YAPEAXUCounted@@@Z"(ptr %m1)
  store ptr %t5, ptr %v36, align 8
  %t6 = load ptr, ptr %v32, align 8
  %t7 = call ptr @"??$info_of@PEBD@@YAPEAXPEBD@Z"(ptr %t6)
  store ptr %t7, ptr %v37, align 8
  %t8 = load ptr, ptr %v33, align 8
  %t9 = icmp ne ptr %t8, null
  %t10 = load ptr, ptr %v33, align 8
  %t11 = load ptr, ptr %v34, align 8
  %t12 = icmp eq ptr %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 %t9 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = load ptr, ptr %v35, align 8
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L1, label %L2
L1:
  %t19 = load ptr, ptr %v35, align 8
  %t20 = load ptr, ptr %v33, align 8
  %t21 = icmp ne ptr %t19, %t20
  br label %L2
L2:
  %t22 = phi i1 [ false, %L0 ], [ %t21, %L1 ]
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 4
  %t25 = add nsw i32 %t16, %t24
  %t26 = load ptr, ptr %v36, align 8
  %t27 = icmp ne ptr %t26, null
  br i1 %t27, label %L3, label %L4
L3:
  %t28 = load ptr, ptr %v36, align 8
  %t29 = load ptr, ptr %v35, align 8
  %t30 = icmp ne ptr %t28, %t29
  br label %L4
L4:
  %t31 = phi i1 [ false, %L2 ], [ %t30, %L3 ]
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 8
  %t34 = add nsw i32 %t25, %t33
  %t35 = load ptr, ptr %v37, align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L5, label %L6
L5:
  %t37 = load ptr, ptr %v37, align 8
  %t38 = load ptr, ptr %v33, align 8
  %t39 = icmp ne ptr %t37, %t38
  br label %L6
L6:
  %t40 = phi i1 [ false, %L4 ], [ %t39, %L5 ]
  %t41 = zext i1 %t40 to i32
  %t42 = mul nsw i32 %t41, 16
  %t43 = add nsw i32 %t34, %t42
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??$info_of@H@@YAPEAXH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  ret ptr @"_TI1H"
}

$"??$info_of@H@@YAPEAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$info_of@UPlain@@@@YAPEAXUPlain@@@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v28, align 4
  ret ptr @"_TI1?AUPlain@@"
}

$"??$info_of@UPlain@@@@YAPEAXUPlain@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$info_of@UCounted@@@@YAPEAXUCounted@@@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %a0)
  ret ptr @"_TI1?AUCounted@@"
L1:
  %cl1 = cleanuppad within none []
  call void @"??1Counted@@QEAA@XZ"(ptr %a0) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

$"??$info_of@UCounted@@@@YAPEAXUCounted@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$info_of@PEBD@@YAPEAXPEBD@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret ptr @"_TIC2PEAD"
}

$"??$info_of@PEBD@@YAPEAXPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUPlain@@@8" = comdat any

@"??_R0?AUPlain@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".?AUPlain@@\00" }, comdat

$"_CT??_R0?AUPlain@@@84" = comdat any

@"_CT??_R0?AUPlain@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUPlain@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1?AUPlain@@" = comdat any

@"_CTA1?AUPlain@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUPlain@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUPlain@@" = comdat any

@"_TI1?AUPlain@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUPlain@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUCounted@@@8" = comdat any

@"??_R0?AUCounted@@@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".?AUCounted@@\00" }, comdat

$"_CT??_R0?AUCounted@@@8??0Counted@@QEAA@AEBU0@@Z4" = comdat any

@"_CT??_R0?AUCounted@@@8??0Counted@@QEAA@AEBU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUCounted@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Counted@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUCounted@@" = comdat any

@"_CTA1?AUCounted@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUCounted@@@8??0Counted@@QEAA@AEBU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUCounted@@" = comdat any

@"_TI1?AUCounted@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1Counted@@QEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUCounted@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0PEAD@8" = comdat any

@"??_R0PEAD@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAD\00" }, comdat

$"_CT??_R0PEAD@88" = comdat any

@"_CT??_R0PEAD@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAD@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA2PEAD" = comdat any

@"_CTA2PEAD" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAD@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TIC2PEAD" = comdat any

@"_TIC2PEAD" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2PEAD" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

