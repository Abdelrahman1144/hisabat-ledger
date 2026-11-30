.class Lapp/hisabat/Gate$7;
.super Ljava/lang/Object;
.source "Gate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Gate;->showChooser(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lapp/hisabat/Gate$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 285
    iget-object p1, p0, Lapp/hisabat/Gate$7;->val$a:Landroid/app/Activity;

    new-instance v0, Lapp/hisabat/Gate$7$1;

    invoke-direct {v0, p0, p1}, Lapp/hisabat/Gate$7$1;-><init>(Lapp/hisabat/Gate$7;Landroid/app/Activity;)V

    const-string v1, "\u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f"

    const-string v2, ""

    invoke-static {p1, v1, v2, v0}, Lapp/hisabat/Gate;->nameDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Gate$Str;)V

    return-void
.end method
