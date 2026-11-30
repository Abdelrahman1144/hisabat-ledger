.class Lapp/hisabat/Drawer$1;
.super Ljava/lang/Object;
.source "Drawer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Drawer;->install(Landroid/app/Activity;)V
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

    .line 61
    iput-object p1, p0, Lapp/hisabat/Drawer$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 61
    sget-object p1, Lapp/hisabat/Drawer;->all:Ljava/util/WeakHashMap;

    iget-object v0, p0, Lapp/hisabat/Drawer$1;->val$a:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Drawer;

    invoke-virtual {p1}, Lapp/hisabat/Drawer;->open()V

    return-void
.end method
