.class Lapp/hisabat/CustomerActivity$3;
.super Landroid/widget/BaseAdapter;
.source "CustomerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$3;->this$0:Lapp/hisabat/CustomerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 100
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$3;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v0, v0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 105
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$3;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v0, v0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 110
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$3;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v0, v0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Tx;

    iget-wide v0, p1, Lapp/hisabat/Db$Tx;->id:J

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 115
    iget-object p2, p0, Lapp/hisabat/CustomerActivity$3;->this$0:Lapp/hisabat/CustomerActivity;

    .line 116
    iget-object p3, p2, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Tx;

    invoke-virtual {p2, p1}, Lapp/hisabat/CustomerActivity;->row(Lapp/hisabat/Db$Tx;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
