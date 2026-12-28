; String literals of the same characters, in code and in a table: with /Gw they are one, and each is still read right.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@.str.0 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"two\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"one\00", align 1
@.str.3 = private unnamed_addr constant [3 x i16] [i16 111, i16 110, i16 0], align 2
@.str.4 = private unnamed_addr constant [3 x i16] [i16 111, i16 110, i16 0], align 2
@.str.5 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.6 = private unnamed_addr constant [1 x i8] c"\00", align 1
@table = internal constant [4 x ptr] [ptr @.str.0, ptr @.str.1, ptr @.str.2, ptr getelementptr (i8, ptr @.str.2, i64 1)], align 8
@index = global i64 2, align 8

define i32 @main() {
entry:
  %i = load volatile i64, ptr @index, align 8
  %a = getelementptr inbounds i8, ptr @.str.2, i64 %i
  %b = load i8, ptr %a, align 1
  %c = getelementptr inbounds ptr, ptr @table, i64 %i
  %d = load ptr, ptr %c, align 8
  %e = load i8, ptr %d, align 1
  %f = getelementptr inbounds i8, ptr %c, i64 8
  %g = load ptr, ptr %f, align 8
  %h = load i8, ptr %g, align 1
  %j = getelementptr inbounds i16, ptr @.str.4, i64 %i
  %k = getelementptr inbounds i8, ptr %j, i64 -4
  %l = load i16, ptr %k, align 2
  %m = load volatile i8, ptr @.str.6, align 1
  %n = load volatile i8, ptr @.str.5, align 1
  %t0 = icmp eq i8 %b, 101
  %t1 = icmp eq i8 %e, 111
  %t2 = icmp eq i8 %h, 110
  %t3 = icmp eq i16 %l, 111
  %t4 = icmp eq i8 %m, %n
  %u0 = and i1 %t0, %t1
  %u1 = and i1 %t2, %t3
  %u2 = and i1 %u0, %u1
  %u3 = and i1 %u2, %t4
  %r = select i1 %u3, i32 0, i32 1
  ret i32 %r
}
