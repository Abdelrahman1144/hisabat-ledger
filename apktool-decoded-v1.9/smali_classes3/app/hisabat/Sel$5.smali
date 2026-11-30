.class Lapp/hisabat/Sel$5;
.super Ljava/lang/Object;
.source "Sel.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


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


# direct methods
.method constructor <init>(Lapp/hisabat/Sel;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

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

    .line 131
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iget-boolean p1, p1, Lapp/hisabat/Sel;->mode:Z

    const/4 p2, 0x1

    if-nez p1, :cond_0

    .line 132
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iput-boolean p2, p1, Lapp/hisabat/Sel;->mode:Z

    .line 133
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iget-object p1, p1, Lapp/hisabat/Sel;->bar:Landroid/widget/LinearLayout;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 134
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iput p3, p1, Lapp/hisabat/Sel;->anchor:I

    .line 135
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {p1, p3}, Lapp/hisabat/Sel;->add(I)V

    .line 136
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {p1}, Lapp/hisabat/Sel;->refresh()V

    goto :goto_2

    .line 139
    :cond_0
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iget p1, p1, Lapp/hisabat/Sel;->anchor:I

    if-gez p1, :cond_1

    move p1, p3

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iget p1, p1, Lapp/hisabat/Sel;->anchor:I

    .line 140
    :goto_0
    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_1
    if-le p4, p1, :cond_2

    .line 142
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    iput p3, p1, Lapp/hisabat/Sel;->anchor:I

    .line 143
    iget-object p1, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {p1}, Lapp/hisabat/Sel;->refresh()V

    :goto_2
    return p2

    .line 141
    :cond_2
    iget-object p5, p0, Lapp/hisabat/Sel$5;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {p5, p4}, Lapp/hisabat/Sel;->add(I)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_1
.end method
