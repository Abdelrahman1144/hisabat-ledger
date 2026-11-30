.class Lapp/hisabat/Drawer$5;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->item(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/hisabat/Drawer;

.field private final synthetic val$r:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lapp/hisabat/Drawer;Ljava/lang/Runnable;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lapp/hisabat/Drawer$5;->this$0:Lapp/hisabat/Drawer;

    iput-object p2, p0, Lapp/hisabat/Drawer$5;->val$r:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 169
    iget-object p1, p0, Lapp/hisabat/Drawer$5;->val$r:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
