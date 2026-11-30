.class Lapp/hisabat/Mv$1;
.super Ljava/lang/Object;
.source "Mv.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Mv;->pickTarget(Landroid/app/Activity;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$ids:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lapp/hisabat/Mv$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lapp/hisabat/Mv$1;->val$ids:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 64
    iget-object v0, p0, Lapp/hisabat/Mv$1;->val$a:Landroid/app/Activity;

    new-instance v1, Lapp/hisabat/Mv$1$1;

    iget-object v2, p0, Lapp/hisabat/Mv$1;->val$ids:Ljava/util/List;

    invoke-direct {v1, p0, v0, v2}, Lapp/hisabat/Mv$1$1;-><init>(Lapp/hisabat/Mv$1;Landroid/app/Activity;Ljava/util/List;)V

    const-string v2, "\u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f"

    const-string v3, ""

    invoke-static {v0, v2, v3, v1}, Lapp/hisabat/Gate;->nameDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Gate$Str;)V

    return-void
.end method
