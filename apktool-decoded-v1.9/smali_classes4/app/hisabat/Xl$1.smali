.class Lapp/hisabat/Xl$1;
.super Ljava/lang/Object;
.source "Xl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Xl;->chip(Landroid/app/Activity;)Landroid/view/View;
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

    .line 42
    iput-object p1, p0, Lapp/hisabat/Xl$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 43
    iget-object p1, p0, Lapp/hisabat/Xl$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lapp/hisabat/Xl;->share(Landroid/app/Activity;)V

    return-void
.end method
