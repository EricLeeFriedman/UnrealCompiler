target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v62 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 3, ptr %v62, align 4
  %t0 = call i32 @"?get@?$Box@H@@QEBAHXZ"(ptr %v62)
  %t1 = call i32 @"?count@?$Box@H@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$pick@H@?$Box@H@@QEBAHH@Z"(ptr %v62, i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$pick@D@?$Box@H@@QEBAHD@Z"(ptr %v62, i8 97)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$add@H@?$Box@H@@QEBAHH@Z"(ptr %v62, i32 4)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?get@?$Cup@H@@QEBAHXZ"(ptr %m0)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?get@?$Box@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Box@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$Box@H@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?count@?$Box@H@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H@?$Box@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  ret i32 10
}

$"??$pick@H@?$Box@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@D@?$Box@H@@QEBAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v46, align 1
  ret i32 20
}

$"??$pick@D@?$Box@H@@QEBAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$add@H@?$Box@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$add@H@?$Box@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Cup@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?get@?$Cup@H@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

