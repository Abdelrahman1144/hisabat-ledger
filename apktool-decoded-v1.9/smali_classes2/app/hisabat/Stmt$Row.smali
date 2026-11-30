.class public Lapp/hisabat/Stmt$Row;
.super Ljava/lang/Object;
.source "Stmt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Stmt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Row"
.end annotation


# instance fields
.field public amt:J

.field public note:Ljava/lang/String;

.field public ts:J

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
