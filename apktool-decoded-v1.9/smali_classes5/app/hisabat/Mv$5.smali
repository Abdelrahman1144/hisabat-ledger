.class Lapp/hisabat/Mv$5;
.super Ljava/lang/Object;
.source "Mv.java"

# interfaces
.implements Lapp/hisabat/Mv$Act;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Mv;->pickKind(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$d:Lapp/hisabat/Mv$Dlg;

.field private final synthetic val$ids:Ljava/util/List;

.field private final synthetic val$target:Lapp/hisabat/Acc$A;


# direct methods
.method constructor <init>(Lapp/hisabat/Mv$Dlg;Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lapp/hisabat/Mv$5;->val$d:Lapp/hisabat/Mv$Dlg;

    iput-object p2, p0, Lapp/hisabat/Mv$5;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lapp/hisabat/Mv$5;->val$ids:Ljava/util/List;

    iput-object p4, p0, Lapp/hisabat/Mv$5;->val$target:Lapp/hisabat/Acc$A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 95
    iget-object v0, p0, Lapp/hisabat/Mv$5;->val$d:Lapp/hisabat/Mv$Dlg;

    invoke-virtual {v0}, Lapp/hisabat/Mv$Dlg;->close()V

    iget-object v0, p0, Lapp/hisabat/Mv$5;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lapp/hisabat/Mv$5;->val$ids:Ljava/util/List;

    iget-object v2, p0, Lapp/hisabat/Mv$5;->val$target:Lapp/hisabat/Acc$A;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lapp/hisabat/Mv;->confirm(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V

    return-void
.end method
