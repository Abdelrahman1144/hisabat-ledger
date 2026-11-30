.class Lapp/hisabat/Sel$4;
.super Ljava/lang/Object;
.source "Sel.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Sel;->setup(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Sel;

.field private final synthetic val$origClick:Landroid/widget/AdapterView$OnItemClickListener;


# direct methods
.method constructor <init>(Lapp/hisabat/Sel;Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lapp/hisabat/Sel$4;->this$0:Lapp/hisabat/Sel;

    iput-object p2, p0, Lapp/hisabat/Sel$4;->val$origClick:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lapp/hisabat/Sel$4;->this$0:Lapp/hisabat/Sel;

    iget-boolean v0, v0, Lapp/hisabat/Sel;->mode:Z

    if-eqz v0, :cond_0

    iget-object p1, p0, Lapp/hisabat/Sel$4;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {p1, p3}, Lapp/hisabat/Sel;->toggle(I)V

    goto :goto_0

    .line 126
    :cond_0
    iget-object v0, p0, Lapp/hisabat/Sel$4;->val$origClick:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_1

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_1
    :goto_0
    return-void
.end method
