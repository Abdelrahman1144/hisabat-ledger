.class Lapp/hisabat/Gate$9;
.super Ljava/lang/Object;
.source "Gate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Gate;->nameDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Gate$Str;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$cb:Lapp/hisabat/Gate$Str;

.field private final synthetic val$d:Landroid/app/Dialog;

.field private final synthetic val$e:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/Dialog;Lapp/hisabat/Gate$Str;)V
    .locals 0

    .line 354
    iput-object p1, p0, Lapp/hisabat/Gate$9;->val$e:Landroid/widget/EditText;

    iput-object p2, p0, Lapp/hisabat/Gate$9;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lapp/hisabat/Gate$9;->val$d:Landroid/app/Dialog;

    iput-object p4, p0, Lapp/hisabat/Gate$9;->val$cb:Lapp/hisabat/Gate$Str;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 356
    iget-object p1, p0, Lapp/hisabat/Gate$9;->val$e:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 357
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 358
    iget-object p1, p0, Lapp/hisabat/Gate$9;->val$a:Landroid/app/Activity;

    const-string v0, "\u0627\u0643\u062a\u0628 \u0627\u0633\u0645 \u0627\u0644\u062d\u0633\u0627\u0628"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 361
    :cond_0
    iget-object v0, p0, Lapp/hisabat/Gate$9;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 362
    iget-object v0, p0, Lapp/hisabat/Gate$9;->val$cb:Lapp/hisabat/Gate$Str;

    invoke-interface {v0, p1}, Lapp/hisabat/Gate$Str;->run(Ljava/lang/String;)V

    return-void
.end method
