.class Lapp/hisabat/Rb$1;
.super Ljava/lang/Object;
.source "Rb.java"

# interfaces
.implements Lapp/hisabat/Ui$Yes;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Rb;->restoreAll(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$cr:Landroid/content/ContentResolver;

.field private final synthetic val$latest:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/ContentResolver;Ljava/util/HashMap;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lapp/hisabat/Rb$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lapp/hisabat/Rb$1;->val$cr:Landroid/content/ContentResolver;

    iput-object p3, p0, Lapp/hisabat/Rb$1;->val$latest:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 192
    iget-object v0, p0, Lapp/hisabat/Rb$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lapp/hisabat/Rb$1;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, p0, Lapp/hisabat/Rb$1;->val$latest:Ljava/util/HashMap;

    invoke-static {v0, v1, v2}, Lapp/hisabat/Rb;->doRestoreAll(Landroid/app/Activity;Landroid/content/ContentResolver;Ljava/util/HashMap;)V

    return-void
.end method
