.class Lapp/hisabat/Gate$7$1;
.super Ljava/lang/Object;
.source "Gate.java"

# interfaces
.implements Lapp/hisabat/Gate$Str;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Gate$7;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Gate$7;

.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lapp/hisabat/Gate$7;Landroid/app/Activity;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lapp/hisabat/Gate$7$1;->this$1:Lapp/hisabat/Gate$7;

    iput-object p2, p0, Lapp/hisabat/Gate$7$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;)V
    .locals 1

    .line 286
    iget-object v0, p0, Lapp/hisabat/Gate$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lapp/hisabat/Acc;->add(Landroid/content/Context;Ljava/lang/String;)Lapp/hisabat/Acc$A;

    move-result-object p1

    iget-object p1, p1, Lapp/hisabat/Acc$A;->id:Ljava/lang/String;

    invoke-static {v0, p1}, Lapp/hisabat/Gate;->choose(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
