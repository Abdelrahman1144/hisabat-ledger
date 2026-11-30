.class Lapp/hisabat/Drawer$3;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 104
    iput-object p1, p0, Lapp/hisabat/Drawer$3;->this$0:Lapp/hisabat/Drawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 104
    iget-object p1, p0, Lapp/hisabat/Drawer$3;->this$0:Lapp/hisabat/Drawer;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lapp/hisabat/Drawer;->close(Z)V

    return-void
.end method
