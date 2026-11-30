.class Lapp/hisabat/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MainActivity;

.field private final synthetic val$root:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lapp/hisabat/MainActivity$8;->this$0:Lapp/hisabat/MainActivity;

    iput-object p2, p0, Lapp/hisabat/MainActivity$8;->val$root:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 312
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lapp/hisabat/MainActivity$8;->this$0:Lapp/hisabat/MainActivity;

    iget-object v2, p0, Lapp/hisabat/MainActivity$8;->val$root:Lorg/json/JSONObject;

    invoke-static {v1, v2}, Lapp/hisabat/Backup;->restore(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 313
    iget-object v1, p0, Lapp/hisabat/MainActivity$8;->this$0:Lapp/hisabat/MainActivity;

    invoke-virtual {v1}, Lapp/hisabat/MainActivity;->reload()V

    .line 314
    iget-object v1, p0, Lapp/hisabat/MainActivity$8;->this$0:Lapp/hisabat/MainActivity;

    const-string v2, "\u062a\u0645\u062a \u0627\u0644\u0627\u0633\u062a\u0639\u0627\u062f\u0629"

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    goto :goto_0

    :catchall_0
    move-exception v1

    .line 316
    iget-object v1, p0, Lapp/hisabat/MainActivity$8;->this$0:Lapp/hisabat/MainActivity;

    invoke-virtual {v1}, Lapp/hisabat/MainActivity;->reload()V

    .line 317
    iget-object v1, p0, Lapp/hisabat/MainActivity$8;->this$0:Lapp/hisabat/MainActivity;

    const-string v2, "\u0641\u0634\u0644\u062a \u0627\u0644\u0627\u0633\u062a\u0639\u0627\u062f\u0629: \u0627\u0644\u0645\u0644\u0641 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0623\u0648 \u062a\u0627\u0644\u0641"

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 319
    :goto_0
    return-void
.end method
