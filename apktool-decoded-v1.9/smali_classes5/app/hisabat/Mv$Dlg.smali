.class Lapp/hisabat/Mv$Dlg;
.super Ljava/lang/Object;
.source "Mv.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/hisabat/Mv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Dlg"
.end annotation


# instance fields
.field body:Landroid/widget/LinearLayout;

.field root:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 198
    iget-object v0, p0, Lapp/hisabat/Mv$Dlg;->root:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lapp/hisabat/Gate;->detach(Landroid/view/View;)V

    return-void
.end method
