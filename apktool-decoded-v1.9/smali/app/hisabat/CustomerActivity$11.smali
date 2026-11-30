.class Lapp/hisabat/CustomerActivity$11;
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

.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$i:I

.field private final synthetic val$input:Landroid/widget/EditText;

.field private final synthetic val$input2:Landroid/widget/EditText;

.field private final synthetic val$tx:Lapp/hisabat/Db$Tx;


# direct methods
.method constructor <init>(Lapp/hisabat/CustomerActivity;Landroid/widget/EditText;Lapp/hisabat/Db$Tx;ILandroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lapp/hisabat/CustomerActivity$11;->this$0:Lapp/hisabat/CustomerActivity;

    iput-object p2, p0, Lapp/hisabat/CustomerActivity$11;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lapp/hisabat/CustomerActivity$11;->val$tx:Lapp/hisabat/Db$Tx;

    iput p4, p0, Lapp/hisabat/CustomerActivity$11;->val$i:I

    iput-object p5, p0, Lapp/hisabat/CustomerActivity$11;->val$input2:Landroid/widget/EditText;

    iput-object p6, p0, Lapp/hisabat/CustomerActivity$11;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 331
    iget-object v0, p0, Lapp/hisabat/CustomerActivity$11;->this$0:Lapp/hisabat/CustomerActivity;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity$11;->val$input:Landroid/widget/EditText;

    iget-object v2, p0, Lapp/hisabat/CustomerActivity$11;->val$tx:Lapp/hisabat/Db$Tx;

    iget v3, p0, Lapp/hisabat/CustomerActivity$11;->val$i:I

    iget-object v4, p0, Lapp/hisabat/CustomerActivity$11;->val$input2:Landroid/widget/EditText;

    iget-object v5, p0, Lapp/hisabat/CustomerActivity$11;->val$dialog:Landroid/app/Dialog;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lapp/hisabat/CustomerActivity;->m8lambda$txDialog$10$apphisabatCustomerActivity(Landroid/widget/EditText;Lapp/hisabat/Db$Tx;ILandroid/widget/EditText;Landroid/app/Dialog;Landroid/view/View;)V

    .line 332
    return-void
.end method
