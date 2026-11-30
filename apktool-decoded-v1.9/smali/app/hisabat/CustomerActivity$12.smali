.class Lapp/hisabat/CustomerActivity$12;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Lapp/hisabat/Ui$DateCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->m10lambda$txDialog$9$apphisabatCustomerActivity(Landroid/widget/TextView;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;

.field private final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Landroid/widget/TextView;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$12;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$12;->val$textView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final got(J)V
    .locals 2

    .line 350
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$12;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$12;->val$textView:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1, p2}, Lapp/hisabat/CustomerActivity;->m9lambda$txDialog$8$apphisabatCustomerActivity(Landroid/widget/TextView;J)V

    .line 351
    return-void
.end method
