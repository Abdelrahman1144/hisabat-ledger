.class public Lapp/hisabat/Acc$A;
.super Ljava/lang/Object;
.source "Acc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Acc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "A"
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    iput-object p2, p0, Lapp/hisabat/Acc$A;->name:Ljava/lang/String;

    return-void
.end method
