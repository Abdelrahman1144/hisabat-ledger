.class Lapp/hisabat/Bio$4;
.super Landroid/hardware/fingerprint/FingerprintManager$AuthenticationCallback;
.source "Bio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Bio;->finger(Landroid/app/Activity;Lapp/hisabat/Bio$Cb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$cb:Lapp/hisabat/Bio$Cb;


# direct methods
.method constructor <init>(Lapp/hisabat/Bio$Cb;Landroid/app/Activity;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lapp/hisabat/Bio$4;->val$cb:Lapp/hisabat/Bio$Cb;

    iput-object p2, p0, Lapp/hisabat/Bio$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Landroid/hardware/fingerprint/FingerprintManager$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 1

    .line 92
    iget-object p1, p0, Lapp/hisabat/Bio$4;->val$cb:Lapp/hisabat/Bio$Cb;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Lapp/hisabat/Bio$Cb;->err(Ljava/lang/String;Z)V

    return-void
.end method

.method public onAuthenticationFailed()V
    .locals 3

    .line 94
    iget-object v0, p0, Lapp/hisabat/Bio$4;->val$a:Landroid/app/Activity;

    const-string v1, "\u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u062b\u0627\u0646\u064a\u0629"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/fingerprint/FingerprintManager$AuthenticationResult;)V
    .locals 0

    .line 91
    iget-object p1, p0, Lapp/hisabat/Bio$4;->val$cb:Lapp/hisabat/Bio$Cb;

    invoke-interface {p1}, Lapp/hisabat/Bio$Cb;->ok()V

    return-void
.end method
