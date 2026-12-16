target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store i8 52, ptr @"?$RT1@plain@@3V?$initializer_list@D@std@@B", align 1
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@plain@@3V?$initializer_list@D@std@@B", i64 1
  store i8 50, ptr %t0, align 1
  store ptr @"?$RT1@plain@@3V?$initializer_list@D@std@@B", ptr @"?plain@@3V?$initializer_list@D@std@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?plain@@3V?$initializer_list@D@std@@B", i64 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@plain@@3V?$initializer_list@D@std@@B", i64 2
  store ptr %t2, ptr %t1, align 8
  ret void
}

@"?plain@@3V?$initializer_list@D@std@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??$get@D@@YA?AV?$initializer_list@D@std@@XZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %m0)
  %t1 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr @"?plain@@3V?$initializer_list@D@std@@B")
  %t2 = sext i32 10 to i64
  %t3 = mul i64 %t2, %t1
  %t4 = add i64 %t0, %t3
  %t5 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr @"??$ilist42@D@@3V?$initializer_list@D@std@@B")
  %t6 = sext i32 100 to i64
  %t7 = mul i64 %t6, %t5
  %t8 = add i64 %t4, %t7
  %t9 = call ptr @"?begin@?$initializer_list@D@std@@QEBAPEBDXZ"(ptr @"??$ilist42@D@@3V?$initializer_list@D@std@@B")
  %t10 = sext i32 1 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = sext i8 50 to i32
  %t15 = icmp eq i32 %t13, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 1000, %t16
  %t18 = sext i32 %t17 to i64
  %t19 = add i64 %t8, %t18
  %t20 = trunc i64 %t19 to i32
  ret i32 %t20
}

define linkonce_odr dso_local void @"??$get@D@@YA?AV?$initializer_list@D@std@@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 @"??$ilist42@D@@3V?$initializer_list@D@std@@B", i64 16, i1 false)
  ret void
}

$"??$get@D@@YA?AV?$initializer_list@D@std@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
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
  ret i64 %t7
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@D@std@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@D@std@@QEBAPEBDXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"??__E?$ilist42@D@@3V?$initializer_list@D@std@@B@@YAXXZ"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?$RT1@plain@@3V?$initializer_list@D@std@@B" = comdat any

@"?$RT1@plain@@3V?$initializer_list@D@std@@B" = linkonce_odr dso_local global [2 x i8] zeroinitializer, comdat, align 1

$"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B" = comdat any

@"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B" = linkonce_odr dso_local global [2 x i8] zeroinitializer, comdat, align 1

define internal void @"??__E?$ilist42@D@@3V?$initializer_list@D@std@@B@@YAXXZ"() {
L0:
  store i8 52, ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", align 1
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", i64 1
  store i8 50, ptr %t0, align 1
  store ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", ptr @"??$ilist42@D@@3V?$initializer_list@D@std@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"??$ilist42@D@@3V?$initializer_list@D@std@@B", i64 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", i64 2
  store ptr %t2, ptr %t1, align 8
  ret void
}

@"??$ilist42@D@@3V?$initializer_list@D@std@@B" = internal global [16 x i8] zeroinitializer, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

