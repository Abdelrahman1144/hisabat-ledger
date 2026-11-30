.class public Lapp/hisabat/Db$Tx;
.super Ljava/lang/Object;
.source "Db.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Db;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Tx"
.end annotation


# instance fields
.field public amount:J

.field public customerId:J

.field public id:J

.field public note:Ljava/lang/String;

.field public running:J

.field public ts:J

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
