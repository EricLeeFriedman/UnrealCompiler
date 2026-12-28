target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?get@?$Traits@W4Kind@attr@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = call i32 @"?help@?$Traits@W4Kind@attr@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?more@?$Traits@W4Kind@attr@lib@@@in@match@lib@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  %t1 = call i32 @"?help@?$Traits@W4Kind@attr@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?get@?$Traits@UC@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  %t1 = call i32 @"?help@?$Traits@UC@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 2
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 8
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?more@?$Traits@UC@lib@@@in@match@lib@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = call i32 @"?help@?$Traits@UC@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?get@?$Traits@UB@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) {
L0:
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = call i32 @"?help@?$Traits@UB@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define dso_local i32 @"?more@?$Traits@UB@lib@@@in@match@lib@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  %t1 = call i32 @"?help@?$Traits@UB@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?get@?$Traits@UA@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) {
L0:
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  %t0 = load i32, ptr %v105, align 4
  %t1 = call i32 @"?help@?$Traits@UA@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define dso_local i32 @"?more@?$Traits@UA@lib@@@in@match@lib@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  %t1 = call i32 @"?help@?$Traits@UA@lib@@@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?get@?$Traits@_N@in@match@lib@@SAHH@Z"(i32 %a0) {
L0:
  %v109 = alloca i32, align 4
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = call i32 @"?help@?$Traits@_N@in@match@lib@@SAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$both@W4Kind@attr@lib@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"??$both@UA@lib@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 7
  %t5 = call i32 @"??$both@UB@lib@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 7
  %t8 = call i32 @"??$both@UC@lib@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?get@?$Traits@_N@in@match@lib@@SAHH@Z"(i32 1)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?help@?$Traits@W4Kind@attr@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

$"?help@?$Traits@W4Kind@attr@lib@@@in@match@lib@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?help@?$Traits@UC@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = mul nsw i32 %t0, 13
  ret i32 %t1
}

$"?help@?$Traits@UC@lib@@@in@match@lib@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?help@?$Traits@UB@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = mul nsw i32 %t0, 11
  ret i32 %t1
}

$"?help@?$Traits@UB@lib@@@in@match@lib@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?help@?$Traits@UA@lib@@@in@match@lib@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = mul nsw i32 %t0, 7
  ret i32 %t1
}

$"?help@?$Traits@UA@lib@@@in@match@lib@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?help@?$Traits@_N@in@match@lib@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?help@?$Traits@_N@in@match@lib@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@W4Kind@attr@lib@@@@YAHXZ"() comdat {
L0:
  %v114 = alloca [4 x i8], align 4
  store i32 4, ptr %v114, align 4
  %t0 = call i32 @"?get@?$Traits@W4Kind@attr@lib@@@in@match@lib@@SAHH@Z"(i32 2)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?more@?$Traits@W4Kind@attr@lib@@@in@match@lib@@QEBAHH@Z"(ptr %v114, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$both@W4Kind@attr@lib@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UA@lib@@@@YAHXZ"() comdat {
L0:
  %v114 = alloca [8 x i8], align 4
  store i32 1, ptr %v114, align 4
  %t0 = getelementptr inbounds i8, ptr %v114, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = call i32 @"?get@?$Traits@UA@lib@@@in@match@lib@@SAHH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"?more@?$Traits@UA@lib@@@in@match@lib@@QEBAHH@Z"(ptr %v114, i32 3)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$both@UA@lib@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UB@lib@@@@YAHXZ"() comdat {
L0:
  %v114 = alloca [12 x i8], align 4
  store i32 1, ptr %v114, align 4
  %t0 = getelementptr inbounds i8, ptr %v114, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v114, i64 8
  store i32 8, ptr %t1, align 4
  %t2 = call i32 @"?get@?$Traits@UB@lib@@@in@match@lib@@SAHH@Z"(i32 2)
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?more@?$Traits@UB@lib@@@in@match@lib@@QEBAHH@Z"(ptr %v114, i32 3)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$both@UB@lib@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UC@lib@@@@YAHXZ"() comdat {
L0:
  %v114 = alloca [4 x i8], align 4
  store i32 9, ptr %v114, align 4
  %t0 = call i32 @"?get@?$Traits@UC@lib@@@in@match@lib@@SAHH@Z"(i32 2)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?more@?$Traits@UC@lib@@@in@match@lib@@QEBAHH@Z"(ptr %v114, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$both@UC@lib@@@@YAHXZ" = comdat any

