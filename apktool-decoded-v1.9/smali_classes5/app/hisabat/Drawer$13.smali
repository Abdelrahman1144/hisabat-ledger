.class Lapp/hisabat/Drawer$13;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Lapp/hisabat/Bio$Cb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->toggleLock()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Drawer;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lapp/hisabat/Drawer$13;->this$0:Lapp/hisabat/Drawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public err(Ljava/lang/String;Z)V
    .locals 1

    .line 254
    iget-object p1, p0, Lapp/hisabat/Drawer$13;->this$0:Lapp/hisabat/Drawer;

    iget-object p1, p1, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    if-eqz p2, :cond_0

    const-string p2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0628\u0635\u0645\u0629 \u0623\u0648 \u0642\u0641\u0644 \u0634\u0627\u0634\u0629 \u0645\u0641\u0639\u0651\u0644"

    goto :goto_0

    :cond_0
    const-string p2, "\u0644\u0645 \u064a\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0642\u0641\u0644"

    :goto_0
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public ok()V
    .locals 3

    .line 248
    iget-object v0, p0, Lapp/hisabat/Drawer$13;->this$0:Lapp/hisabat/Drawer;

    iget-object v0, v0, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lapp/hisabat/Acc;->setLock(Landroid/content/Context;Z)V

    const/4 v0, 0x0

    .line 249
    sput-boolean v0, Lapp/hisabat/Gate;->locked:Z

    .line 250
    iget-object v1, p0, Lapp/hisabat/Drawer$13;->this$0:Lapp/hisabat/Drawer;

    iget-object v1, v1, Lapp/hisabat/Drawer;->a:Landroid/app/Activity;

    const-string v2, "\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0642\u0641\u0644"

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 251
    iget-object v0, p0, Lapp/hisabat/Drawer$13;->this$0:Lapp/hisabat/Drawer;

    iget-object v0, v0, Lapp/hisabat/Drawer;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/hisabat/Drawer$13;->this$0:Lapp/hisabat/Drawer;

    invoke-virtual {v0}, Lapp/hisabat/Drawer;->fill()V

    :cond_0
    return-void
.end method
