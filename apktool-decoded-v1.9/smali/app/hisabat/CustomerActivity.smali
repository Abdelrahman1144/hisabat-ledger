# Copyright (c) 2026 Abdelrahman A. Saeed. All rights reserved.
# Ownership marker: ABDO-OWN-hisabat-ledger-2026
# Copying, modification or redistribution without the owner's personal
# permission, marked with the ownership marker above, is not permitted.
.class public Lapp/hisabat/CustomerActivity;
.super Landroid/app/Activity;
.source "CustomerActivity.java"


# instance fields
.field adapter:Landroid/widget/BaseAdapter;

.field balance:Landroid/widget/TextView;

.field cid:J

.field cust:Lapp/hisabat/Db$Customer;

.field empty:Landroid/widget/TextView;

.field pickedTs:J

.field status:Landroid/widget/TextView;

.field subtitle:Landroid/widget/TextView;

.field title:Landroid/widget/TextView;

.field txs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/hisabat/Db$Tx;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    .line 30
    return-void
.end method


# virtual methods
.method act(I)V
    .locals 11

    .line 398
    if-nez p1, :cond_2

    .line 399
    iget-object p1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object p1, p1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object p1, p1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 403
    :cond_0
    new-instance p1, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tel:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v1, v1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.DIAL"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lapp/hisabat/CustomerActivity;->startActivity(Landroid/content/Intent;)V

    .line 404
    return-void

    .line 400
    :cond_1
    :goto_0
    const-string p1, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0631\u0642\u0645 \u0647\u0627\u062a\u0641"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 401
    return-void

    .line 407
    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "\u0643\u0634\u0641 \u062d\u0633\u0627\u0628: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v2, v2, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 409
    iget-object p1, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v0

    :goto_1
    if-gez p1, :cond_5

    .line 417
    iget-object p1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-wide v2, p1, Lapp/hisabat/Db$Customer;->balance:J

    .line 418
    const-string p1, "\u0627\u0644\u0631\u0635\u064a\u062f: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v2, v3}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    const-string v0, " (\u0639\u0644\u064a\u0647)"

    goto :goto_2

    :cond_3
    if-gez v0, :cond_4

    const-string v0, " (\u0644\u0647)"

    goto :goto_2

    :cond_4
    const-string v0, ""

    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 420
    const-string v0, "text/plain"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 421
    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 422
    const-string v0, "\u0645\u0634\u0627\u0631\u0643\u0629"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/hisabat/CustomerActivity;->startActivity(Landroid/content/Intent;)V

    .line 423
    return-void

    .line 410
    :cond_5
    iget-object v3, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/hisabat/Db$Tx;

    .line 411
    iget-wide v4, v3, Lapp/hisabat/Db$Tx;->ts:J

    invoke-static {v4, v5}, Lapp/hisabat/Ui;->date(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " | "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v3, Lapp/hisabat/Db$Tx;->type:I

    if-ne v5, v0, :cond_6

    const-string v5, "\u0623\u0639\u0637\u064a\u062a "

    goto :goto_3

    :cond_6
    const-string v5, "\u0623\u062e\u0630\u062a "

    :goto_3
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v3, Lapp/hisabat/Db$Tx;->amount:J

    invoke-static {v5, v6}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    iget-object v4, v3, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    if-eqz v4, :cond_7

    iget-object v4, v3, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 413
    const-string v4, " ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v3, v3, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    :cond_7
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 409
    add-int/lit8 p1, p1, -0x1

    goto/16 :goto_1

    .line 425
    :cond_8
    const/4 v1, 0x2

    const-string v2, "\u062d\u0641\u0638"

    const-string v3, "\u062d\u0630\u0641 \u0627\u0644\u0639\u0645\u064a\u0644"

    if-ne p1, v1, :cond_9

    .line 426
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 427
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 428
    const/high16 v1, 0x41a00000    # 20.0f

    const v4, -0xe0d6cd

    const-string v5, "\u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0639\u0645\u064a\u0644"

    invoke-static {p0, v5, v1, v4, v0}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 429
    const-string v3, "\u0627\u0633\u0645 \u0627\u0644\u0639\u0645\u064a\u0644"

    invoke-static {p0, v3, v0}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    .line 430
    const/4 v1, 0x3

    const-string v3, "\u0631\u0642\u0645 \u0627\u0644\u0647\u0627\u062a\u0641"

    invoke-static {p0, v3, v1}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 431
    iget-object v3, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v3, v3, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 432
    iget-object v3, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v3, v3, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 433
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v7, 0x0

    const/16 v8, 0xe

    move-object v6, p0

    invoke-static/range {v4 .. v10}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    const/16 v8, 0xa

    invoke-static/range {v4 .. v10}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    const v3, -0xf08992

    invoke-static {p0, v2, v3, v4}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v2

    .line 436
    const/4 v8, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v6, 0x0

    const/16 v7, 0x10

    move-object v5, p0

    invoke-static/range {v3 .. v9}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    invoke-static {p0, p1}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object p1

    .line 438
    new-instance v3, Lapp/hisabat/CustomerActivity$14;

    invoke-direct {v3, p0, v0, v1, p1}, Lapp/hisabat/CustomerActivity$14;-><init>(Lapp/hisabat/CustomerActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 444
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 445
    return-void

    .line 447
    :cond_9
    new-instance p1, Lapp/hisabat/CustomerActivity$15;

    invoke-direct {p1, p0}, Lapp/hisabat/CustomerActivity$15;-><init>(Lapp/hisabat/CustomerActivity;)V

    const-string v0, "\u0633\u064a\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0639\u0645\u064a\u0644 \u0648\u0643\u0644 \u0645\u0639\u0627\u0645\u0644\u0627\u062a\u0647 \u0646\u0647\u0627\u0626\u064a\u0627\u064b."

    const-string v2, "\u062d\u0630\u0641"

    invoke-static {p0, v3, v0, v2, p1}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    .line 453
    return-void
.end method

.method public m0lambda$act$12$apphisabatCustomerActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 2

    .line 458
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    .line 459
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 460
    const-string p2, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0627\u0633\u0645"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 461
    return-void

    .line 463
    :cond_0
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object p1

    iget-wide v0, p0, Lapp/hisabat/CustomerActivity;->cid:J

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, v1, p4, p2}, Lapp/hisabat/Db;->updateCustomer(JLjava/lang/String;Ljava/lang/String;)V

    .line 464
    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    .line 465
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->reload()V

    .line 466
    return-void
.end method

.method public m10lambda$txDialog$9$apphisabatCustomerActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 347
    iget-wide v0, p0, Lapp/hisabat/CustomerActivity;->pickedTs:J

    new-instance p2, Lapp/hisabat/CustomerActivity$12;

    invoke-direct {p2, p0, p1}, Lapp/hisabat/CustomerActivity$12;-><init>(Lapp/hisabat/CustomerActivity;Landroid/widget/TextView;)V

    invoke-static {p0, v0, v1, p2}, Lapp/hisabat/Ui;->pickDate(Landroid/app/Activity;JLapp/hisabat/Ui$DateCb;)V

    .line 353
    return-void
.end method

.method public m11lambda$txOptions$5$apphisabatCustomerActivity(Landroid/app/Dialog;Lapp/hisabat/Db$Tx;Landroid/view/View;)V
    .locals 0

    .line 276
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 277
    iget p1, p2, Lapp/hisabat/Db$Tx;->type:I

    invoke-virtual {p0, p2, p1}, Lapp/hisabat/CustomerActivity;->txDialog(Lapp/hisabat/Db$Tx;I)V

    .line 278
    return-void
.end method

.method public m12lambda$txOptions$6$apphisabatCustomerActivity(Lapp/hisabat/Db$Tx;)V
    .locals 3

    .line 295
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    iget-wide v1, p1, Lapp/hisabat/Db$Tx;->id:J

    invoke-virtual {v0, v1, v2}, Lapp/hisabat/Db;->deleteTx(J)V

    .line 296
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->reload()V

    .line 297
    return-void
.end method

.method public m13lambda$txOptions$7$apphisabatCustomerActivity(Landroid/app/Dialog;Lapp/hisabat/Db$Tx;Landroid/view/View;)V
    .locals 1

    .line 283
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 284
    new-instance p1, Lapp/hisabat/CustomerActivity$9;

    invoke-direct {p1, p0, p2}, Lapp/hisabat/CustomerActivity$9;-><init>(Lapp/hisabat/CustomerActivity;Lapp/hisabat/Db$Tx;)V

    const-string p2, "\u062d\u0630\u0641 \u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0629"

    const-string p3, "\u0647\u0644 \u062a\u0631\u064a\u062f \u062d\u0630\u0641 \u0647\u0630\u0647 \u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0629\u061f"

    const-string v0, "\u062d\u0630\u0641"

    invoke-static {p0, p2, p3, v0, p1}, Lapp/hisabat/Ui;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/hisabat/Ui$Yes;)V

    .line 290
    return-void
.end method

.method public m1lambda$act$13$apphisabatCustomerActivity()V
    .locals 3

    .line 471
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    iget-wide v1, p0, Lapp/hisabat/CustomerActivity;->cid:J

    invoke-virtual {v0, v1, v2}, Lapp/hisabat/Db;->deleteCustomer(J)V

    .line 472
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->finish()V

    .line 473
    return-void
.end method

.method public m2lambda$menu$11$apphisabatCustomerActivity([Landroid/app/Dialog;ILandroid/view/View;)V
    .locals 0

    const/4 p3, 0x0

    aget-object p1, p1, p3

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object p2, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-static {p0, p1, p2}, Lapp/hisabat/Th;->sharePdf(Landroid/app/Activity;Lapp/hisabat/Db$Customer;Ljava/util/List;)V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-le p2, p1, :cond_1

    add-int/lit8 p2, p2, -0x1

    :cond_1
    invoke-virtual {p0, p2}, Lapp/hisabat/CustomerActivity;->act(I)V

    return-void
.end method

.method public m3lambda$onCreate$0$apphisabatCustomerActivity(Landroid/view/View;)V
    .locals 0

    .line 164
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->finish()V

    .line 165
    return-void
.end method

.method public m4lambda$onCreate$1$apphisabatCustomerActivity(Landroid/view/View;)V
    .locals 0

    .line 170
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->menu()V

    .line 171
    return-void
.end method

.method public m5lambda$onCreate$2$apphisabatCustomerActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 176
    iget-object p1, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/hisabat/Db$Tx;

    invoke-virtual {p0, p1}, Lapp/hisabat/CustomerActivity;->txOptions(Lapp/hisabat/Db$Tx;)V

    .line 177
    return-void
.end method

.method public m6lambda$onCreate$3$apphisabatCustomerActivity(Landroid/view/View;)V
    .locals 1

    .line 182
    const/4 p1, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/hisabat/CustomerActivity;->txDialog(Lapp/hisabat/Db$Tx;I)V

    .line 183
    return-void
.end method

.method public m7lambda$onCreate$4$apphisabatCustomerActivity(Landroid/view/View;)V
    .locals 1

    .line 188
    const/4 p1, 0x0

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lapp/hisabat/CustomerActivity;->txDialog(Lapp/hisabat/Db$Tx;I)V

    .line 189
    return-void
.end method

.method public m8lambda$txDialog$10$apphisabatCustomerActivity(Landroid/widget/EditText;Lapp/hisabat/Db$Tx;ILandroid/widget/EditText;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 14

    .line 358
    move-object v0, p0

    move-object/from16 v1, p2

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lapp/hisabat/Ui;->parseAmount(Ljava/lang/String;)J

    move-result-wide v9

    .line 359
    const-wide/16 v2, 0x0

    cmp-long v4, v9, v2

    if-gez v4, :cond_0

    .line 360
    const-string v1, "\u0627\u0643\u062a\u0628 \u0645\u0628\u0644\u063a\u0627\u064b \u0635\u062d\u064a\u062d\u0627\u064b"

    move-object v2, p1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 361
    return-void

    .line 363
    :cond_0
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v4

    if-nez v1, :cond_1

    move-wide v1, v2

    goto :goto_0

    :cond_1
    iget-wide v1, v1, Lapp/hisabat/Db$Tx;->id:J

    :goto_0
    iget-wide v6, v0, Lapp/hisabat/CustomerActivity;->cid:J

    invoke-virtual/range {p4 .. p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    iget-wide v12, v0, Lapp/hisabat/CustomerActivity;->pickedTs:J

    move-object v3, v4

    move-wide v4, v1

    move/from16 v8, p3

    invoke-virtual/range {v3 .. v13}, Lapp/hisabat/Db;->saveTx(JJIJLjava/lang/String;J)V

    .line 364
    invoke-virtual/range {p5 .. p5}, Landroid/app/Dialog;->dismiss()V

    .line 365
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->reload()V

    .line 366
    return-void
.end method

.method public m9lambda$txDialog$8$apphisabatCustomerActivity(Landroid/widget/TextView;J)V
    .locals 2

    .line 340
    iput-wide p2, p0, Lapp/hisabat/CustomerActivity;->pickedTs:J

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2, p3}, Lapp/hisabat/Ui;->date(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    return-void
.end method

.method menu()V
    .locals 17

    .line 369
    move-object/from16 v7, p0

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 370
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 371
    iget-object v1, v7, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v1, v1, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    const/high16 v2, 0x41980000    # 19.0f

    const v9, -0xe0d6cd

    invoke-static {v7, v1, v2, v9, v0}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    const/4 v10, 0x5

    new-array v11, v10, [Ljava/lang/String;

    const-string v1, "\u0627\u062a\u0635\u0627\u0644"

    const/4 v12, 0x0

    aput-object v1, v11, v12

    const-string v1, "\u062a\u0635\u062f\u064a\u0631 \u0643\u0634\u0641 PDF"

    aput-object v1, v11, v0

    const/4 v1, 0x2

    const-string v2, "\u0645\u0634\u0627\u0631\u0643\u0629 \u0643\u0634\u0641 \u0646\u0635\u064a"

    aput-object v2, v11, v1

    const/4 v1, 0x3

    const-string v2, "\u062a\u0639\u062f\u064a\u0644 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0639\u0645\u064a\u0644"

    aput-object v2, v11, v1

    const-string v1, "\u062d\u0630\u0641 \u0627\u0644\u0639\u0645\u064a\u0644"

    const/4 v13, 0x4

    aput-object v1, v11, v13

    .line 373
    new-array v14, v0, [Landroid/app/Dialog;

    .line 374
    move v15, v12

    :goto_0
    if-lt v15, v10, :cond_0

    .line 385
    invoke-static {v7, v8}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    .line 386
    aput-object v0, v14, v12

    .line 387
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 388
    return-void

    .line 375
    :cond_0
    nop

    .line 376
    aget-object v0, v11, v15

    if-ne v15, v13, :cond_1

    const v1, -0x2131d

    goto :goto_1

    :cond_1
    const v1, -0x110e0c

    :goto_1
    if-ne v15, v13, :cond_2

    const v2, -0x3dbef4

    goto :goto_2

    :cond_2
    move v2, v9

    :goto_2
    invoke-static {v7, v0, v1, v2}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v6

    .line 377
    if-nez v15, :cond_3

    const/16 v0, 0xe

    goto :goto_3

    :cond_3
    const/16 v0, 0x8

    :goto_3
    move v4, v0

    const/4 v5, 0x0

    const/16 v16, 0x0

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/4 v3, 0x0

    move-object/from16 v2, p0

    move-object v9, v6

    move/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    new-instance v0, Lapp/hisabat/CustomerActivity$13;

    invoke-direct {v0, v7, v14, v15}, Lapp/hisabat/CustomerActivity$13;-><init>(Lapp/hisabat/CustomerActivity;[Landroid/app/Dialog;I)V

    invoke-virtual {v9, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    add-int/lit8 v15, v15, 0x1

    const v9, -0xe0d6cd

    goto :goto_0
.end method

.method public onBackPressed()V
    .locals 1

    invoke-static {p0}, Lapp/hisabat/Sel;->back(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 19

    .line 44
    move-object/from16 v7, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v7}, Lapp/hisabat/Th;->apply(Landroid/app/Activity;)V

    .line 45
    invoke-virtual/range {p0 .. p0}, Lapp/hisabat/CustomerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "id"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, v7, Lapp/hisabat/CustomerActivity;->cid:J

    .line 46
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 50
    const v1, -0xf08992

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 51
    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v7, v10}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v10}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 52
    const-string v1, "\u2192"

    const/high16 v2, 0x41d00000    # 26.0f

    const/4 v12, -0x1

    invoke-static {v7, v1, v2, v12, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 53
    const/16 v13, 0x11

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 54
    const/4 v14, 0x4

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 55
    new-instance v4, Lapp/hisabat/CustomerActivity$1;

    invoke-direct {v4, v7}, Lapp/hisabat/CustomerActivity$1;-><init>(Lapp/hisabat/CustomerActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42400000    # 48.0f

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v15, 0x42200000    # 40.0f

    invoke-static {v7, v15}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 64
    const-string v4, ""

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v7, v4, v6, v12, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v7, Lapp/hisabat/CustomerActivity;->title:Landroid/widget/TextView;

    .line 65
    const/high16 v10, 0x41400000    # 12.0f

    const v11, -0x481b22

    const/4 v6, 0x0

    invoke-static {v7, v4, v10, v11, v6}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v7, Lapp/hisabat/CustomerActivity;->subtitle:Landroid/widget/TextView;

    .line 66
    iget-object v10, v7, Lapp/hisabat/CustomerActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    iget-object v10, v7, Lapp/hisabat/CustomerActivity;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v6, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    const-string v1, "\u22ee"

    invoke-static {v7, v1, v2, v12, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 70
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 71
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 72
    new-instance v2, Lapp/hisabat/CustomerActivity$2;

    invoke-direct {v2, v7}, Lapp/hisabat/CustomerActivity$2;-><init>(Lapp/hisabat/CustomerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v12, v0, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 83
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 84
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v10, v1, v2, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 85
    const/high16 v0, 0x41500000    # 13.0f

    const v3, -0x84786c

    invoke-static {v7, v4, v0, v3, v6}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lapp/hisabat/CustomerActivity;->status:Landroid/widget/TextView;

    .line 86
    const/high16 v0, 0x41f00000    # 30.0f

    const v1, -0xe0d6cd

    invoke-static {v7, v4, v0, v1, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lapp/hisabat/CustomerActivity;->balance:Landroid/widget/TextView;

    .line 87
    iget-object v0, v7, Lapp/hisabat/CustomerActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    iget-object v0, v7, Lapp/hisabat/CustomerActivity;->balance:Landroid/widget/TextView;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    const/16 v16, 0x10

    const/16 v17, 0x8

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/16 v4, 0x10

    const/16 v18, 0xe

    move-object/from16 v2, p0

    move v15, v3

    move v3, v4

    move/from16 v4, v18

    move v11, v5

    move/from16 v5, v16

    move v14, v6

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    const-string v0, "\u0627\u0644\u0645\u0639\u0627\u0645\u0644\u0627\u062a"

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v7, v0, v1, v15, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/16 v5, 0x14

    const/4 v6, 0x4

    const/4 v0, -0x2

    const/4 v1, -0x2

    const/16 v3, 0x14

    const/4 v4, 0x6

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 92
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, v7}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 93
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 94
    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setSelector(I)V

    .line 95
    invoke-virtual {v1, v14}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 96
    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v7, v4}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v14, v3, v5}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 97
    new-instance v2, Lapp/hisabat/CustomerActivity$3;

    invoke-direct {v2, v7}, Lapp/hisabat/CustomerActivity$3;-><init>(Lapp/hisabat/CustomerActivity;)V

    .line 119
    iput-object v2, v7, Lapp/hisabat/CustomerActivity;->adapter:Landroid/widget/BaseAdapter;

    .line 120
    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 121
    new-instance v2, Lapp/hisabat/CustomerActivity$4;

    invoke-direct {v2, v7}, Lapp/hisabat/CustomerActivity$4;-><init>(Lapp/hisabat/CustomerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 127
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0639\u0627\u0645\u0644\u0627\u062a\n\u0627\u0633\u062a\u062e\u062f\u0645 \u0627\u0644\u0632\u0631\u064a\u0646 \u0628\u0627\u0644\u0623\u0633\u0641\u0644"

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {v7, v1, v2, v15, v14}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 129
    iput-object v1, v7, Lapp/hisabat/CustomerActivity;->empty:Landroid/widget/TextView;

    .line 130
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 131
    iget-object v1, v7, Lapp/hisabat/CustomerActivity;->empty:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 132
    iget-object v1, v7, Lapp/hisabat/CustomerActivity;->empty:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v12, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 136
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 137
    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v9, v0, v2, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 138
    const v0, -0x2131d

    const v1, -0x3dbef4

    const-string v2, "\u0623\u0639\u0637\u064a\u062a"

    invoke-static {v7, v2, v0, v1}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v10

    .line 139
    const v0, -0x1c0b18

    const v1, -0xea7fc3

    const-string v2, "\u0623\u062e\u0630\u062a"

    invoke-static {v7, v2, v0, v1}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v11

    .line 140
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v14, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v0, 0x0

    const/4 v1, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    move-object/from16 v2, p0

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 142
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 143
    invoke-virtual {v9, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v0, Lapp/hisabat/CustomerActivity$5;

    invoke-direct {v0, v7}, Lapp/hisabat/CustomerActivity$5;-><init>(Lapp/hisabat/CustomerActivity;)V

    invoke-virtual {v10, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    new-instance v0, Lapp/hisabat/CustomerActivity$6;

    invoke-direct {v0, v7}, Lapp/hisabat/CustomerActivity$6;-><init>(Lapp/hisabat/CustomerActivity;)V

    invoke-virtual {v11, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    invoke-static {v8}, Lapp/hisabat/Ui;->rtl(Landroid/view/View;)V

    .line 158
    invoke-virtual {v7, v8}, Lapp/hisabat/CustomerActivity;->setContentView(Landroid/view/View;)V

    invoke-static {v7}, Lapp/hisabat/Sel;->install(Lapp/hisabat/CustomerActivity;)V

    .line 159
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 193
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 194
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->reload()V

    .line 195
    return-void
.end method

.method reload()V
    .locals 5

    .line 198
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    iget-wide v1, p0, Lapp/hisabat/CustomerActivity;->cid:J

    invoke-virtual {v0, v1, v2}, Lapp/hisabat/Db;->customer(J)Lapp/hisabat/Db$Customer;

    move-result-object v0

    .line 199
    iput-object v0, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    .line 200
    if-nez v0, :cond_0

    .line 201
    invoke-virtual {p0}, Lapp/hisabat/CustomerActivity;->finish()V

    .line 202
    return-void

    .line 204
    :cond_0
    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->title:Landroid/widget/TextView;

    iget-object v0, v0, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v0, p0, Lapp/hisabat/CustomerActivity;->subtitle:Landroid/widget/TextView;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v1, v1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v1, v1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v1, v1, Lapp/hisabat/Db$Customer;->phone:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const-string v1, "\u0628\u062f\u0648\u0646 \u0631\u0642\u0645 \u0647\u0627\u062a\u0641"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v0, p0, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-wide v0, v0, Lapp/hisabat/Db$Customer;->balance:J

    .line 207
    iget-object v2, p0, Lapp/hisabat/CustomerActivity;->balance:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    iget-object v2, p0, Lapp/hisabat/CustomerActivity;->balance:Landroid/widget/TextView;

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-lez v0, :cond_3

    const v1, -0x3dbef4

    goto :goto_2

    :cond_3
    if-gez v0, :cond_4

    const v1, -0xea7fc3

    goto :goto_2

    :cond_4
    const v1, -0xe0d6cd

    :goto_2
    invoke-static {v1}, Lapp/hisabat/Th;->tx(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->status:Landroid/widget/TextView;

    if-lez v0, :cond_5

    const-string v0, "\u0627\u0644\u0639\u0645\u064a\u0644 \u0645\u062f\u064a\u0646 \u0644\u0643 \u0628\u0640"

    goto :goto_3

    :cond_5
    if-gez v0, :cond_6

    const-string v0, "\u0623\u0646\u062a \u0645\u062f\u064a\u0646 \u0644\u0644\u0639\u0645\u064a\u0644 \u0628\u0640"

    goto :goto_3

    :cond_6
    const-string v0, "\u0627\u0644\u062d\u0633\u0627\u0628 \u0645\u0633\u0648\u0651\u0649"

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    invoke-static {p0}, Lapp/hisabat/Db;->get(Landroid/content/Context;)Lapp/hisabat/Db;

    move-result-object v0

    iget-wide v1, p0, Lapp/hisabat/CustomerActivity;->cid:J

    invoke-virtual {v0, v1, v2}, Lapp/hisabat/Db;->txs(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    .line 211
    iget-object v0, p0, Lapp/hisabat/CustomerActivity;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 212
    iget-object v0, p0, Lapp/hisabat/CustomerActivity;->empty:Landroid/widget/TextView;

    iget-object v1, p0, Lapp/hisabat/CustomerActivity;->txs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x0

    goto :goto_4

    :cond_7
    const/16 v1, 0x8

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 213
    return-void
.end method

.method row(Lapp/hisabat/Db$Tx;)Landroid/view/View;
    .locals 17

    .line 216
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget v0, v8, Lapp/hisabat/Db$Tx;->type:I

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ne v0, v10, :cond_0

    move v0, v10

    goto :goto_0

    :cond_0
    move v0, v9

    .line 217
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0x3dbef4

    goto :goto_1

    :cond_1
    const v1, -0xea7fc3

    :goto_1
    move v11, v1

    .line 218
    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 219
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v12, v9, v2, v9, v1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 220
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 221
    const/16 v1, 0x10

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 222
    const/4 v14, -0x1

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v14, v1, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 223
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v1}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v13, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 224
    if-eqz v0, :cond_2

    const-string v3, "\u2191"

    goto :goto_2

    :cond_2
    const-string v3, "\u2193"

    :goto_2
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v7, v3, v4, v11, v10}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 225
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 226
    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 227
    if-eqz v0, :cond_3

    const v5, -0x2131d

    goto :goto_3

    :cond_3
    const v5, -0x1c0b18

    :goto_3
    invoke-static {v5, v4, v7}, Lapp/hisabat/Ui;->box(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 228
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v5}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    iget-wide v3, v8, Lapp/hisabat/Db$Tx;->ts:J

    invoke-static {v3, v4}, Lapp/hisabat/Ui;->dateTime(J)Ljava/lang/String;

    move-result-object v3

    const v4, -0xe0d6cd

    invoke-static {v7, v3, v1, v4, v10}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    iget-object v1, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_4

    :cond_4
    iget-object v0, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    goto :goto_5

    :cond_5
    :goto_4
    if-eqz v0, :cond_6

    const-string v0, "\u0623\u0639\u0637\u064a\u062a"

    goto :goto_5

    :cond_6
    const-string v0, "\u0623\u062e\u0630\u062a"

    :goto_5
    const v6, -0x84786c

    invoke-static {v7, v0, v2, v6, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    const/16 v5, 0x8

    const/16 v16, 0x0

    const/4 v0, 0x0

    const/4 v1, -0x2

    const/16 v3, 0xc

    const/4 v4, 0x0

    move-object/from16 v2, p0

    move v14, v6

    move/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    invoke-virtual {v15}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 235
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 236
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 237
    iget-wide v1, v8, Lapp/hisabat/Db$Tx;->amount:J

    invoke-static {v1, v2}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v7, v1, v2, v11, v10}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 238
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0627\u0644\u0631\u0635\u064a\u062f "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, v8, Lapp/hisabat/Db$Tx;->running:J

    invoke-static {v3, v4}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v7, v2, v3, v14, v9}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 239
    const/4 v3, 0x6

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 240
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 241
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, v2, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    return-object v12
.end method

.method txDialog(Lapp/hisabat/Db$Tx;I)V
    .locals 17

    .line 300
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    if-nez v8, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-wide v0, v8, Lapp/hisabat/Db$Tx;->ts:J

    :goto_0
    iput-wide v0, v7, Lapp/hisabat/CustomerActivity;->pickedTs:J

    .line 301
    const/4 v0, 0x0

    const/4 v1, 0x1

    move/from16 v9, p2

    if-ne v9, v1, :cond_1

    move v10, v1

    goto :goto_1

    :cond_1
    move v10, v0

    .line 302
    :goto_1
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 303
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    if-nez v8, :cond_2

    move-object v4, v3

    goto :goto_2

    :cond_2
    const-string v4, "\u062a\u0639\u062f\u064a\u0644: "

    :goto_2
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v10, :cond_3

    const-string v4, "\u0623\u0639\u0637\u064a\u062a "

    goto :goto_3

    :cond_3
    const-string v4, "\u0623\u062e\u0630\u062a "

    :goto_3
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v7, Lapp/hisabat/CustomerActivity;->cust:Lapp/hisabat/Db$Customer;

    iget-object v4, v4, Lapp/hisabat/Db$Customer;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v13, -0xea7fc3

    if-eqz v10, :cond_4

    const v4, -0x3dbef4

    goto :goto_4

    :cond_4
    move v4, v13

    :goto_4
    const/high16 v5, 0x41980000    # 19.0f

    invoke-static {v7, v2, v5, v4, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    const-string v2, "\u0627\u0644\u0645\u0628\u0644\u063a"

    const/16 v4, 0x2002

    invoke-static {v7, v2, v4}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v14

    .line 306
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 307
    const-string v2, "\u0645\u0644\u0627\u062d\u0638\u0629 (\u0627\u062e\u062a\u064a\u0627\u0631\u064a)"

    invoke-static {v7, v2, v1}, Lapp/hisabat/Ui;->input(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v15

    .line 308
    const/high16 v1, 0x41700000    # 15.0f

    const v2, -0xe0d6cd

    invoke-static {v7, v3, v1, v2, v0}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 309
    const v0, -0x110e0c

    const v1, -0x1b1815

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v1, v2, v7}, Lapp/hisabat/Ui;->stroke(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 310
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v0}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v7, v2}, Lapp/hisabat/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v6, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 311
    if-eqz v8, :cond_5

    .line 312
    new-instance v0, Ljava/text/DecimalFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Ljava/text/DecimalFormatSymbols;

    move-result-object v1

    const-string v2, "0.##"

    invoke-direct {v0, v2, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    iget-wide v1, v8, Lapp/hisabat/Db$Tx;->amount:J

    long-to-double v1, v1

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    div-double/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 313
    iget-object v0, v8, Lapp/hisabat/Db$Tx;->note:Ljava/lang/String;

    invoke-virtual {v15, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 315
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v7, Lapp/hisabat/CustomerActivity;->pickedTs:J

    invoke-static {v1, v2}, Lapp/hisabat/Ui;->date(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    new-instance v0, Lapp/hisabat/CustomerActivity$10;

    invoke-direct {v0, v7, v6}, Lapp/hisabat/CustomerActivity$10;-><init>(Lapp/hisabat/CustomerActivity;Landroid/widget/TextView;)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 322
    const/4 v5, 0x0

    const/16 v16, 0x0

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xe

    move-object/from16 v2, p0

    move-object v12, v6

    move/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    const/4 v6, 0x0

    const/4 v0, -0x1

    const/16 v4, 0xa

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    const/4 v0, -0x1

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    if-eqz v10, :cond_6

    const v12, -0x3dbef4

    goto :goto_5

    :cond_6
    move v12, v13

    :goto_5
    const/4 v0, -0x1

    const-string v1, "\u062d\u0641\u0638"

    invoke-static {v7, v1, v12, v0}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v10

    .line 326
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v3, 0x0

    const/16 v4, 0x10

    move-object/from16 v2, p0

    invoke-static/range {v0 .. v6}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    invoke-static {v7, v11}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v11

    .line 328
    new-instance v12, Lapp/hisabat/CustomerActivity$11;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object v2, v14

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object v5, v15

    move-object v6, v11

    invoke-direct/range {v0 .. v6}, Lapp/hisabat/CustomerActivity$11;-><init>(Lapp/hisabat/CustomerActivity;Landroid/widget/EditText;Lapp/hisabat/Db$Tx;ILandroid/widget/EditText;Landroid/app/Dialog;)V

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 334
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V

    .line 335
    return-void
.end method

.method txOptions(Lapp/hisabat/Db$Tx;)V
    .locals 11

    .line 250
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 251
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 252
    new-instance v2, Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lapp/hisabat/Db$Tx;->amount:J

    invoke-static {v3, v4}, Lapp/hisabat/Ui;->money(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lapp/hisabat/Db$Tx;->type:I

    if-ne v3, v1, :cond_0

    const-string v3, "  (\u0623\u0639\u0637\u064a\u062a)"

    goto :goto_0

    :cond_0
    const-string v3, "  (\u0623\u062e\u0630\u062a)"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41900000    # 18.0f

    const v4, -0xe0d6cd

    invoke-static {p0, v2, v3, v4, v1}, Lapp/hisabat/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    const v1, -0xf08992

    const/4 v2, -0x1

    const-string v3, "\u062a\u0639\u062f\u064a\u0644"

    invoke-static {p0, v3, v1, v2}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v1

    .line 254
    const v2, -0x2131d

    const v3, -0x3dbef4

    const-string v4, "\u062d\u0630\u0641"

    invoke-static {p0, v4, v2, v3}, Lapp/hisabat/Ui;->button(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Button;

    move-result-object v2

    .line 255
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

    .line 256
    const/4 v10, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v7, 0x0

    const/16 v8, 0xa

    move-object v6, p0

    invoke-static/range {v4 .. v10}, Lapp/hisabat/Ui;->lp(IILandroid/content/Context;IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    invoke-static {p0, v0}, Lapp/hisabat/Ui;->dialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    .line 258
    new-instance v3, Lapp/hisabat/CustomerActivity$7;

    invoke-direct {v3, p0, v0, p1}, Lapp/hisabat/CustomerActivity$7;-><init>(Lapp/hisabat/CustomerActivity;Landroid/app/Dialog;Lapp/hisabat/Db$Tx;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    new-instance v1, Lapp/hisabat/CustomerActivity$8;

    invoke-direct {v1, p0, v0, p1}, Lapp/hisabat/CustomerActivity$8;-><init>(Lapp/hisabat/CustomerActivity;Landroid/app/Dialog;Lapp/hisabat/Db$Tx;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 271
    return-void
.end method
