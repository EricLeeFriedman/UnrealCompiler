target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = internal global i32 0, align 4

@"?boom@@3HA" = internal global i32 0, align 4

@"?h@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca [2 x [2 x [4 x i8]]], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca [20 x i8], align 4
  %v59 = alloca i32, align 4
  store i32 0, ptr @"?h@@3IA", align 4
  store i32 0, ptr @"?boom@@3HA", align 4
  store i32 0, ptr @"?live@@3HA", align 4
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %m2, i32 7)
  call void @"?part@@YA?AUL@@HAEBU1@@Z"(ptr sret([4 x i8]) align 4 %m1, i32 10, ptr %m2)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %m3, i32 7)
  call void @"?part@@YA?AUL@@HAEBU1@@Z"(ptr sret([4 x i8]) align 4 %t1, i32 20, ptr %m3)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = call ptr @"??0L@@QEAA@H@Z"(ptr %t3, i32 3)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m0, i64 16, i1 false)
  %t7 = call ptr @"??0Sum@@QEAA@V?$initializer_list@UL@@@std@@@Z"(ptr %v50, ptr %m4)
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @"??1L@@QEAA@XZ"(ptr %t8)
  %t9 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t9)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  %t10 = load i32, ptr %v50, align 4
  call void @"?mix@@YAXH@Z"(i32 %t10)
  %t11 = call ptr @"??0L@@QEAA@H@Z"(ptr %m7, i32 7)
  call void @"?part@@YA?AUL@@HAEBU1@@Z"(ptr sret([4 x i8]) align 4 %m8, i32 1, ptr %m7)
  %t12 = load i32, ptr %m8, align 4
  %t13 = call ptr @"??0L@@QEAA@H@Z"(ptr %m6, i32 %t12)
  %t14 = getelementptr inbounds i8, ptr %m6, i64 4
  %t15 = call ptr @"??0L@@QEAA@H@Z"(ptr %m9, i32 3)
  call void @"?part@@YA?AUL@@HAEBU1@@Z"(ptr sret([4 x i8]) align 4 %t14, i32 2, ptr %m9)
  store ptr %m6, ptr %m5, align 8
  %t16 = getelementptr inbounds i8, ptr %m5, i64 8
  %t17 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr %t17, ptr %t16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m5, i64 16, i1 false)
  %t18 = call ptr @"??0Sum@@QEAA@V?$initializer_list@UL@@@std@@@Z"(ptr %v51, ptr %m10)
  %t19 = getelementptr inbounds i8, ptr %m6, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t19)
  call void @"??1L@@QEAA@XZ"(ptr %m6)
  call void @"??1L@@QEAA@XZ"(ptr %m9)
  call void @"??1L@@QEAA@XZ"(ptr %m8)
  call void @"??1L@@QEAA@XZ"(ptr %m7)
  %t20 = load i32, ptr %v51, align 4
  call void @"?mix@@YAXH@Z"(i32 %t20)
  %t21 = load i32, ptr @"?live@@3HA", align 4
  store i32 %t21, ptr %v52, align 4
  %t22 = load i32, ptr @"?h@@3IA", align 4
  store i32 %t22, ptr %v53, align 4
  store i32 0, ptr %v54, align 4
  store i32 1, ptr %v55, align 4
  br label %L1
L1:
  %t23 = load i32, ptr %v55, align 4
  %t24 = icmp slt i32 %t23, 16
  br i1 %t24, label %L2, label %L4
L2:
  %t25 = load i32, ptr %v55, align 4
  store i32 %t25, ptr @"?boom@@3HA", align 4
  store i32 0, ptr @"?live@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  %t26 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v56, i32 2)
          to label %L11 unwind label %L5
L11:
  %t27 = getelementptr inbounds i8, ptr %v56, i64 4
  %t28 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %t27, i32 3)
          to label %L12 unwind label %L5
L12:
  %t29 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t29, i8 0, i64 8, i1 false)
  %t30 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %t29, i32 4)
          to label %L13 unwind label %L5
L13:
  %t31 = getelementptr inbounds i8, ptr %t29, i64 4
  %t32 = invoke ptr @"??0L@@QEAA@XZ"(ptr %t31)
          to label %L14 unwind label %L5
L14:
  %t33 = getelementptr inbounds i8, ptr %v56, i64 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t34)
  call void @"??1L@@QEAA@XZ"(ptr %t33)
  %t35 = getelementptr inbounds i8, ptr %v56, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t35)
  call void @"??1L@@QEAA@XZ"(ptr %v56)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp7 to label %L6
L6:
  %t36 = load i32, ptr @"?live@@3HA", align 4
  %t37 = load i32, ptr %v54, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v54, align 4
  %t39 = load i32, ptr %v55, align 4
  store i32 %t39, ptr @"?boom@@3HA", align 4
  store i32 0, ptr @"?live@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  %t40 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v58, i32 2)
          to label %L15 unwind label %L8
L15:
  %t41 = getelementptr inbounds i8, ptr %v58, i64 4
  %t42 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %t41, i32 3)
          to label %L16 unwind label %L8
L16:
  %t43 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t43, i8 0, i64 8, i1 false)
  %t44 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %t43, i32 4)
          to label %L17 unwind label %L8
L17:
  %t45 = getelementptr inbounds i8, ptr %t43, i64 4
  %t46 = invoke ptr @"??0L@@QEAA@XZ"(ptr %t45)
          to label %L18 unwind label %L8
L18:
  %t47 = getelementptr inbounds i8, ptr %v58, i64 16
  %t48 = invoke ptr @"??0L@@QEAA@XZ"(ptr %t47)
          to label %L19 unwind label %L8
L19:
  call void @"??1Rows@@QEAA@XZ"(ptr %v58)
  br label %L9
L8:
  %cs8 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp10 to label %L9
L9:
  %t49 = load i32, ptr @"?live@@3HA", align 4
  %t50 = load i32, ptr %v54, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v54, align 4
  br label %L3
L3:
  %t52 = load i32, ptr %v55, align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr %v55, align 4
  br label %L1
L4:
  %t54 = load i32, ptr %v53, align 4
  %t55 = urem i32 %t54, 1000003
  %t56 = mul nsw i32 %t55, 100
  %t57 = load i32, ptr %v54, align 4
  %t58 = mul nsw i32 %t57, 10
  %t59 = add nsw i32 %t56, %t58
  %t60 = load i32, ptr %v52, align 4
  %t61 = add nsw i32 %t59, %t60
  ret i32 %t61
}

define linkonce_odr dso_local void @"??1Rows@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t2)
  call void @"??1L@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %this, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t3)
  call void @"??1L@@QEAA@XZ"(ptr %this)
  ret void
}

$"??1Rows@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?made@L@@QEAAXXZ"(ptr %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0L@@QEAA@H@Z" = comdat any

define internal void @"?part@@YA?AUL@@HAEBU1@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, ptr %a1) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  store i32 %a0, ptr %v36, align 4
  store ptr %a1, ptr %v37, align 8
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 %t3)
  ret void
}

define linkonce_odr dso_local ptr @"??0Sum@@QEAA@V?$initializer_list@UL@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UL@@@std@@QEBAPEBUL@@XZ"(ptr %t2)
  store ptr %t3, ptr %m0, align 8
  %t4 = call ptr @"?end@?$initializer_list@UL@@@std@@QEBAPEBUL@@XZ"(ptr %t2)
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v44, align 8
  %t9 = load ptr, ptr %v44, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = load i32, ptr %t16, align 4
  call void @"?mix@@YAXH@Z"(i32 %t17)
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0Sum@@QEAA@V?$initializer_list@UL@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  call void @"?mix@@YAXH@Z"(i32 %t4)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define internal void @"?mix@@YAXH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v24, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3IA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?made@L@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?made@L@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?boom@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?boom@@3HA", align 4
  %t2 = load i32, ptr @"?boom@@3HA", align 4
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  call void @"?mix@@YAXH@Z"(i32 %t7)
  ret void
}

$"?made@L@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UL@@@std@@QEBAPEBUL@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UL@@@std@@QEBAPEBUL@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UL@@@std@@QEBAPEBUL@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UL@@@std@@QEBAPEBUL@@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

