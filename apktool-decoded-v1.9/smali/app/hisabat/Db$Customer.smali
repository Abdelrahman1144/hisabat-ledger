.class public Lapp/hisabat/Db$Customer;
.super Ljava/lang/Object;
.source "Db.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Db;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Customer"
.end annotation


# instance fields
.field public balance:J

.field public count:I

.field public id:J

.field public lastTs:J

.field public name:Ljava/lang/String;

.field public phone:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
