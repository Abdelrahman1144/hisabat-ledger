.class Lapp/hisabat/Drawer$2;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->open()V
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

    .line 96
    iput-object p1, p0, Lapp/hisabat/Drawer$2;->this$0:Lapp/hisabat/Drawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x4

    if-ne p2, p1, :cond_1

    .line 98
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lapp/hisabat/Drawer$2;->this$0:Lapp/hisabat/Drawer;

    invoke-virtual {p1, p2}, Lapp/hisabat/Drawer;->close(Z)V

    :cond_0
    return p2

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
