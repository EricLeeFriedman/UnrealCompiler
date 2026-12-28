target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cast_to@@3_NB" = dso_local constant i8 1, align 1

@"?made_of@@3_NB" = dso_local constant i8 1, align 1

@"?in_parentheses@@3_NB" = dso_local constant i8 1, align 1

@"?gives_one@@3_NB" = dso_local constant i8 1, align 1

@"?ends_what_lasts@@3_NB" = dso_local constant i8 0, align 1

define dso_local void @"?same@@YA?AUKept@@UMaker@@@Z"(ptr sret([4 x i8]) align 4 %ret, i8 %a0) {
L0:
  %v59 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v59, align 1
  call void @"??RMaker@@QEBA?AUKept@@H@Z"(ptr %v59, ptr sret([4 x i8]) align 4 %ret, i32 3)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  call void @"?same@@YA?AUKept@@UMaker@@@Z"(ptr sret([4 x i8]) align 4 %m1, i8 %t0)
  %t1 = load i32, ptr %m1, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"??$through@UMaker@@@@YAHUMaker@@@Z"(i8 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  call void @"??RMaker@@QEBA?AUKept@@H@Z"(ptr %m4, ptr sret([4 x i8]) align 4 %m3, i32 2)
  %t7 = load i32, ptr %m3, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"??RMaker@@QEBA?AUKept@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = call ptr @"??0Kept@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

$"??RMaker@@QEBA?AUKept@@H@Z" = comdat any

define internal i32 @"??$through@UMaker@@@@YAHUMaker@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v62 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v62, align 1
  call void @"??RMaker@@QEBA?AUKept@@H@Z"(ptr %v62, ptr sret([4 x i8]) align 4 %m0, i32 4)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Kept@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Kept@@QEAA@H@Z" = comdat any

