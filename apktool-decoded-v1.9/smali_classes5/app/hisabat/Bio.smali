.class public Lapp/hisabat/Bio;
.super Ljava/lang/Object;
.source "Bio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/hisabat/Bio$Cb;
    }
.end annotation


# static fields
.field static final CANCEL:Ljava/lang/String; = "\u0625\u0644\u063a\u0627\u0621"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static auth(Landroid/app/Activity;Ljava/lang/String;Lapp/hisabat/Bio$Cb;)V
    .locals 2

    .line 50
    :try_start_0
    invoke-static {p0}, Lapp/hisabat/Bio;->ready(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0628\u0635\u0645\u0629 \u0623\u0648 \u0642\u0641\u0644 \u0634\u0627\u0634\u0629 \u0645\u0641\u0639\u0651\u0644 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632"

    const/4 p1, 0x1

    invoke-interface {p2, p0, p1}, Lapp/hisabat/Bio$Cb;->err(Ljava/lang/String;Z)V

    return-void

    .line 51
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Lapp/hisabat/Bio;->prompt(Landroid/app/Activity;Ljava/lang/String;Lapp/hisabat/Bio$Cb;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p2}, Lapp/hisabat/Bio;->finger(Landroid/app/Activity;Lapp/hisabat/Bio$Cb;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p0, "\u062a\u0639\u0630\u0631 \u0627\u0644\u062a\u062d\u0642\u0642"

    const/4 p1, 0x0

    .line 53
    invoke-interface {p2, p0, p1}, Lapp/hisabat/Bio$Cb;->err(Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method

.method static exec()Ljava/util/concurrent/Executor;
    .locals 2

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 59
    new-instance v1, Lapp/hisabat/Bio$1;

    invoke-direct {v1, v0}, Lapp/hisabat/Bio$1;-><init>(Landroid/os/Handler;)V

    return-object v1
.end method

.method static finger(Landroid/app/Activity;Lapp/hisabat/Bio$Cb;)V
    .locals 7

    const-string v0, "fingerprint"

    .line 89
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/hardware/fingerprint/FingerprintManager;

    const/4 v2, 0x0

    .line 90
    new-instance v3, Landroid/os/CancellationSignal;

    invoke-direct {v3}, Landroid/os/CancellationSignal;-><init>()V

    const/4 v4, 0x0

    new-instance v5, Lapp/hisabat/Bio$4;

    invoke-direct {v5, p1, p0}, Lapp/hisabat/Bio$4;-><init>(Lapp/hisabat/Bio$Cb;Landroid/app/Activity;)V

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/hardware/fingerprint/FingerprintManager;->authenticate(Landroid/hardware/fingerprint/FingerprintManager$CryptoObject;Landroid/os/CancellationSignal;ILandroid/hardware/fingerprint/FingerprintManager$AuthenticationCallback;Landroid/os/Handler;)V

    return-void
.end method

.method static prompt(Landroid/app/Activity;Ljava/lang/String;Lapp/hisabat/Bio$Cb;)V
    .locals 2

    .line 63
    invoke-static {}, Lapp/hisabat/Bio;->exec()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 64
    new-instance v1, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v1, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v1, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 66
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x1e

    if-lt p0, p1, :cond_0

    const p0, 0x80ff

    .line 68
    invoke-virtual {v1, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    goto :goto_0

    :cond_0
    const/16 p1, 0x1d

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    .line 71
    invoke-virtual {v1, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setDeviceCredentialAllowed(Z)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    goto :goto_0

    .line 73
    :cond_1
    new-instance p0, Lapp/hisabat/Bio$2;

    invoke-direct {p0}, Lapp/hisabat/Bio$2;-><init>()V

    const-string p1, "\u0625\u0644\u063a\u0627\u0621"

    invoke-virtual {v1, p1, v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 77
    :goto_0
    invoke-virtual {v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object p0

    .line 78
    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v1, Lapp/hisabat/Bio$3;

    invoke-direct {v1, p2}, Lapp/hisabat/Bio$3;-><init>(Lapp/hisabat/Bio$Cb;)V

    invoke-virtual {p0, p1, v0, v1}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V

    return-void
.end method

.method public static ready(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    .line 29
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x1

    if-lt v1, v2, :cond_1

    .line 31
    const-class v1, Landroid/hardware/biometrics/BiometricManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/biometrics/BiometricManager;

    if-eqz p0, :cond_0

    const v1, 0x80ff

    .line 32
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/BiometricManager;->canAuthenticate(I)I

    move-result p0

    if-nez p0, :cond_0

    return v3

    :cond_0
    return v0

    :cond_1
    const/16 v2, 0x1d

    if-ne v1, v2, :cond_4

    const-string v1, "keyguard"

    .line 36
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    if-eqz v1, :cond_2

    .line 37
    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v1

    if-eqz v1, :cond_2

    return v3

    .line 38
    :cond_2
    const-class v1, Landroid/hardware/biometrics/BiometricManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/biometrics/BiometricManager;

    if-eqz p0, :cond_3

    .line 39
    invoke-virtual {p0}, Landroid/hardware/biometrics/BiometricManager;->canAuthenticate()I

    move-result p0

    if-nez p0, :cond_3

    return v3

    :cond_3
    return v0

    :cond_4
    const-string v1, "fingerprint"

    .line 41
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/fingerprint/FingerprintManager;

    if-eqz p0, :cond_5

    .line 42
    invoke-virtual {p0}, Landroid/hardware/fingerprint/FingerprintManager;->isHardwareDetected()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Landroid/hardware/fingerprint/FingerprintManager;->hasEnrolledFingerprints()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_5

    return v3

    :catchall_0
    :cond_5
    return v0
.end method
