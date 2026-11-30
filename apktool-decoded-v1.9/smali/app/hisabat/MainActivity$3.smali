.class Lapp/hisabat/MainActivity$3;
.super Landroid/widget/BaseAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MainActivity;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lapp/hisabat/MainActivity$3;->this$0:Lapp/hisabat/MainActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 99
    iget-object v0, p0, Lapp/hisabat/MainActivity$3;->this$0:Lapp/hisabat/MainActivity;

    iget-object v0, v0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 104
    iget-object v0, p0, Lapp/hisabat/MainActivity$3;->this$0:Lapp/hisabat/MainActivity;

    iget-object v0, v0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 109
    iget-object v0, p0, Lapp/hisabat/MainActivity$3;->this$0:Lapp/hisabat/MainActivity;

    iget-object v0, v0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Customer;

    iget-wide v0, p1, Lapp/hisabat/Db$Customer;->id:J

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 114
    iget-object p2, p0, Lapp/hisabat/MainActivity$3;->this$0:Lapp/hisabat/MainActivity;

    .line 115
    iget-object p3, p2, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Customer;

    invoke-virtual {p2, p1}, Lapp/hisabat/MainActivity;->row(Lapp/hisabat/Db$Customer;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
