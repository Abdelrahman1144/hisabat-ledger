.class Lapp/hisabat/MSel$5;
.super Ljava/lang/Object;
.source "MSel.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 113
    iput-object p1, p0, Lapp/hisabat/MSel$5;->this$0:Lapp/hisabat/MSel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lapp/hisabat/MSel$5;->this$0:Lapp/hisabat/MSel;

    iget-boolean v0, v0, Lapp/hisabat/MSel;->mode:Z

    if-eqz v0, :cond_0

    iget-object p1, p0, Lapp/hisabat/MSel$5;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p1, p3}, Lapp/hisabat/MSel;->toggle(I)V

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p0, Lapp/hisabat/MSel$5;->this$0:Lapp/hisabat/MSel;

    iget-object v0, v0, Lapp/hisabat/MSel;->click:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/hisabat/MSel$5;->this$0:Lapp/hisabat/MSel;

    iget-object v1, v0, Lapp/hisabat/MSel;->click:Landroid/widget/AdapterView$OnItemClickListener;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-interface/range {v1 .. v6}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_1
    :goto_0
    return-void
.end method
