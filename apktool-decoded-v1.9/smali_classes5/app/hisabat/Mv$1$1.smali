.class Lapp/hisabat/Mv$1$1;
.super Ljava/lang/Object;
.source "Mv.java"

# interfaces
.implements Lapp/hisabat/Gate$Str;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Mv$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/hisabat/Mv$1;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$ids:Ljava/util/List;


# direct methods
.method constructor <init>(Lapp/hisabat/Mv$1;Landroid/app/Activity;Ljava/util/List;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lapp/hisabat/Mv$1$1;->this$1:Lapp/hisabat/Mv$1;

    iput-object p2, p0, Lapp/hisabat/Mv$1$1;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lapp/hisabat/Mv$1$1;->val$ids:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;)V
    .locals 2

    .line 65
    iget-object v0, p0, Lapp/hisabat/Mv$1$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lapp/hisabat/Mv$1$1;->val$ids:Ljava/util/List;

    invoke-static {v0, p1}, Lapp/hisabat/Acc;->add(Landroid/content/Context;Ljava/lang/String;)Lapp/hisabat/Acc$A;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lapp/hisabat/Mv;->pickKind(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V

    return-void
.end method
