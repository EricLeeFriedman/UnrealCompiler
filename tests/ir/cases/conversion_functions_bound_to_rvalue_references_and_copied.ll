target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?gd@@3UD@@A", i32 5)
  ret void
}

@"?gd@@3UD@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?c_rvalue@@YAH$$QEAUB@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_value@@YAHUB@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_which@@YAHAEBUB@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  ret i32 1
}

define dso_local i32 @"?c_which@@YAH$$QEAUB@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %v50 = alloca [1 x i8], align 1
  %v51 = alloca i32, align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca ptr, align 8
  %t0 = call i8 @"??$c_make@UL2@@@@YA?AUL2@@XZ"()
  store i8 %t0, ptr %m0, align 1
  call void @"??BL2@@QEHAA?AUD@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m1)
  %t1 = call i32 @"?c_rvalue@@YAH$$QEAUB@@@Z"(ptr %m1)
  store i32 %t1, ptr %v51, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = mul nsw i32 %t2, 31
  %t4 = call ptr @"??BL3@@QEAAAEAUD@@XZ"(ptr %v50)
  %t5 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t4)
  %t6 = call i32 @"?c_value@@YAHUB@@@Z"(ptr %m2)
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %v51, align 4
  %t8 = load i32, ptr %v51, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i8 @"??$c_make@UL3@@@@YA?AUL3@@XZ"()
  store i8 %t10, ptr %m4, align 1
  %t11 = call ptr @"??BL3@@QEAAAEAUD@@XZ"(ptr %m4)
  %t12 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m3, ptr %t11)
  %t13 = call i32 @"?c_value@@YAHUB@@@Z"(ptr %m3)
  %t14 = add nsw i32 %t9, %t13
  store i32 %t14, ptr %v51, align 4
  %t15 = load i32, ptr %v51, align 4
  %t16 = mul nsw i32 %t15, 31
  %t17 = call ptr @"??BL3@@QEAAAEAUD@@XZ"(ptr %v50)
  %t18 = call i32 @"?c_which@@YAHAEBUB@@@Z"(ptr %t17)
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v51, align 4
  %t20 = call ptr @"??BL3@@QEAAAEAUD@@XZ"(ptr %v50)
  %t21 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v52, ptr %t20)
  call void @"??BL3@@QEBA?AUD@@XZ"(ptr %v50, ptr sret([4 x i8]) align 4 %m5)
  store ptr %m5, ptr %v53, align 8
  %t22 = load i32, ptr %v51, align 4
  %t23 = mul nsw i32 %t22, 31
  %t24 = load i32, ptr %v52, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v53, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = call ptr @"??0B@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i8 @"??$c_make@UL2@@@@YA?AUL2@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$c_make@UL2@@@@YA?AUL2@@XZ" = comdat any

define linkonce_odr dso_local void @"??BL2@@QEHAA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 7)
  ret void
}

$"??BL2@@QEHAA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BL3@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?gd@@3UD@@A"
}

$"??BL3@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$c_make@UL3@@@@YA?AUL3@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$c_make@UL3@@@@YA?AUL3@@XZ" = comdat any

define linkonce_odr dso_local void @"??BL3@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 3)
  ret void
}

$"??BL3@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0B@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

