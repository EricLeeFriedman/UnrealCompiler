target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?dep@@YAHAEAUA@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 1
}

define dso_local i32 @"?dep@@YAHAEAUA@@AEAUB@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  ret i32 2
}

define dso_local i32 @"?one@@YAHAEAUA@@AEAUB@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  store i32 100, ptr %v45, align 4
  %t0 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t1 = call i32 @"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@AEAH_N@Z"(ptr %m0, ptr %v45, i1 zeroext false)
  %t2 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.1)
  %t3 = call i32 @"??$on@$1?one@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@@Z"(ptr %m1)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.2)
  %t6 = call i32 @"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z$1?one@@YAH01@Z@@YAHAEBUS@@@Z"(ptr %m2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@AEAH_N@Z"(ptr %a0, ptr %a1, i1 zeroext %a2) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i8, align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v31, align 1
  %t1 = call i32 @"?dep@@YAHAEAUA@@AEAUB@@@Z"(ptr %v34, ptr %v35)
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@AEAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$on@$1?one@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 30, ptr %v40, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$on@$1?one@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@AEAH_N@Z"(ptr %t0, ptr %v40, i1 zeroext false)
  ret i32 %t1
}

$"??$on@$1?one@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z$1?one@@YAH01@Z@@YAHAEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 30, ptr %v40, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z$1?one@@YAH01@Z@@YAHAEBUS@@AEAH_N@Z"(ptr %t0, ptr %v40, i1 zeroext false)
  ret i32 %t1
}

$"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z$1?one@@YAH01@Z@@YAHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$on@$1?one@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@AEAH_N@Z"(ptr %a0, ptr %a1, i1 zeroext %a2) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i8, align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v31, align 1
  %t1 = call i32 @"?one@@YAHAEAUA@@AEAUB@@@Z"(ptr %v34, ptr %v35)
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$on@$1?one@@YAHAEAUA@@AEAUB@@@Z@@YAHAEBUS@@AEAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z$1?one@@YAH01@Z@@YAHAEBUS@@AEAH_N@Z"(ptr %a0, ptr %a1, i1 zeroext %a2) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i8, align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v31, align 1
  %t1 = call i32 @"?dep@@YAHAEAUA@@AEAUB@@@Z"(ptr %v34, ptr %v35)
  %t2 = call i32 @"?one@@YAHAEAUA@@AEAUB@@@Z"(ptr %v34, ptr %v35)
  %t3 = load ptr, ptr %v30, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$on@$1?dep@@YAHAEAUA@@AEAUB@@@Z$1?one@@YAH01@Z@@YAHAEBUS@@AEAH_N@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"z\00", align 1

