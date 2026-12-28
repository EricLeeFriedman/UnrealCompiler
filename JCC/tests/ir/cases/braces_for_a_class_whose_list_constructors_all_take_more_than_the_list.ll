target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %v58 = alloca [4 x i8], align 4
  store i32 0, ptr %v58, align 4
  %t0 = sext i32 2 to i64
  store i64 %t0, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  %t2 = sext i32 6 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 16
  %t4 = sext i32 5 to i64
  store i64 %t4, ptr %t3, align 8
  store ptr %m2, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 24
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t7 = call ptr @"??0View@@QEAA@V?$initializer_list@_K@std@@@Z"(ptr %m0, ptr %m3)
  call void @"?Remove@Arr@@QEAAXUView@@@Z"(ptr %v58, ptr %m0)
  %t8 = sext i32 7 to i64
  call void @"?Remove@Arr@@QEAAX_K@Z"(ptr %v58, i64 %t8)
  %t9 = sext i32 1 to i64
  store i64 %t9, ptr %m6, align 8
  %t10 = getelementptr inbounds i8, ptr %m6, i64 8
  %t11 = sext i32 2 to i64
  store i64 %t11, ptr %t10, align 8
  store ptr %m6, ptr %m5, align 8
  %t12 = getelementptr inbounds i8, ptr %m5, i64 8
  %t13 = getelementptr inbounds i8, ptr %m6, i64 16
  store ptr %t13, ptr %t12, align 8
  %t14 = call ptr @"??0RView@@QEAA@V?$initializer_list@_K@std@@W4Fl@@@Z"(ptr %m4, ptr %m5, i32 1)
  %t15 = load i32, ptr %m4, align 4
  call void @"?Remove@Arr@@QEAAXURView@@@Z"(ptr %v58, i32 %t15)
  %t16 = load i32, ptr %v58, align 4
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@V?$initializer_list@_K@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call ptr @"?begin@?$initializer_list@_K@std@@QEBAPEB_KXZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = call i64 @"?size@?$initializer_list@_K@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0View@@QEAA@V?$initializer_list@_K@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?Remove@Arr@@QEAAXUView@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"?Remove@Arr@@QEAAXUView@@@Z" = comdat any

define linkonce_odr dso_local void @"?Remove@Arr@@QEAAX_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Remove@Arr@@QEAAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0RView@@QEAA@V?$initializer_list@_K@std@@W4Fl@@@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  store i32 %a1, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = call i64 @"?size@?$initializer_list@_K@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0RView@@QEAA@V?$initializer_list@_K@std@@W4Fl@@@Z" = comdat any

define linkonce_odr dso_local void @"?Remove@Arr@@QEAAXURView@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?Remove@Arr@@QEAAXURView@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@_K@std@@QEBAPEB_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@_K@std@@QEBAPEB_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@_K@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@_K@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

