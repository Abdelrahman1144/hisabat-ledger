.class Lapp/hisabat/MSel$6;
.super Ljava/lang/Object;
.source "MSel.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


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

    .line 119
    iput-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 121
    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget-boolean p1, p1, Lapp/hisabat/MSel;->mode:Z

    const/4 p2, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iput-boolean p2, p1, Lapp/hisabat/MSel;->mode:Z

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget-object p1, p1, Lapp/hisabat/MSel;->bar:Landroid/widget/LinearLayout;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget-object p1, p1, Lapp/hisabat/MSel;->ids:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p1, p3}, Lapp/hisabat/MSel;->add(I)V

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iput p3, p1, Lapp/hisabat/MSel;->last:I

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p1}, Lapp/hisabat/MSel;->refresh()V

    return p2

    .line 122
    :cond_0
    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget p1, p1, Lapp/hisabat/MSel;->last:I

    if-ltz p1, :cond_2

    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget p1, p1, Lapp/hisabat/MSel;->last:I

    if-eq p1, p3, :cond_2

    .line 123
    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget p1, p1, Lapp/hisabat/MSel;->last:I

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object p4, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iget p4, p4, Lapp/hisabat/MSel;->last:I

    invoke-static {p4, p3}, Ljava/lang/Math;->max(II)I

    move-result p4

    :goto_0
    if-le p1, p4, :cond_1

    goto :goto_1

    .line 124
    :cond_1
    iget-object p5, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p5, p1}, Lapp/hisabat/MSel;->add(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 125
    :cond_2
    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p1, p3}, Lapp/hisabat/MSel;->add(I)V

    .line 126
    :goto_1
    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    iput p3, p1, Lapp/hisabat/MSel;->last:I

    .line 127
    iget-object p1, p0, Lapp/hisabat/MSel$6;->this$0:Lapp/hisabat/MSel;

    invoke-virtual {p1}, Lapp/hisabat/MSel;->refresh()V

    return p2
.end method
