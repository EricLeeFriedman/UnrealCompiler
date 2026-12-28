target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cnt@@3HA" = internal global i32 0, align 4

@"?lim@@3HA" = internal global i32 0, align 4

@"?h@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [8 x i8], align 8
  %v46 = alloca i32, align 4
  %v47 = alloca [3 x [4 x i8]], align 4
  %v48 = alloca i32, align 4
  %v49 = alloca [2 x [2 x [4 x i8]]], align 4
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store i32 0, ptr @"?h@@3IA", align 4
  store i32 1, ptr @"?lim@@3HA", align 4
  br label %L1
L1:
  %t0 = load i32, ptr @"?lim@@3HA", align 4
  %t1 = icmp slt i32 %t0, 14
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t2 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m2, i32 10)
          to label %L22 unwind label %L5
L22:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %m1, i32 1, ptr %m2)
          to label %L23 unwind label %L5
L23:
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m3, i32 20)
          to label %L24 unwind label %L5
L24:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t3, i32 2, ptr %m3)
          to label %L25 unwind label %L5
L25:
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %t5, i32 3)
          to label %L26 unwind label %L5
L26:
  store ptr %m1, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t8, ptr %t7, align 8
  invoke void @"?take@@YAXV?$initializer_list@UX@@@std@@@Z"(ptr %m0)
          to label %L27 unwind label %L5
L27:
  %t9 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @"??1X@@QEAA@XZ"(ptr %t9)
  %t10 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1X@@QEAA@XZ"(ptr %t10)
  call void @"??1X@@QEAA@XZ"(ptr %m1)
  call void @"??1Tm@@QEAA@XZ"(ptr %m3)
  call void @"??1Tm@@QEAA@XZ"(ptr %m2)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v46]
  %t11 = load i32, ptr %v46, align 4
  call void @"?mix@@YAXH@Z"(i32 %t11) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L6
L6:
  store i32 0, ptr @"?cnt@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 12, i1 false)
  %t12 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m4, i32 10)
          to label %L28 unwind label %L8
L28:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %v47, i32 1, ptr %m4)
          to label %L29 unwind label %L8
L29:
  %t13 = getelementptr inbounds i8, ptr %v47, i64 4
  %t14 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m5, i32 20)
          to label %L30 unwind label %L8
L30:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t13, i32 2, ptr %m5)
          to label %L31 unwind label %L8
L31:
  %t15 = getelementptr inbounds i8, ptr %v47, i64 8
  %t16 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %t15, i32 3)
          to label %L32 unwind label %L8
L32:
  call void @"??1Tm@@QEAA@XZ"(ptr %m5)
  call void @"??1Tm@@QEAA@XZ"(ptr %m4)
  %t17 = getelementptr inbounds i8, ptr %v47, i64 8
  call void @"??1X@@QEAA@XZ"(ptr %t17)
  %t18 = getelementptr inbounds i8, ptr %v47, i64 4
  call void @"??1X@@QEAA@XZ"(ptr %t18)
  call void @"??1X@@QEAA@XZ"(ptr %v47)
  br label %L9
L8:
  %cs8 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr @"??_R0H@8", i32 0, ptr %v48]
  %t19 = load i32, ptr %v48, align 4
  call void @"?mix@@YAXH@Z"(i32 %t19) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L9
L9:
  store i32 0, ptr @"?cnt@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 8, i1 false)
  %t20 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m6, i32 10)
          to label %L33 unwind label %L11
L33:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %v49, i32 1, ptr %m6)
          to label %L34 unwind label %L11
L34:
  %t21 = getelementptr inbounds i8, ptr %v49, i64 4
  %t22 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m7, i32 20)
          to label %L35 unwind label %L11
L35:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t21, i32 2, ptr %m7)
          to label %L36 unwind label %L11
L36:
  %t23 = getelementptr inbounds i8, ptr %v49, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t23, i8 0, i64 8, i1 false)
  %t24 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m8, i32 30)
          to label %L37 unwind label %L11
L37:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t23, i32 3, ptr %m8)
          to label %L38 unwind label %L11
L38:
  %t25 = getelementptr inbounds i8, ptr %t23, i64 4
  %t26 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m9, i32 40)
          to label %L39 unwind label %L11
L39:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t25, i32 4, ptr %m9)
          to label %L40 unwind label %L11
L40:
  call void @"??1Tm@@QEAA@XZ"(ptr %m9)
  call void @"??1Tm@@QEAA@XZ"(ptr %m8)
  call void @"??1Tm@@QEAA@XZ"(ptr %m7)
  call void @"??1Tm@@QEAA@XZ"(ptr %m6)
  %t27 = getelementptr inbounds i8, ptr %v49, i64 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  call void @"??1X@@QEAA@XZ"(ptr %t28)
  call void @"??1X@@QEAA@XZ"(ptr %t27)
  %t29 = getelementptr inbounds i8, ptr %v49, i64 4
  call void @"??1X@@QEAA@XZ"(ptr %t29)
  call void @"??1X@@QEAA@XZ"(ptr %v49)
  br label %L12
L11:
  %cs11 = catchswitch within none [label %L13] unwind to caller
L13:
  %cp13 = catchpad within %cs11 [ptr @"??_R0H@8", i32 0, ptr %v50]
  %t30 = load i32, ptr %v50, align 4
  call void @"?mix@@YAXH@Z"(i32 %t30) [ "funclet"(token %cp13) ]
  catchret from %cp13 to label %L12
L12:
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t31 = sext i32 3 to i64
  %t32 = invoke noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 20)
          to label %L41 unwind label %L14
L41:
  %t33 = getelementptr inbounds i8, ptr %t32, i64 8
  store i64 3, ptr %t32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t33, i8 0, i64 12, i1 false)
  %t34 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m10, i32 10)
          to label %L42 unwind label %L14
L42:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t33, i32 1, ptr %m10)
          to label %L43 unwind label %L14
L43:
  %t35 = getelementptr inbounds i8, ptr %t33, i64 4
  %t36 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m11, i32 20)
          to label %L44 unwind label %L14
L44:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t35, i32 2, ptr %m11)
          to label %L45 unwind label %L14
L45:
  %t37 = getelementptr inbounds i8, ptr %t33, i64 8
  %t38 = invoke ptr @"??0Tm@@QEAA@H@Z"(ptr %m12, i32 30)
          to label %L46 unwind label %L14
L46:
  invoke void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %t37, i32 3, ptr %m12)
          to label %L47 unwind label %L14
L47:
  store ptr %t33, ptr %v51, align 8
  call void @"??1Tm@@QEAA@XZ"(ptr %m12)
  call void @"??1Tm@@QEAA@XZ"(ptr %m11)
  call void @"??1Tm@@QEAA@XZ"(ptr %m10)
  %t39 = load ptr, ptr %v51, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L16, label %L17
L16:
  %t41 = getelementptr inbounds i8, ptr %t39, i64 -8
  %t42 = load i64, ptr %t41, align 8
  store i64 %t42, ptr %m13, align 8
  br label %L18
L18:
  %t43 = load i64, ptr %m13, align 8
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %L19, label %L20
L19:
  %t45 = sub i64 %t43, 1
  store i64 %t45, ptr %m13, align 8
  %t46 = getelementptr inbounds [4 x i8], ptr %t39, i64 %t45
  call void @"??1X@@QEAA@XZ"(ptr %t46)
  br label %L18
L20:
  %t47 = mul i64 %t42, 4
  %t48 = add i64 %t47, 8
  invoke void @"??_V@YAXPEAX_K@Z"(ptr %t41, i64 %t48)
          to label %L48 unwind label %L14
L48:
  br label %L17
L17:
  br label %L15
L14:
  %cs14 = catchswitch within none [label %L21] unwind to caller
L21:
  %cp21 = catchpad within %cs14 [ptr @"??_R0H@8", i32 0, ptr %v52]
  %t49 = load i32, ptr %v52, align 4
  call void @"?mix@@YAXH@Z"(i32 %t49) [ "funclet"(token %cp21) ]
  catchret from %cp21 to label %L15
L15:
  br label %L3
L3:
  %t50 = load i32, ptr @"?lim@@3HA", align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr @"?lim@@3HA", align 4
  br label %L1
L4:
  %t52 = load i32, ptr @"?h@@3IA", align 4
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0Tm@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v37, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v37, align 4
  call void @"?may@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Tm@@QEAA@H@Z" = comdat any

define internal void @"?mk@@YA?AUX@@HAEBUTm@@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, ptr %a1) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  store i32 %a0, ptr %v40, align 4
  store ptr %a1, ptr %v41, align 8
  %t0 = load i32, ptr %v40, align 4
  %t1 = call ptr @"??0X@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define linkonce_odr dso_local ptr @"??0X@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v31, align 4
  call void @"?may@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0X@@QEAA@H@Z" = comdat any

define internal void @"?take@@YAXV?$initializer_list@UX@@@std@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  call void @"?may@@YAXH@Z"(i32 5)
  ret void
}

define linkonce_odr dso_local void @"??1X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  call void @"?mix@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Tm@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2000
  call void @"?mix@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Tm@@QEAA@XZ" = comdat any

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

define internal void @"?may@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  %t2 = load i32, ptr @"?cnt@@3HA", align 4
  %t3 = load i32, ptr @"?lim@@3HA", align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v26, align 4
  store i32 %t5, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t6 = load i32, ptr %v26, align 4
  call void @"?mix@@YAXH@Z"(i32 %t6)
  ret void
}

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

