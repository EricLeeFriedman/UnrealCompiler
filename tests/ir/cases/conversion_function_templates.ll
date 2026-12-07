target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i16, align 2
  %v50 = alloca [16 x i8], align 8
  store i32 3, ptr %v48, align 4
  %t0 = trunc i32 4 to i16
  store i16 %t0, ptr %v49, align 2
  %t1 = call ptr @"??0?$Init@AEBHAEBF@@QEAA@AEBHAEBF@Z"(ptr %m0, ptr %v48, ptr %v49)
  call void @"??$?B_JH@?$Init@AEBHAEBF@@QEBA?AU?$Pair@_JH@@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %v50)
  %t2 = load i64, ptr %v50, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v50, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i16, align 2
  %v54 = alloca [16 x i8], align 8
  store i32 3, ptr %v52, align 4
  %t0 = trunc i32 4 to i16
  store i16 %t0, ptr %v53, align 2
  %t1 = call ptr @"??0?$Init@AEBHAEBF@@QEAA@AEBHAEBF@Z"(ptr %m0, ptr %v52, ptr %v53)
  call void @"??$?B_JH@?$Init@AEBHAEBF@@QEBA?AU?$Pair@_JH@@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %v54)
  %t2 = load i64, ptr %v54, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v54, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v56 = alloca i32, align 4
  %v57 = alloca i16, align 2
  %v58 = alloca [24 x i8], align 8
  store i32 5, ptr %v56, align 4
  %t0 = trunc i32 6 to i16
  store i16 %t0, ptr %v57, align 2
  %t1 = call ptr @"??0?$Init@AEBHAEBF@@QEAA@AEBHAEBF@Z"(ptr %m0, ptr %v56, ptr %v57)
  %t2 = call ptr @"??$?0U?$Init@AEBHAEBF@@@Elem@@QEAA@$$QEAU?$Init@AEBHAEBF@@@Z"(ptr %v58, ptr %m0)
  %t3 = load i64, ptr %v58, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = getelementptr inbounds i8, ptr %v58, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = getelementptr inbounds i8, ptr %v58, i64 16
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r1@@YAHXZ"()
  %t1 = call i32 @"?r2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$Init@AEBHAEBF@@QEAA@AEBHAEBF@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v33, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Init@AEBHAEBF@@QEAA@AEBHAEBF@Z" = comdat any

define linkonce_odr dso_local void @"??$?B_JH@?$Init@AEBHAEBF@@QEBA?AU?$Pair@_JH@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i16, ptr %t6, align 2
  %t8 = sext i16 %t7 to i32
  %t9 = call ptr @"??0?$Pair@_JH@@QEAA@_JH@Z"(ptr %ret, i64 %t3, i32 %t8)
  ret void
}

$"??$?B_JH@?$Init@AEBHAEBF@@QEBA?AU?$Pair@_JH@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$Init@AEBHAEBF@@@Elem@@QEAA@$$QEAU?$Init@AEBHAEBF@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v61, align 8
  call void @"??$?B_JH@?$Init@AEBHAEBF@@QEBA?AU?$Pair@_JH@@XZ"(ptr %t2, ptr sret([16 x i8]) align 8 %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0U?$Init@AEBHAEBF@@@Elem@@QEAA@$$QEAU?$Init@AEBHAEBF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@_JH@@QEAA@_JH@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i64, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v18, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@_JH@@QEAA@_JH@Z" = comdat any

