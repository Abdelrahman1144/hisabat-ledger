.class Lapp/hisabat/CustomerActivity$4;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 121
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$4;->this$0:Lapp/hisabat/CustomerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6

    .line 124
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$4;->this$0:Lapp/hisabat/CustomerActivity;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lapp/hisabat/CustomerActivity;->m5lambda$onCreate$2$apphisabatCustomerActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 125
    return-void
.end method
