.class Lapp/hisabat/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MainActivity;->backupDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MainActivity;

.field private final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;Landroid/app/Dialog;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lapp/hisabat/MainActivity$7;->this$0:Lapp/hisabat/MainActivity;

    iput-object p2, p0, Lapp/hisabat/MainActivity$7;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 263
    iget-object p1, p0, Lapp/hisabat/MainActivity$7;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 264
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 265
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 266
    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    :try_start_0
    iget-object v0, p0, Lapp/hisabat/MainActivity$7;->this$0:Lapp/hisabat/MainActivity;

    const/16 v1, 0x4d

    invoke-virtual {v0, p1, v1}, Lapp/hisabat/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    goto :goto_0

    :catch_0
    move-exception p1

    .line 270
    iget-object p1, p0, Lapp/hisabat/MainActivity$7;->this$0:Lapp/hisabat/MainActivity;

    const-string v0, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0645\u0646\u062a\u0642\u064a \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 272
    :goto_0
    return-void
.end method
