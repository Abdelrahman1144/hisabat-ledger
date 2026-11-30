.class Lapp/hisabat/CustomerActivity$10;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->txDialog(Lapp/hisabat/Db$Tx;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;

.field private final synthetic val$text:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Landroid/widget/TextView;)V
    .locals 0

    .line 316
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$10;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$10;->val$text:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 319
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$10;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$10;->val$text:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1}, Lapp/hisabat/CustomerActivity;->m10lambda$txDialog$9$apphisabatCustomerActivity(Landroid/widget/TextView;Landroid/view/View;)V

    .line 320
    return-void
.end method
