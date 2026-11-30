.class Lapp/hisabat/Bio$3;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "Bio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/hisabat/Bio;->prompt(Landroid/app/Activity;Ljava/lang/String;Lapp/hisabat/Bio$Cb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$cb:Lapp/hisabat/Bio$Cb;


# direct methods
.method constructor <init>(Lapp/hisabat/Bio$Cb;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lapp/hisabat/Bio$3;->val$cb:Lapp/hisabat/Bio$Cb;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 1

    const/16 v0, 0xb

    if-eq p1, v0, :cond_0

    const/16 v0, 0xc

    if-eq p1, v0, :cond_0

    const/16 v0, 0xe

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 82
    :goto_0
    iget-object v0, p0, Lapp/hisabat/Bio$3;->val$cb:Lapp/hisabat/Bio$Cb;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, p1}, Lapp/hisabat/Bio$Cb;->err(Ljava/lang/String;Z)V

    return-void
.end method

.method public onAuthenticationFailed()V
    .locals 0

    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 0

    .line 79
    iget-object p1, p0, Lapp/hisabat/Bio$3;->val$cb:Lapp/hisabat/Bio$Cb;

    invoke-interface {p1}, Lapp/hisabat/Bio$Cb;->ok()V

    return-void
.end method
