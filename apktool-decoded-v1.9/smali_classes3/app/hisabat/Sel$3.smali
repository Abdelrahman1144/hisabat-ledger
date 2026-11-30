.class Lapp/hisabat/Sel$3;
.super Ljava/lang/Object;
.source "Sel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 110
    iput-object p1, p0, Lapp/hisabat/Sel$3;->this$0:Lapp/hisabat/Sel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 111
    iget-object p1, p0, Lapp/hisabat/Sel$3;->this$0:Lapp/hisabat/Sel;

    invoke-virtual {p1}, Lapp/hisabat/Sel;->confirmDelete()V

    return-void
.end method
