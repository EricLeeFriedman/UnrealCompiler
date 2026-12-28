target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?drawn@@3HA" = dso_local global i32 0, align 4

@"?right@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?drawn@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?drawn@@3HA", align 4
  %t2 = load i32, ptr @"?drawn@@3HA", align 4
  ret i32 %t2
}

define dso_local void @"?is@@YAXHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = load i32, ptr @"?right@@3HA", align 4
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr @"?right@@3HA", align 4
  store i32 0, ptr @"?drawn@@3HA", align 4
  ret void
}

define dso_local void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v23, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"??0Free@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

define dso_local void @"??6@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"??0Free@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

define dso_local void @"??H@YA?AUMixed@@AEBU0@AEBUFree@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v45, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"??0Mixed@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$free_left@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t0, i32 321)
  %t1 = call i32 @"??$free_right@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t1, i32 51)
  %t2 = call i32 @"??$free_left_from@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t2, i32 4321)
  %t3 = call i32 @"??$free_right_to@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t3, i32 91)
  %t4 = call i32 @"??$shifts_left@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t4, i32 1234)
  %t5 = call i32 @"??$shifts_right@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t5, i32 33)
  %t6 = call i32 @"??$member_left@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t6, i32 123)
  %t7 = call i32 @"??$member_right@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t7, i32 33)
  %t8 = sub nsw i32 0, 4
  %t9 = call i32 @"??$numbers_left@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t9, i32 %t8)
  %t10 = call i32 @"??$numbers_right@$0A@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t10, i32 2)
  %t11 = call i32 @"??$assigned@$0A@$0A@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t11, i32 321)
  %t12 = call i32 @"??$mixed@UFree@@UMember@@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t12, i32 213)
  %t13 = call i32 @"??$mixed@UMember@@UFree@@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t13, i32 231)
  %t14 = load i32, ptr @"?right@@3HA", align 4
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Free@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Free@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Mixed@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Mixed@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$free_left@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m1, i32 %t4)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = add nsw i32 0, %t6
  %t8 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m2, i32 %t7)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m3, ptr %m2, ptr %m1)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m3, ptr %m0)
  %t9 = load i32, ptr %m4, align 4
  ret i32 %t9
}

$"??$free_left@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$free_right@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m1, i32 %t4)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %m1, ptr %m0)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = add nsw i32 0, %t6
  %t8 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m3, i32 %t7)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m3, ptr %m2)
  %t9 = load i32, ptr %m4, align 4
  ret i32 %t9
}

$"??$free_right@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$free_left_from@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m1, i32 %t4)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = add nsw i32 0, %t6
  %t8 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m2, i32 %t7)
  %t9 = call i32 @"?next@@YAHXZ"()
  %t10 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m3, i32 %t9)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m3, ptr %m2)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m5, ptr %m4, ptr %m1)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m6, ptr %m5, ptr %m0)
  %t11 = load i32, ptr %m6, align 4
  ret i32 %t11
}

$"??$free_left_from@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$free_right_to@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = add nsw i32 0, %t2
  %t4 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m1, i32 %t3)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %m1, ptr %m0)
  %t5 = call i32 @"?next@@YAHXZ"()
  %t6 = add nsw i32 0, %t5
  %t7 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m3, i32 %t6)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m3, ptr %m2)
  %t8 = call i32 @"?next@@YAHXZ"()
  %t9 = add nsw i32 0, %t8
  %t10 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m5, i32 %t9)
  call void @"??H@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m6, ptr %m5, ptr %m4)
  %t11 = load i32, ptr %m6, align 4
  ret i32 %t11
}

$"??$free_right_to@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$shifts_left@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = add nsw i32 0, %t2
  %t4 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m1, i32 %t3)
  call void @"??6@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %m0, ptr %m1)
  %t5 = call i32 @"?next@@YAHXZ"()
  %t6 = add nsw i32 0, %t5
  %t7 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m3, i32 %t6)
  call void @"??6@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m2, ptr %m3)
  %t8 = call i32 @"?next@@YAHXZ"()
  %t9 = add nsw i32 0, %t8
  %t10 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m5, i32 %t9)
  call void @"??6@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m6, ptr %m4, ptr %m5)
  %t11 = load i32, ptr %m6, align 4
  ret i32 %t11
}

$"??$shifts_left@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$shifts_right@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m1, i32 %t4)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = add nsw i32 0, %t6
  %t8 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m2, i32 %t7)
  call void @"??6@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m3, ptr %m1, ptr %m2)
  call void @"??6@YA?AUFree@@AEBU0@0@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m0, ptr %m3)
  %t9 = load i32, ptr %m4, align 4
  ret i32 %t9
}

$"??$shifts_right@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member_left@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m1, i32 %t4)
  call void @"??HMember@@QEBA?AU0@AEBU0@@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %m2, ptr %m1)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = add nsw i32 0, %t6
  %t8 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m3, i32 %t7)
  call void @"??HMember@@QEBA?AU0@AEBU0@@Z"(ptr %m2, ptr sret([4 x i8]) align 4 %m4, ptr %m3)
  %t9 = load i32, ptr %m4, align 4
  ret i32 %t9
}

$"??$member_left@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member_right@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m1, i32 %t4)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = add nsw i32 0, %t6
  %t8 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m2, i32 %t7)
  call void @"??HMember@@QEBA?AU0@AEBU0@@Z"(ptr %m1, ptr sret([4 x i8]) align 4 %m3, ptr %m2)
  call void @"??HMember@@QEBA?AU0@AEBU0@@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %m4, ptr %m3)
  %t9 = load i32, ptr %m4, align 4
  ret i32 %t9
}

$"??$member_right@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$numbers_left@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = add nsw i32 0, %t2
  %t4 = sub nsw i32 %t1, %t3
  %t5 = call i32 @"?next@@YAHXZ"()
  %t6 = add nsw i32 0, %t5
  %t7 = sub nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$numbers_left@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$numbers_right@$0A@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = add nsw i32 0, %t2
  %t4 = call i32 @"?next@@YAHXZ"()
  %t5 = add nsw i32 0, %t4
  %t6 = sub nsw i32 %t3, %t5
  %t7 = sub nsw i32 %t1, %t6
  ret i32 %t7
}

$"??$numbers_right@$0A@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@$0A@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = add nsw i32 0, %t0
  %t2 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 0, %t3
  %t5 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m1, i32 %t4)
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m2, i32 %t6)
  %t8 = call ptr @"??YMember@@QEAAAEAU0@AEBU0@@Z"(ptr %m2, ptr %m1)
  %t9 = call ptr @"??YMember@@QEAAAEAU0@AEBU0@@Z"(ptr %t8, ptr %m0)
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

$"??$assigned@$0A@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mixed@UFree@@UMember@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call ptr @"??0Mixed@@QEAA@H@Z"(ptr %m1, i32 %t2)
  call void @"??H@YA?AUMixed@@AEBU0@AEBUFree@@@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %m1, ptr %m0)
  %t4 = call i32 @"?next@@YAHXZ"()
  %t5 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m3, i32 %t4)
  call void @"??HMixed@@QEBA?AU0@AEBUMember@@@Z"(ptr %m2, ptr sret([4 x i8]) align 4 %m4, ptr %m3)
  %t6 = load i32, ptr %m4, align 4
  ret i32 %t6
}

$"??$mixed@UFree@@UMember@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mixed@UMember@@UFree@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call ptr @"??0Free@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call ptr @"??0Mixed@@QEAA@H@Z"(ptr %m1, i32 %t2)
  %t4 = call i32 @"?next@@YAHXZ"()
  %t5 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m2, i32 %t4)
  call void @"??HMixed@@QEBA?AU0@AEBUMember@@@Z"(ptr %m1, ptr sret([4 x i8]) align 4 %m3, ptr %m2)
  call void @"??H@YA?AUMixed@@AEBU0@AEBUFree@@@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %m3, ptr %m0)
  %t6 = load i32, ptr %m4, align 4
  ret i32 %t6
}

$"??$mixed@UMember@@UFree@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Member@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Member@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??HMember@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"??0Member@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

$"??HMember@@QEBA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??YMember@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v35, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??YMember@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??HMixed@@QEBA?AU0@AEBUMember@@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v42, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call ptr @"??0Mixed@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

$"??HMixed@@QEBA?AU0@AEBUMember@@@Z" = comdat any

