# Copyright (c) 2026 Abdelrahman A. Saeed. All rights reserved.
# Ownership marker: ABDO-OWN-hisabat-ledger-2026
# Copying, modification or redistribution without the owner's personal
# permission, marked with the ownership marker above, is not permitted.
.class public Lapp/hisabat/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field static final REQ_RESTORE:I = 0x4d


# instance fields
.field adapter:Landroid/widget/BaseAdapter;

.field data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Customer;",
            ">;"
        }
    .end annotation
.end field

.field empty:Landroid/widget/TextView;

.field list:Landroid/widget/ListView;

.field search:Landroid/widget/EditText;

.field sumOwe:Landroid/widget/TextView;

.field sumOwed:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    .line 25
    return-void
.end method


# virtual methods
.method backupDialog()V
    .locals 11

    .line 240
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 241
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 242
    const-string v2, "\u0627\u0644\u0646\u0633\u062e \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a"

    const/high16 v3, 0x41a00000    # 20.0f

    const v4, -0xe0d6cd

    invoke-static {p0, v2, v3, v4, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    invoke-static {p0}, Lapp/hisabat/Backup;->autoFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 244
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 245
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0622\u062e\u0631 \u0646\u0633\u062e\u0629 \u062a\u0644\u0642\u0627\u0626\u064a\u0629 \u0645\u062d\u0641\u0648\u0638\u0629 \u0639\u0644\u0649 \u062c\u0647\u0627\u0632\u0643 \u0628\u062a\u0627\u0631\u064a\u062e: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-static {v5, v6}, Lapp/hisabat/Ui;->dateTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 246
    :cond_0
    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u0633\u062e\u0629 \u062a\u0644\u0642\u0627\u0626\u064a\u0629 \u0645\u062d\u0641\u0648\u0638\u0629 \u0639\u0644\u0649 \u062c\u0647\u0627\u0632\u0643 \u0628\u0639\u062f."

    .line 244
    :goto_0
    nop

    .line 247
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n\u062a\u062d\u0641\u0638 \u0646\u0633\u062e\u0629 \u062a\u0644\u0642\u0627\u0626\u064a\u0629 \u0639\u0644\u0649 \u062c\u0647\u0627\u0632\u0643 \u0628\u0639\u062f \u0643\u0644 \u062a\u063a\u064a\u064a\u0631\u060c \u0648\u062a\u0646\u062d\u0630\u0641 \u0647\u0630\u0647 \u0627\u0644\u0646\u0633\u062e\u0629 \u0625\u0630\u0627 \u062d\u0630\u0641\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u060c \u0641\u0623\u0631\u0633\u0644 \u0646\u0633\u062e\u0629 \u0625\u0644\u0649 Google Drive \u0628\u064a\u0646 \u0641\u062a\u0631\u0629 \u0648\u0623\u062e\u0631\u0649."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0x84786c

    const/4 v5, 0x0

    invoke-static {p0, v1, v2, v3, v5}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 248
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v5, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 249
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    const v1, -0xf08992

    const/4 v2, -0x1

    const-string v3, "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a \u0627\u0644\u0622\u0646 (\u0645\u0634\u0627\u0631\u0643\u0629 / Drive)"

    invoke-static {p0, v3, v1, v2}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v1

    .line 251
    const-string v2, "\u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0645\u0646 \u0645\u0644\u0641"

    const v3, -0x110e0c

    invoke-static {p0, v2, v3, v4}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v2

    .line 252
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v6, 0x0

    const/16 v7, 0x10

    move-object v5, p0

    invoke-static/range {v3 .. v9}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    const/4 v10, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v7, 0x0

    const/16 v8, 0x8

    move-object v6, p0

    invoke-static/range {v4 .. v10}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    invoke-static {p0, v0}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    .line 255
    new-instance v3, Lapp/hisabat/MainActivity$6;

    invoke-direct {v3, p0, v0}, Lapp/hisabat/MainActivity$6;-><init>(Lapp/hisabat/MainActivity;Landroid/app/Dialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    new-instance v1, Lapp/hisabat/MainActivity$7;

    invoke-direct {v1, p0, v0}, Lapp/hisabat/MainActivity$7;-><init>(Lapp/hisabat/MainActivity;Landroid/app/Dialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 275
    return-void
.end method

.method backupNow()V
    .locals 6

    .line 279
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0}, Lapp/hisabat/Backup;->makeShareFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 280
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "content://app.hisabat.files/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 281
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.SEND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 282
    const-string v4, "application/json"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    const-string v4, "android.intent.extra.STREAM"

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 284
    const-string v4, "android.intent.extra.SUBJECT"

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 285
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 286
    invoke-virtual {v3, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 287
    const-string v1, "\u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629"

    invoke-static {v3, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lapp/hisabat/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 288
    goto :goto_0

    :catch_0
    move-exception v1

    .line 289
    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u0644\u0641 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 291
    :goto_0
    return-void
.end method

.method customerDialog(Lapp/hisabat/Db$Customer;)V
    .locals 10

    .line 324
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 325
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 326
    const/high16 v1, 0x41a00000    # 20.0f

    const v2, -0xe0d6cd

    const-string v3, "\u0639\u0645\u064a\u0644 \u062c\u062f\u064a\u062f"

    invoke-static {p0, v3, v1, v2, v0}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    const-string v0, "\u0627\u0633\u0645 \u0627\u0644\u0639\u0645\u064a\u0644"

    const/16 v1, 0x2001

    invoke-static {p0, v0, v1}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    .line 328
    const-string v1, "\u0631\u0642\u0645 \u0627\u0644\u0647\u0627\u062a\u0641 (\u0627\u062e\u062a\u064a\u0627\u0631\u064a)"

    const/4 v2, 0x3

    invoke-static {p0, v1, v2}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 329
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, -0x1

    const/4 v3, -0x2

    const/4 v5, 0x0

    const/16 v6, 0xe

    move-object v4, p0

    invoke-static/range {v2 .. v8}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    const/4 v9, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v6, 0x0

    const/16 v7, 0xa

    move-object v5, p0

    invoke-static/range {v3 .. v9}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    const v2, -0xf08992

    const-string v4, "\u062d\u0641\u0638"

    invoke-static {p0, v4, v2, v3}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v2

    .line 332
    const/4 v4, -0x2

    const/16 v7, 0x10

    invoke-static/range {v3 .. v9}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object p1

    .line 334
    new-instance v3, Lapp/hisabat/MainActivity$9;

    invoke-direct {v3, p0, v0, v1, p1}, Lapp/hisabat/MainActivity$9;-><init>(Lapp/hisabat/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 341
    return-void
.end method

.method public m14lambda$customerDialog$2$apphisabatMainActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 1

    .line 346
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    .line 347
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    const-string p2, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0627\u0633\u0645"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 349
    return-void

    .line 351
    :cond_0
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object p1

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p4, p2}, Lapp/hisabat/Db;->addCustomer(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    .line 352
    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    .line 353
    invoke-virtual {p0}, Lapp/hisabat/MainActivity;->reload()V

    .line 354
    new-instance p3, Landroid/content/Intent;

    const-class p4, Lapp/hisabat/CustomerActivity;

    invoke-direct {p3, p0, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 355
    const-string p4, "id"

    invoke-virtual {p3, p4, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 356
    invoke-virtual {p0, p3}, Lapp/hisabat/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 357
    return-void
.end method

.method public m15lambda$onCreate$0$apphisabatMainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 156
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lapp/hisabat/CustomerActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 157
    iget-object p2, p0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/hisabat/Db$Customer;

    iget-wide p2, p2, Lapp/hisabat/Db$Customer;->id:J

    const-string p4, "id"

    invoke-virtual {p1, p4, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 158
    invoke-virtual {p0, p1}, Lapp/hisabat/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 159
    return-void
.end method

.method public m16lambda$onCreate$1$apphisabatMainActivity(Landroid/view/View;)V
    .locals 0

    .line 164
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/hisabat/MainActivity;->customerDialog(Lapp/hisabat/Db$Customer;)V

    .line 165
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 295
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 296
    const/16 v0, 0x4d

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lapp/hisabat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lapp/hisabat/Backup;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/hisabat/Backup;->parse(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    invoke-static {p0, p1}, Lapp/hisabat/Rs;->ask(Lapp/hisabat/MainActivity;Lorg/json/JSONObject;)V

    .line 321
    return-void

    .line 300
    :catchall_0
    move-exception p1

    .line 301
    const-string p1, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u0644\u0641: \u062a\u0623\u0643\u062f \u0623\u0646\u0647 \u0645\u0644\u0641 \u0646\u0633\u062e\u0629 \u0635\u0627\u0644\u062d"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 302
    return-void

    .line 296
    :cond_1
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-static {p0}, Lapp/hisabat/MSel;->back(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 19

    .line 36
    move-object/from16 v7, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v7}, Lapp/hisabat/Th;->apply(Landroid/app/Activity;)V

    .line 37
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 39
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 40
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    const v12, -0xf08992

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 43
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v13, 0x41b00000    # 22.0f

    invoke-static {v7, v13}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v11, v1, v2, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 44
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 45
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 46
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    const-string v2, "\u062d\u0633\u0627\u0628\u0627\u062a"

    const/high16 v14, 0x41d00000    # 26.0f

    const/4 v15, -0x1

    invoke-static {v7, v2, v14, v15, v10}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    const-string v2, "\u062f\u0641\u062a\u0631 \u062f\u064a\u0648\u0646 \u0627\u0644\u0639\u0645\u0644\u0627\u0621"

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x481b22

    const/4 v6, 0x0

    invoke-static {v7, v2, v3, v4, v6}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 50
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    const-string v1, "\u0646\u0633\u062e \u0627\u062d\u062a\u064a\u0627\u0637\u064a"

    invoke-static {v7, v1, v3, v15, v10}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 52
    const v2, 0x26ffffff

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v2, v3, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 53
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v7, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v7, v13}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v7, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v13}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v1, v2, v14, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 54
    new-instance v2, Lapp/hisabat/MainActivity$1;

    invoke-direct {v2, v7}, Lapp/hisabat/MainActivity$1;-><init>(Lapp/hisabat/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v7}, Lapp/hisabat/Th;->chip(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v7}, Lapp/hisabat/Xl;->chip(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    const-string v0, "\u0644\u0643 \u0639\u0646\u062f \u0627\u0644\u0646\u0627\u0633"

    invoke-virtual {v7, v0}, Lapp/hisabat/MainActivity;->sumCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 63
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v7, Lapp/hisabat/MainActivity;->sumOwed:Landroid/widget/TextView;

    .line 64
    const-string v1, "\u0639\u0644\u064a\u0643 \u0644\u0644\u0646\u0627\u0633"

    invoke-virtual {v7, v1}, Lapp/hisabat/MainActivity;->sumCard(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 65
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v7, Lapp/hisabat/MainActivity;->sumOwe:Landroid/widget/TextView;

    .line 66
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v0, 0x0

    const/4 v1, -0x2

    const/16 v17, 0xa

    const/16 v18, 0x0

    move-object/from16 v2, p0

    move/from16 v3, v17

    move v10, v4

    move/from16 v4, v18

    move v5, v14

    move v14, v6

    move/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 68
    iput v10, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 69
    invoke-virtual {v12, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v0, -0x1

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v0, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    const-string v0, "\u0627\u0628\u062d\u062b \u0639\u0646 \u0639\u0645\u064a\u0644"

    const/4 v1, 0x1

    invoke-static {v7, v0, v1}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    .line 73
    iput-object v0, v7, Lapp/hisabat/MainActivity;->search:Landroid/widget/EditText;

    .line 74
    const v1, -0x1b1815

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v15, v1, v11, v7}, Lapp/hisabat/Ui;->stroke(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 75
    iget-object v13, v7, Lapp/hisabat/MainActivity;->search:Landroid/widget/EditText;

    const/16 v5, 0x10

    const/4 v6, 0x6

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/16 v3, 0x10

    const/16 v4, 0xe

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    iget-object v0, v7, Lapp/hisabat/MainActivity;->search:Landroid/widget/EditText;

    new-instance v1, Lapp/hisabat/MainActivity$2;

    invoke-direct {v1, v7}, Lapp/hisabat/MainActivity$2;-><init>(Lapp/hisabat/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 90
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, v7}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 91
    iput-object v0, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    .line 92
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 93
    iget-object v0, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(I)V

    .line 94
    iget-object v0, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v14}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 95
    iget-object v0, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v7, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x42c00000    # 96.0f

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 96
    new-instance v0, Lapp/hisabat/MainActivity$3;

    invoke-direct {v0, v7}, Lapp/hisabat/MainActivity$3;-><init>(Lapp/hisabat/MainActivity;)V

    .line 118
    iput-object v0, v7, Lapp/hisabat/MainActivity;->adapter:Landroid/widget/BaseAdapter;

    .line 119
    iget-object v2, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 120
    iget-object v0, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    new-instance v2, Lapp/hisabat/MainActivity$4;

    invoke-direct {v2, v7}, Lapp/hisabat/MainActivity$4;-><init>(Lapp/hisabat/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-static {v7, v0}, Lapp/hisabat/Th;->swipe(Landroid/app/Activity;Landroid/widget/ListView;)V

    .line 126
    iget-object v0, v7, Lapp/hisabat/MainActivity;->list:Landroid/widget/ListView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v15, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0639\u0645\u0644\u0627\u0621 \u0628\u0639\u062f\n\u0627\u0636\u063a\u0637 \u00ab\u0639\u0645\u064a\u0644 \u062c\u062f\u064a\u062f\u00bb \u0644\u0644\u0628\u062f\u0621"

    const v2, -0x84786c

    invoke-static {v7, v0, v1, v2, v14}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 129
    iput-object v0, v7, Lapp/hisabat/MainActivity;->empty:Landroid/widget/TextView;

    .line 130
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 131
    iget-object v0, v7, Lapp/hisabat/MainActivity;->empty:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 132
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v12, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 133
    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 134
    iget-object v1, v7, Lapp/hisabat/MainActivity;->empty:Landroid/widget/TextView;

    invoke-virtual {v8, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    const-string v0, "+  \u0639\u0645\u064a\u0644 \u062c\u062f\u064a\u062f"

    const v1, -0xf08992

    invoke-static {v7, v0, v1, v15}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v0

    .line 136
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v1, v2, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 137
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setElevation(F)V

    .line 138
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 139
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    invoke-direct {v1, v12, v12, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 140
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 141
    invoke-virtual {v8, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v1, Lapp/hisabat/MainActivity$5;

    invoke-direct {v1, v7}, Lapp/hisabat/MainActivity$5;-><init>(Lapp/hisabat/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    invoke-static {v8}, Lapp/hisabat/Ui;->rtl(Landroid/view/View;)V

    .line 149
    invoke-virtual {v7, v8}, Lapp/hisabat/MainActivity;->setContentView(Landroid/view/View;)V

    .line 150
    invoke-static/range {p0 .. p0}, Lapp/hisabat/Backup;->schedule(Landroid/content/Context;)V

    invoke-static/range {p0 .. p0}, Lapp/hisabat/MSel;->install(Lapp/hisabat/MainActivity;)V

    invoke-static/range {p0 .. p0}, Lapp/hisabat/Skin;->apply(Lapp/hisabat/MainActivity;)V

    invoke-static/range {p0 .. p0}, Lapp/hisabat/SelM;->install(Lapp/hisabat/MainActivity;)V

    .line 151
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 179
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 180
    invoke-virtual {p0}, Lapp/hisabat/MainActivity;->reload()V

    .line 181
    return-void
.end method

.method reload()V
    .locals 11

    .line 184
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lapp/hisabat/Db;->customers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 185
    nop

    .line 186
    nop

    .line 187
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    move-wide v4, v2

    move-wide v6, v4

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_2

    .line 194
    iget-object v1, p0, Lapp/hisabat/MainActivity;->sumOwed:Landroid/widget/TextView;

    invoke-static {v4, v5}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v1, p0, Lapp/hisabat/MainActivity;->sumOwe:Landroid/widget/TextView;

    invoke-static {v6, v7}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v1

    iget-object v2, p0, Lapp/hisabat/MainActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lapp/hisabat/Db;->customers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    .line 197
    iget-object v1, p0, Lapp/hisabat/MainActivity;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 198
    iget-object v1, p0, Lapp/hisabat/MainActivity;->empty:Landroid/widget/TextView;

    iget-object v2, p0, Lapp/hisabat/MainActivity;->data:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    :cond_0
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 199
    iget-object v1, p0, Lapp/hisabat/MainActivity;->empty:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0639\u0645\u0644\u0627\u0621 \u0628\u0639\u062f\n\u0627\u0636\u063a\u0637 \u00ab\u0639\u0645\u064a\u0644 \u062c\u062f\u064a\u062f\u00bb \u0644\u0644\u0628\u062f\u0621"

    goto :goto_2

    :cond_1
    const-string v0, "\u0644\u0627 \u0646\u062a\u0627\u0626\u062c"

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    return-void

    .line 187
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/hisabat/Db$Customer;

    .line 188
    iget-wide v9, v8, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v9, v9, v2

    if-lez v9, :cond_3

    .line 189
    iget-wide v8, v8, Lapp/hisabat/Db$Customer;->balance:J

    add-long/2addr v4, v8

    .line 190
    goto :goto_0

    .line 191
    :cond_3
    iget-wide v8, v8, Lapp/hisabat/Db$Customer;->balance:J

    sub-long/2addr v6, v8

    goto :goto_0
.end method

.method row(Lapp/hisabat/Db$Customer;)Landroid/view/View;
    .locals 1

    invoke-static {p0, p1}, Lapp/hisabat/Skin;->row(Lapp/hisabat/MainActivity;Lapp/hisabat/Db$Customer;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lapp/hisabat/MainActivity;->row0(Lapp/hisabat/Db$Customer;)Landroid/view/View;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method row0(Lapp/hisabat/Db$Customer;)Landroid/view/View;
    .locals 21

    .line 203
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-wide v0, v8, Lapp/hisabat/Db$Customer;->balance:J

    const-wide/16 v9, 0x0

    cmp-long v0, v0, v9

    const v11, -0x84786c

    if-lez v0, :cond_0

    const v0, -0x3dbef4

    :goto_0
    move v12, v0

    goto :goto_1

    :cond_0
    iget-wide v0, v8, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v0, v0, v9

    if-gez v0, :cond_1

    const v0, -0xea7fc3

    goto :goto_0

    :cond_1
    move v12, v11

    .line 204
    :goto_1
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 205
    const/16 v0, 0x10

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 206
    const/high16 v0, 0x41800000    # 16.0f

    const/4 v14, -0x1

    invoke-static {v14, v0, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 207
    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v7, v15}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 208
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v13, v1, v2, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 209
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 210
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v5, 0x0

    invoke-virtual {v6, v5, v1, v5, v0}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 211
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v14, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    iget-object v0, v8, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    const-string v0, "\u061f"

    goto :goto_2

    :cond_2
    iget-object v0, v8, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_2
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v7, v0, v1, v12, v3}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 213
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 214
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 215
    iget-wide v1, v8, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v1, v1, v9

    if-lez v1, :cond_3

    const v1, -0x2131d

    goto :goto_3

    :cond_3
    iget-wide v1, v8, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v1, v1, v9

    if-gez v1, :cond_4

    const v1, -0x1c0b18

    goto :goto_3

    :cond_4
    const v1, -0x110e0c

    :goto_3
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 216
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    iget-object v0, v8, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    const v1, -0xe0d6cd

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v7, v0, v2, v1, v3}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    iget v0, v8, Lapp/hisabat/Db$Customer;->count:I

    if-nez v0, :cond_5

    const-string v0, "\u0628\u062f\u0648\u0646 \u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    goto :goto_4

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0622\u062e\u0631 \u062d\u0631\u0643\u0629 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v8, Lapp/hisabat/Db$Customer;->lastTs:J

    invoke-static {v2, v3}, Lapp/hisabat/Ui;->date(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v7, v0, v3, v11, v5}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    const/16 v16, 0xc

    const/16 v17, 0x0

    const/4 v0, 0x0

    const/4 v1, -0x2

    const/16 v18, 0xc

    const/16 v19, 0x0

    const/high16 v14, 0x41880000    # 17.0f

    move-object/from16 v2, p0

    const/4 v11, 0x1

    move/from16 v3, v18

    move-object v9, v4

    const/4 v10, -0x2

    move/from16 v4, v19

    move v10, v5

    move/from16 v5, v16

    move-object/from16 v20, v6

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput v15, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 223
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    iget-wide v1, v8, Lapp/hisabat/Db$Customer;->balance:J

    invoke-static {v1, v2}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1, v14, v12, v11}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 226
    iget-wide v2, v8, Lapp/hisabat/Db$Customer;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_6

    const-string v2, "\u0639\u0644\u064a\u0647"

    goto :goto_5

    :cond_6
    iget-wide v2, v8, Lapp/hisabat/Db$Customer;->balance:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_7

    const-string v2, "\u0644\u0647"

    goto :goto_5

    :cond_7
    const-string v2, "\u0645\u0633\u0648\u0651\u0649"

    :goto_5
    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x84786c

    invoke-static {v7, v2, v3, v4, v10}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 227
    const/4 v3, 0x6

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 228
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 229
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    move-object/from16 v1, v20

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    return-object v1
.end method

.method sumCard(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 1

    invoke-static {p0, p1}, Lapp/hisabat/Skin;->sumCard(Lapp/hisabat/MainActivity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lapp/hisabat/MainActivity;->sumCard0(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method sumCard0(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 168
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 170
    const v2, 0x26ffffff

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3, p0}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v4}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 172
    const v2, -0x2c1016

    const/4 v3, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, p1, v4, v2, v3}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    const/high16 p1, 0x41900000    # 18.0f

    const/4 v2, -0x1

    const-string v3, "0"

    invoke-static {p0, v3, p1, v2, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    return-object v0
.end method
