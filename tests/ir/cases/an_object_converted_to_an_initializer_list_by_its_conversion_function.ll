target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?values@@3QBHB" = internal constant [3 x i32] [i32 4, i32 2, i32 7], align 4

define dso_local i32 @"?total@@YAHV?$initializer_list@H@std@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t4)
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t3, %t9
  %t11 = load i32, ptr %v29, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  call void @"??BSource@@QEBA?AV?$initializer_list@H@std@@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m0)
  %t0 = call i32 @"?total@@YAHV?$initializer_list@H@std@@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local void @"??BSource@@QEBA?AV?$initializer_list@H@std@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"??0?$initializer_list@H@std@@QEAA@PEBH_K@Z"(ptr %ret, ptr @"?values@@3QBHB", i64 %t0)
  ret void
}

$"??BSource@@QEBA?AV?$initializer_list@H@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$initializer_list@H@std@@QEAA@PEBH_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  store i64 %a1, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v20, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$initializer_list@H@std@@QEAA@PEBH_K@Z" = comdat any

