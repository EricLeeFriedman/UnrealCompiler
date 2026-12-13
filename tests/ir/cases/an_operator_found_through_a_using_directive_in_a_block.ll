target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??Hinternal2@testing@@YAHUZ@01@H@Z"(i8 %a0, i32 %a1) {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  store i8 %a0, ptr %v36, align 1
  store i32 %a1, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?P3@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %v44, align 8
  %t2 = call ptr @"??$?6DU?$char_traits@D@std@@US2@sc@@@internal2@testing@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@AEAV23@AEBUS2@sc@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v45, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?P5@@YAHPEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@H@Z"(ptr %t0, i32 5)
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?P6@q@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  store ptr %a1, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load ptr, ptr %v53, align 8
  %t2 = call ptr @"??$?6DU?$char_traits@D@std@@US2@sc@@@internal2@testing@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@AEAV23@AEBUS2@sc@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v54, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?Later@@YAHPEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = call ptr @"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@H@Z"(ptr %t0, i32 2)
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 4, i1 false)
  store i32 0, ptr %v66, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  store i32 1, ptr %v67, align 4
  %t0 = getelementptr inbounds i8, ptr %v67, i64 8
  store ptr null, ptr %t0, align 8
  %t1 = call i32 @"?P5@@YAHPEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %v66)
  %t2 = call i32 @"?P6@q@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %v67, ptr %v66)
  %t3 = call i32 @"?P3@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %v67, ptr %v66)
  %t4 = call i32 @"??$Print@US2@sc@@@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %v67, ptr %v66)
  %t5 = call i32 @"?Later@@YAHPEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %v66)
  %t6 = load i32, ptr %v66, align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??$?6DU?$char_traits@D@std@@US2@sc@@@internal2@testing@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@AEAV23@AEBUS2@sc@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v30, align 8
  ret ptr %t3
}

$"??$?6DU?$char_traits@D@std@@US2@sc@@@internal2@testing@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@AEAV23@AEBUS2@sc@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Print@US2@sc@@@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = call ptr @"??$?6DU?$char_traits@D@std@@US2@sc@@@internal2@testing@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@AEAV23@AEBUS2@sc@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$Print@US2@sc@@@@YAHAEBUS2@sc@@PEAV?$basic_ostream@DU?$char_traits@D@std@@@std@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

