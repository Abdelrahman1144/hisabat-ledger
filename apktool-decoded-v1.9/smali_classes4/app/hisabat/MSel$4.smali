.class Lapp/hisabat/MSel$4;
.super Ljava/lang/Object;
.source "MSel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MSel;->setup(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MSel;


# direct methods
.method constructor <init>(Lapp/hisabat/MSel;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lapp/hisabat/MSel$4;->this$0:Lapp/hisabat/MSel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 95
    new-instance p1, Ljava/util/HashSet;

    iget-object v0, p0, Lapp/hisabat/MSel$4;->this$0:Lapp/hisabat/MSel;

    iget-object v0, v0, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 96
    iget-object v0, p0, Lapp/hisabat/MSel$4;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {v0}, Lapp/hisabat/MSel;->exit()V

    .line 97
    iget-object v0, p0, Lapp/hisabat/MSel$4;->this$0:Lapp/hisabat/MSel;

    iget-object v0, v0, Lapp/hisabat/MSel;->act:Lapp/hisabat/MainActivity;

    invoke-static {v0, p1}, Lapp/hisabat/Mv;->start(Lapp/hisabat/MainActivity;Ljava/util/Set;)V

    return-void
.end method
