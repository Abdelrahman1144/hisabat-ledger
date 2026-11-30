.class Lapp/hisabat/Rs$2;
.super Ljava/lang/Object;
.source "Rs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Rs;->ask(Lapp/hisabat/MainActivity;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Lapp/hisabat/MainActivity;

.field private final synthetic val$d:Landroid/app/Dialog;

.field private final synthetic val$j:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Lapp/hisabat/MainActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lapp/hisabat/Rs$2;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lapp/hisabat/Rs$2;->val$a:Lapp/hisabat/MainActivity;

    iput-object p3, p0, Lapp/hisabat/Rs$2;->val$j:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 45
    iget-object p1, p0, Lapp/hisabat/Rs$2;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lapp/hisabat/Rs$2;->val$a:Lapp/hisabat/MainActivity;

    iget-object v0, p0, Lapp/hisabat/Rs$2;->val$j:Lorg/json/JSONObject;

    invoke-static {p1, v0}, Lapp/hisabat/Rs;->doReplace(Lapp/hisabat/MainActivity;Lorg/json/JSONObject;)V

    return-void
.end method
