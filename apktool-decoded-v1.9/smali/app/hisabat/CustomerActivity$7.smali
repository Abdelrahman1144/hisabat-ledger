.class Lapp/hisabat/CustomerActivity$7;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->txOptions(Lapp/hisabat/Db$Tx;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;

.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$tx:Lapp/hisabat/Db$Tx;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Landroid/app/Dialog;Lapp/hisabat/Db$Tx;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$7;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$7;->val$dialog:Landroid/app/Dialog;

    iput-object p3, p0, Lapp/hisabat/CustomerActivity$7;->val$tx:Lapp/hisabat/Db$Tx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 261
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$7;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$7;->val$dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lapp/hisabat/CustomerActivity$7;->val$tx:Lapp/hisabat/Db$Tx;

    invoke-virtual {v0, v1, v2, p1}, Lapp/hisabat/CustomerActivity;->m11lambda$txOptions$5$apphisabatCustomerActivity(Landroid/app/Dialog;Lapp/hisabat/Db$Tx;Landroid/view/View;)V

    .line 262
    return-void
.end method
