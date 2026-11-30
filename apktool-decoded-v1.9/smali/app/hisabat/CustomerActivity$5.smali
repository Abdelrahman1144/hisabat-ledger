.class Lapp/hisabat/CustomerActivity$5;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 144
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$5;->this$0:Lapp/hisabat/CustomerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$5;->this$0:Lapp/hisabat/CustomerActivity;

    invoke-virtual {v0, p1}, Lapp/hisabat/CustomerActivity;->m6lambda$onCreate$3$apphisabatCustomerActivity(Landroid/view/View;)V

    .line 148
    return-void
.end method
