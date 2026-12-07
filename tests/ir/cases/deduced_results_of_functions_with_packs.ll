target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?q1@@YAHAEBU?$Tup@$$V@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  store i32 3, ptr %m0, align 4
  %t1 = call i32 @"??$After@A6AHHH@ZH@?$Base@H$$V@@QEGBA?A_TA6AHHH@Z$$QEAH@Z"(ptr %t0, ptr @"?add@@YAHHH@Z", ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?q2@@YAHAEAU?$Tup@H@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  store i32 4, ptr %m0, align 4
  %t1 = call i32 @"??$After@A6AHHH@ZH@?$Base@HH@@QEGAA?A_TA6AHHH@Z$$QEAH@Z"(ptr %t0, ptr @"?add@@YAHHH@Z", ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?q3@@YAHAEAU?$Tup@H@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  store i32 5, ptr %m0, align 4
  %t1 = call i32 @"??$After@A6AHHH@ZH@?$Base@HH@@QEHAA?A_TA6AHHH@Z$$QEAH@Z"(ptr %t0, ptr @"?add@@YAHHH@Z", ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run_first@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  store i32 10, ptr %v76, align 4
  store i32 20, ptr %v77, align 4
  %t0 = call i32 @"?q1@@YAHAEBU?$Tup@$$V@@@Z"(ptr %v76)
  %t1 = call i32 @"?q2@@YAHAEAU?$Tup@H@@@Z"(ptr %v77)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?q3@@YAHAEAU?$Tup@H@@@Z"(ptr %v77)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?q4@@YAHAEAUB4@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  store i32 3, ptr %m0, align 4
  %t1 = call i32 @"??$After@A6AHHH@ZH@B4@@QEAAHA6AHHH@Z$$QEAH@Z"(ptr %t0, ptr @"?add@@YAHHH@Z", ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?q6@@YAHAEAUB6@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  store i32 3, ptr %m0, align 4
  store i32 4, ptr %m1, align 4
  %t1 = call i32 @"??$After@A6AHHH@ZHH@B6@@QEAA?A_TA6AHHH@Z$$QEAH1@Z"(ptr %t0, ptr @"?add@@YAHHH@Z", ptr %m0, ptr %m1)
  ret i32 %t1
}

define dso_local i32 @"?q7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  store i32 3, ptr %m0, align 4
  store i32 4, ptr %m1, align 4
  %t0 = call i32 @"??$free6@A6AHHH@ZHH@@YA?A_TA6AHHH@Z$$QEAH1@Z"(ptr @"?add@@YAHHH@Z", ptr %m0, ptr %m1)
  ret i32 %t0
}

define dso_local i32 @"?q8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"??$free8@A6AHHH@ZH@@YA?A_TA6AHHH@Z$$QEAH@Z"(ptr @"?add@@YAHHH@Z", ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?q9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$free9@A6AHHH@ZHH@@YA?A_PA6AHHH@ZHH@Z"(ptr @"?add@@YAHHH@Z", i32 3, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v122, i8 0, i64 4, i1 false)
  store i32 5, ptr %v122, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v123, i8 0, i64 4, i1 false)
  store i32 6, ptr %v123, align 4
  %t0 = call i32 @"?q4@@YAHAEAUB4@@@Z"(ptr %v122)
  %t1 = call i32 @"?q6@@YAHAEAUB6@@@Z"(ptr %v123)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?q7@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?q8@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?q9@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?run_first@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"?add@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  store i32 %a1, ptr %v67, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = load i32, ptr %v67, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?add@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$After@A6AHHH@ZH@?$Base@H$$V@@QEGBA?A_TA6AHHH@Z$$QEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v125, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"??$Invoke@A6AHHH@ZHAEBH@@YAHA6AHHH@Z$$QEAHAEBH@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret i32 %t3
}

$"??$After@A6AHHH@ZH@?$Base@H$$V@@QEGBA?A_TA6AHHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$After@A6AHHH@ZH@?$Base@HH@@QEGAA?A_TA6AHHH@Z$$QEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v125, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"??$Invoke@A6AHHH@ZHAEAH@@YAHA6AHHH@Z$$QEAHAEAH@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret i32 %t3
}

$"??$After@A6AHHH@ZH@?$Base@HH@@QEGAA?A_TA6AHHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$After@A6AHHH@ZH@?$Base@HH@@QEHAA?A_TA6AHHH@Z$$QEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v125, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"??$Invoke@A6AHHH@ZHH@@YAHA6AHHH@Z$$QEAH1@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret i32 %t3
}

$"??$After@A6AHHH@ZH@?$Base@HH@@QEHAA?A_TA6AHHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$After@A6AHHH@ZH@B4@@QEAAHA6AHHH@Z$$QEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v125, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t0(i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$After@A6AHHH@ZH@B4@@QEAAHA6AHHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$After@A6AHHH@ZHH@B6@@QEAA?A_TA6AHHH@Z$$QEAH1@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v94, align 8
  store ptr %a1, ptr %v125, align 8
  store ptr %a2, ptr %v126, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v126, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t0(i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$After@A6AHHH@ZHH@B6@@QEAA?A_TA6AHHH@Z$$QEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$free6@A6AHHH@ZHH@@YA?A_TA6AHHH@Z$$QEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v102 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  store ptr %a1, ptr %v125, align 8
  store ptr %a2, ptr %v126, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v126, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t0(i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$free6@A6AHHH@ZHH@@YA?A_TA6AHHH@Z$$QEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$free8@A6AHHH@ZH@@YA?A_TA6AHHH@Z$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  store ptr %a1, ptr %v110, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load ptr, ptr %v110, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2, i32 1)
  ret i32 %t3
}

$"??$free8@A6AHHH@ZH@@YA?A_TA6AHHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$free9@A6AHHH@ZHH@@YA?A_PA6AHHH@ZHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v116 = alloca ptr, align 8
  %v125 = alloca i32, align 4
  %v126 = alloca i32, align 4
  store ptr %a0, ptr %v116, align 8
  store i32 %a1, ptr %v125, align 4
  store i32 %a2, ptr %v126, align 4
  %t0 = load ptr, ptr %v116, align 8
  %t1 = load i32, ptr %v125, align 4
  %t2 = load i32, ptr %v126, align 4
  %t3 = call i32 %t0(i32 %t1, i32 %t2)
  ret i32 %t3
}

$"??$free9@A6AHHH@ZHH@@YA?A_PA6AHHH@ZHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@A6AHHH@ZHAEBH@@YAHA6AHHH@Z$$QEAHAEBH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v125, align 8
  store ptr %a2, ptr %v126, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v126, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t0(i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$Invoke@A6AHHH@ZHAEBH@@YAHA6AHHH@Z$$QEAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@A6AHHH@ZHAEAH@@YAHA6AHHH@Z$$QEAHAEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v125, align 8
  store ptr %a2, ptr %v126, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v126, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t0(i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$Invoke@A6AHHH@ZHAEAH@@YAHA6AHHH@Z$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@A6AHHH@ZHH@@YAHA6AHHH@Z$$QEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v125, align 8
  store ptr %a2, ptr %v126, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v125, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v126, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t0(i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$Invoke@A6AHHH@ZHH@@YAHA6AHHH@Z$$QEAH1@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

