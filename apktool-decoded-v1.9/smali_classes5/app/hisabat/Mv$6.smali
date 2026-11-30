.class Lapp/hisabat/Mv$6;
.super Ljava/lang/Object;
.source "Mv.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Mv;->confirm(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$ids:Ljava/util/List;

.field private final synthetic val$move:Z

.field private final synthetic val$target:Lapp/hisabat/Acc$A;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V
    .locals 0

    .line 104
    iput-object p1, p0, Lapp/hisabat/Mv$6;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lapp/hisabat/Mv$6;->val$ids:Ljava/util/List;

    iput-object p3, p0, Lapp/hisabat/Mv$6;->val$target:Lapp/hisabat/Acc$A;

    iput-boolean p4, p0, Lapp/hisabat/Mv$6;->val$move:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 105
    iget-object v0, p0, Lapp/hisabat/Mv$6;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lapp/hisabat/Mv$6;->val$ids:Ljava/util/List;

    iget-object v2, p0, Lapp/hisabat/Mv$6;->val$target:Lapp/hisabat/Acc$A;

    iget-boolean v3, p0, Lapp/hisabat/Mv$6;->val$move:Z

    invoke-static {v0, v1, v2, v3}, Lapp/hisabat/Mv;->exec(Landroid/app/Activity;Ljava/util/List;Lapp/hisabat/Acc$A;Z)V

    return-void
.end method
