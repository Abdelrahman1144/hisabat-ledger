.class Lapp/hisabat/SelM$1;
.super Ljava/lang/Object;
.source "SelM.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/SelM;->install(Lapp/hisabat/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Lapp/hisabat/MainActivity;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lapp/hisabat/SelM$1;->val$a:Lapp/hisabat/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 33
    iget-object p1, p0, Lapp/hisabat/SelM$1;->val$a:Lapp/hisabat/MainActivity;

    invoke-static {p1}, Lapp/hisabat/MSel;->enter(Landroid/app/Activity;)V

    return-void
.end method
