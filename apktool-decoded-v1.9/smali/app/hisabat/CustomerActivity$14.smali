.class Lapp/hisabat/CustomerActivity$14;
.super Ljava/lang/Object;
.source "CustomerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/CustomerActivity;->act(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/CustomerActivity;

.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$input:Landroid/widget/EditText;

.field private final synthetic val$input2:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0

    .line 438
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$14;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$14;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lapp/hisabat/CustomerActivity$14;->val$input2:Landroid/widget/EditText;

    iput-object p4, p0, Lapp/hisabat/CustomerActivity$14;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 441
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$14;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$14;->val$input:Landroid/widget/EditText;

    iget-object v2, p0, Lapp/hisabat/CustomerActivity$14;->val$input2:Landroid/widget/EditText;

    iget-object v3, p0, Lapp/hisabat/CustomerActivity$14;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2, v3, p1}, Lapp/hisabat/CustomerActivity;->m0lambda$act$12$apphisabatCustomerActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;Landroid/view/View;)V

    .line 442
    return-void
.end method
