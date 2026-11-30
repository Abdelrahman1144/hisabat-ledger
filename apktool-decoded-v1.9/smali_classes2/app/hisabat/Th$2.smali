.class Lapp/hisabat/Th$2;
.super Ljava/lang/Object;
.source "Th.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Th;->chooser(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$dd:[Landroid/app/Dialog;

.field private final synthetic val$mode:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I[Landroid/app/Dialog;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lapp/hisabat/Th$2;->val$a:Landroid/app/Activity;

    iput p2, p0, Lapp/hisabat/Th$2;->val$mode:I

    iput-object p3, p0, Lapp/hisabat/Th$2;->val$dd:[Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 134
    iget-object p1, p0, Lapp/hisabat/Th$2;->val$a:Landroid/app/Activity;

    const-string v0, "hisabat_theme"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "mode"

    iget v2, p0, Lapp/hisabat/Th$2;->val$mode:I

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 135
    iget-object p1, p0, Lapp/hisabat/Th$2;->val$dd:[Landroid/app/Dialog;

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 136
    iget-object p1, p0, Lapp/hisabat/Th$2;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method
