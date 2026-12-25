target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$Map@D@@QEAA@$$QEAV?$initializer_list@D@std@@@Z"(ptr %v38, ptr %m0)
  store ptr null, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t2, align 8
  %t3 = call ptr @"??0?$Map@H@@QEAA@$$QEAV?$initializer_list@H@std@@@Z"(ptr %v39, ptr %m1)
  store i32 1, ptr %m3, align 4
  %t4 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t4, align 4
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t5, align 8
  %t6 = call ptr @"??0?$Map@H@@QEAA@$$QEAV?$initializer_list@H@std@@@Z"(ptr %v40, ptr %m2)
  %t7 = load i32, ptr %v38, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v40, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0?$Map@D@@QEAA@$$QEAV?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Map@D@@QEAA@$$QEAV?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Map@H@@QEAA@$$QEAV?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t4, 5
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Map@H@@QEAA@$$QEAV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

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

