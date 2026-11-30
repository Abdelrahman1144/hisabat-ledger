.class Lapp/hisabat/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/MainActivity;


# direct methods
.method constructor <init>(Lapp/hisabat/MainActivity;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lapp/hisabat/MainActivity$5;->this$0:Lapp/hisabat/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 145
    iget-object v0, p0, Lapp/hisabat/MainActivity$5;->this$0:Lapp/hisabat/MainActivity;

    invoke-virtual {v0, p1}, Lapp/hisabat/MainActivity;->m16lambda$onCreate$1$apphisabatMainActivity(Landroid/view/View;)V

    .line 146
    return-void
.end method
