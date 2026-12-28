target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?log@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local void @"?by_return@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v29, i32 1)
  %t1 = invoke ptr @"??0T@@QEAA@H@Z"(ptr %v30, i32 2)
          to label %L5 unwind label %L1
L5:
  %t2 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 3)
          to label %L6 unwind label %L1
L6:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L7 unwind label %L1
L7:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v31]
  call void @"?log@@YAXH@Z"(i32 50) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L4
L4:
  call void @"??1T@@QEAA@XZ"(ptr %v29)
  ret void
L2:
  call void @"??1T@@QEAA@XZ"(ptr %v29)
  ret void
}

define dso_local void @"?by_break@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v33, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v34, i32 4)
  %t3 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 5)
          to label %L9 unwind label %L5
L9:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L10 unwind label %L5
L10:
  unreachable
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0?AUX@@@8", i32 0, ptr %v35]
  %t4 = call ptr @"??0T@@QEAA@H@Z"(ptr %v36, i32 6) [ "funclet"(token %cp7) ]
  call void @"?log@@YAXH@Z"(i32 51) [ "funclet"(token %cp7) ]
  call void @"??1T@@QEAA@XZ"(ptr %v36) [ "funclet"(token %cp7) ]
  call void @"??1X@@QEAA@XZ"(ptr %v35) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L8
L8:
  call void @"??1T@@QEAA@XZ"(ptr %v34)
  br label %L4
L6:
  call void @"??1T@@QEAA@XZ"(ptr %v34)
  br label %L3
L3:
  %t5 = load i32, ptr %v33, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v33, align 4
  br label %L1
L4:
  ret void
}

define dso_local void @"?by_continue@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca ptr, align 8
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v39, i32 7)
  %t3 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 8)
          to label %L9 unwind label %L5
L9:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L10 unwind label %L5
L10:
  unreachable
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v40]
  call void @"?log@@YAXH@Z"(i32 52) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L8
L8:
  call void @"??1T@@QEAA@XZ"(ptr %v39)
  br label %L3
L6:
  call void @"??1T@@QEAA@XZ"(ptr %v39)
  br label %L3
L3:
  %t4 = load i32, ptr %v38, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v38, align 4
  br label %L1
L4:
  ret void
}

define dso_local void @"?by_goto@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca ptr, align 8
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v42, i32 9)
  %t1 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 10)
          to label %L6 unwind label %L1
L6:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L7 unwind label %L1
L7:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v43]
  call void @"?log@@YAXH@Z"(i32 53) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L5
L5:
  call void @"??1T@@QEAA@XZ"(ptr %v42)
  br label %L4
L2:
  call void @"??1T@@QEAA@XZ"(ptr %v42)
  br label %L4
L4:
  call void @"?log@@YAXH@Z"(i32 54)
  ret void
}

define dso_local void @"?in_switch@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v45, i32 11)
  switch i32 1, label %L1 [
    i32 1, label %L2
  ]
L2:
  %t1 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 12)
          to label %L9 unwind label %L3
L9:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L10 unwind label %L3
L10:
  unreachable
L3:
  %cs3 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v46]
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L6, label %L7
L6:
  catchret from %cp5 to label %L8
L8:
  call void @"??1T@@QEAA@XZ"(ptr %v45)
  ret void
L7:
  catchret from %cp5 to label %L4
L4:
  br label %L1
L1:
  call void @"??1T@@QEAA@XZ"(ptr %v45)
  ret void
}

define dso_local void @"?nested@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca ptr, align 8
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v48, i32 13)
  %t1 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 14)
          to label %L14 unwind label %L3
L14:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L15 unwind label %L3
L15:
  unreachable
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v49]
  %t2 = invoke ptr @"??0T@@QEAA@H@Z"(ptr %v50, i32 15) [ "funclet"(token %cp5) ]
          to label %L16 unwind label %L1
L16:
  %t3 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m1, i32 16) [ "funclet"(token %cp5) ]
          to label %L17 unwind label %L6
L17:
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TI1?AUX@@") [ "funclet"(token %cp5) ]
          to label %L18 unwind label %L6
L18:
  unreachable
L6:
  %cs6 = catchswitch within %cp5 [label %L8] unwind label %L1
L8:
  %cp8 = catchpad within %cs6 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v51]
  %t4 = load ptr, ptr %v51, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp sgt i32 %t5, 0
  br i1 %t6, label %L9, label %L10
L9:
  catchret from %cp8 to label %L11
L11:
  call void @"??1T@@QEAA@XZ"(ptr %v50) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L12
L12:
  call void @"??1T@@QEAA@XZ"(ptr %v48)
  ret void
L10:
  catchret from %cp8 to label %L7
L7:
  call void @"??1T@@QEAA@XZ"(ptr %v50) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L4
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L13] unwind to caller
L13:
  %cp13 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  catchret from %cp13 to label %L2
L2:
  call void @"??1T@@QEAA@XZ"(ptr %v48)
  ret void
}

define dso_local i32 @"?value@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v53, i32 17)
  %t1 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 18)
          to label %L5 unwind label %L1
L5:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L6 unwind label %L1
L6:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v54]
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v55, i32 19) [ "funclet"(token %cp3) ]
  %t3 = load ptr, ptr %v54, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v55) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L4
L4:
  call void @"??1T@@QEAA@XZ"(ptr %v53)
  ret i32 %t4
L2:
  call void @"??1T@@QEAA@XZ"(ptr %v53)
  ret i32 0
}

define dso_local void @"?object@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca i32, align 4
  %v60 = alloca ptr, align 8
  %v61 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v58, i32 20)
  store i32 0, ptr %v59, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v59, align 4
  %t2 = icmp slt i32 %t1, 2
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = invoke ptr @"??0X@@QEAA@H@Z"(ptr %m0, i32 21)
          to label %L14 unwind label %L5
L14:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUX@@")
          to label %L15 unwind label %L5
L15:
  unreachable
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0?AUX@@@8", i32 8, ptr %v60]
  %t4 = call ptr @"??0T@@QEAA@H@Z"(ptr %v61, i32 22) [ "funclet"(token %cp7) ]
  %t5 = load i32, ptr %v56, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L8, label %L9
L8:
  %t7 = load ptr, ptr %v60, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t8) [ "funclet"(token %cp7) ]
  call void @"??1T@@QEAA@XZ"(ptr %v61) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L12
L12:
  call void @"??1T@@QEAA@XZ"(ptr %v58)
  ret void
L9:
  %t10 = load i32, ptr %v59, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v58, align 4
  store i32 %t12, ptr %ret, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v61) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L13
L13:
  call void @"??1T@@QEAA@XZ"(ptr %v58)
  ret void
L11:
  call void @"??1T@@QEAA@XZ"(ptr %v61) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L6
L6:
  br label %L3
L3:
  %t13 = load i32, ptr %v59, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v59, align 4
  br label %L1
L4:
  %t15 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 23)
  call void @"??1T@@QEAA@XZ"(ptr %v58)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @"?by_return@@YAXXZ"()
  call void @"?log@@YAXH@Z"(i32 60)
  call void @"?by_break@@YAXXZ"()
  call void @"?log@@YAXH@Z"(i32 61)
  call void @"?by_continue@@YAXXZ"()
  call void @"?log@@YAXH@Z"(i32 62)
  call void @"?by_goto@@YAXXZ"()
  call void @"?log@@YAXH@Z"(i32 63)
  call void @"?in_switch@@YAXXZ"()
  call void @"?log@@YAXH@Z"(i32 64)
  call void @"?nested@@YAXXZ"()
  call void @"?log@@YAXH@Z"(i32 65)
  %t0 = call i32 @"?value@@YAHXZ"()
  call void @"?log@@YAXH@Z"(i32 %t0)
  call void @"?log@@YAXH@Z"(i32 66)
  call void @"?object@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t1 = load i32, ptr %m0, align 4
  call void @"?log@@YAXH@Z"(i32 %t1)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"?object@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 0)
  %t2 = load i32, ptr %m1, align 4
  call void @"?log@@YAXH@Z"(i32 %t2)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  %t3 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 90)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0X@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 40
  call void @"?log@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0X@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?log@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUX@@@8" = comdat any

@"??_R0?AUX@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUX@@\00" }, comdat

$"_CT??_R0?AUX@@@8??0X@@QEAA@AEBU0@@Z4" = comdat any

@"_CT??_R0?AUX@@@8??0X@@QEAA@AEBU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUX@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0X@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUX@@" = comdat any

@"_CTA1?AUX@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUX@@@8??0X@@QEAA@AEBU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUX@@" = comdat any

@"_TI1?AUX@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1X@@QEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUX@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

