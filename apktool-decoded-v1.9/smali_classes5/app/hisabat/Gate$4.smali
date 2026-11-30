.class Lapp/hisabat/Gate$4;
.super Ljava/lang/Object;
.source "Gate.java"

# interfaces
.implements Lapp/hisabat/Bio$Cb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Gate;->startAuth(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lapp/hisabat/Gate$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public err(Ljava/lang/String;Z)V
    .locals 1

    const/4 p1, 0x0

    .line 187
    sput-boolean p1, Lapp/hisabat/Gate;->authing:Z

    if-eqz p2, :cond_0

    .line 190
    :try_start_0
    sput-boolean p1, Lapp/hisabat/Gate;->locked:Z

    .line 191
    sput-boolean p1, Lapp/hisabat/Gate;->chosen:Z

    .line 192
    sget-object p1, Lapp/hisabat/Gate;->locks:Ljava/util/WeakHashMap;

    iget-object p2, p0, Lapp/hisabat/Gate$4;->val$a:Landroid/app/Activity;

    invoke-virtual {p1, p2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V

    .line 193
    iget-object p1, p0, Lapp/hisabat/Gate$4;->val$a:Landroid/app/Activity;

    const-string p2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0628\u0635\u0645\u0629 \u0623\u0648 \u0642\u0641\u0644 \u0634\u0627\u0634\u0629 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632\u060c \u0641\u062a\u062d\u0646\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 194
    iget-object p1, p0, Lapp/hisabat/Gate$4;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lapp/hisabat/Gate;->present(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public ok()V
    .locals 2

    const/4 v0, 0x0

    .line 180
    sput-boolean v0, Lapp/hisabat/Gate;->authing:Z

    .line 181
    sput-boolean v0, Lapp/hisabat/Gate;->locked:Z

    .line 182
    sput-boolean v0, Lapp/hisabat/Gate;->chosen:Z

    .line 183
    sget-object v0, Lapp/hisabat/Gate;->locks:Ljava/util/WeakHashMap;

    iget-object v1, p0, Lapp/hisabat/Gate$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V

    .line 184
    iget-object v0, p0, Lapp/hisabat/Gate$4;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/hisabat/Gate;->present(Landroid/app/Activity;)V

    return-void
.end method
