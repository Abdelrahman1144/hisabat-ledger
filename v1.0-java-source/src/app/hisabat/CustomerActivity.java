package app.hisabat;

import android.app.Activity;
import android.app.Dialog;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.*;
import java.util.ArrayList;
import java.util.List;

public class CustomerActivity extends Activity {
    long cid; Db.Customer cust;
    TextView title, balance, status, subtitle;
    List<Db.Tx> txs = new ArrayList<>();
    BaseAdapter adapter; TextView empty;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        cid = getIntent().getLongExtra("id", 0);
        LinearLayout col = new LinearLayout(this); col.setOrientation(LinearLayout.VERTICAL);

        // top bar
        LinearLayout bar = new LinearLayout(this); bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(Ui.TEAL);
        bar.setPadding(Ui.dp(this, 8), Ui.dp(this, 14), Ui.dp(this, 8), Ui.dp(this, 14));
        TextView back = Ui.text(this, "→", 26, Color.WHITE, true);
        back.setGravity(Gravity.CENTER); back.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
        back.setOnClickListener(v -> finish());
        bar.addView(back, new LinearLayout.LayoutParams(Ui.dp(this, 48), Ui.dp(this, 40)));
        LinearLayout tt = new LinearLayout(this); tt.setOrientation(LinearLayout.VERTICAL);
        title = Ui.text(this, "", 20, Color.WHITE, true);
        subtitle = Ui.text(this, "", 12, 0xFFB7E4DE, false);
        tt.addView(title); tt.addView(subtitle);
        bar.addView(tt, new LinearLayout.LayoutParams(0, -2, 1));
        TextView more = Ui.text(this, "⋮", 26, Color.WHITE, true);
        more.setGravity(Gravity.CENTER); more.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
        more.setOnClickListener(v -> menu());
        bar.addView(more, new LinearLayout.LayoutParams(Ui.dp(this, 48), Ui.dp(this, 40)));
        col.addView(bar, new LinearLayout.LayoutParams(-1, -2));

        // balance card
        LinearLayout card = new LinearLayout(this); card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(Ui.box(Color.WHITE, 18, this)); card.setElevation(Ui.dp(this, 2));
        card.setPadding(Ui.dp(this, 20), Ui.dp(this, 16), Ui.dp(this, 20), Ui.dp(this, 16));
        status = Ui.text(this, "", 13, Ui.MUTED, false);
        balance = Ui.text(this, "", 30, Ui.INK, true);
        card.addView(status); card.addView(balance);
        col.addView(card, Ui.lp(-1, -2, this, 16, 14, 16, 8));

        TextView hd = Ui.text(this, "المعاملات", 14, Ui.MUTED, true);
        col.addView(hd, Ui.lp(-2, -2, this, 20, 6, 20, 4));

        FrameLayout mid = new FrameLayout(this);
        ListView list = new ListView(this); list.setDivider(null); list.setSelector(android.R.color.transparent);
        list.setClipToPadding(false); list.setPadding(Ui.dp(this, 16), 0, Ui.dp(this, 16), Ui.dp(this, 8));
        adapter = new BaseAdapter() {
            public int getCount() { return txs.size(); }
            public Object getItem(int i) { return txs.get(i); }
            public long getItemId(int i) { return txs.get(i).id; }
            public View getView(int i, View v, ViewGroup p) { return row(txs.get(i)); }
        };
        list.setAdapter(adapter);
        list.setOnItemClickListener((p, v, i, id) -> txOptions(txs.get(i)));
        mid.addView(list, new FrameLayout.LayoutParams(-1, -1));
        empty = Ui.text(this, "لا توجد معاملات\nاستخدم الزرين بالأسفل", 15, Ui.MUTED, false);
        empty.setGravity(Gravity.CENTER); empty.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
        mid.addView(empty, new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER));
        col.addView(mid, new LinearLayout.LayoutParams(-1, 0, 1));

        // bottom buttons
        LinearLayout bottom = new LinearLayout(this);
        bottom.setBackgroundColor(Color.WHITE); bottom.setElevation(Ui.dp(this, 8));
        bottom.setPadding(Ui.dp(this, 16), Ui.dp(this, 10), Ui.dp(this, 16), Ui.dp(this, 10));
        Button gave = Ui.button(this, "أعطيت", Ui.REDBG, Ui.RED), took = Ui.button(this, "أخذت", Ui.GREENBG, Ui.GREEN);
        bottom.addView(gave, new LinearLayout.LayoutParams(0, -2, 1));
        LinearLayout.LayoutParams tp = Ui.lp(0, -2, this, 10, 0, 0, 0); tp.weight = 1;
        bottom.addView(took, tp);
        gave.setOnClickListener(v -> txDialog(null, Db.GAVE));
        took.setOnClickListener(v -> txDialog(null, Db.TOOK));
        col.addView(bottom, new LinearLayout.LayoutParams(-1, -2));

        Ui.rtl(col);
        setContentView(col);
    }

    @Override protected void onResume() { super.onResume(); reload(); }

    void reload() {
        cust = Db.get(this).customer(cid);
        if (cust == null) { finish(); return; }
        title.setText(cust.name);
        subtitle.setText(cust.phone == null || cust.phone.isEmpty() ? "بدون رقم هاتف" : cust.phone);
        long bl = cust.balance;
        balance.setText(Ui.money(bl));
        balance.setTextColor(bl > 0 ? Ui.RED : bl < 0 ? Ui.GREEN : Ui.INK);
        status.setText(bl > 0 ? "العميل مدين لك بـ" : bl < 0 ? "أنت مدين للعميل بـ" : "الحساب مسوّى");
        txs = Db.get(this).txs(cid);
        adapter.notifyDataSetChanged();
        empty.setVisibility(txs.isEmpty() ? View.VISIBLE : View.GONE);
    }

    View row(Db.Tx t) {
        boolean gave = t.type == Db.GAVE;
        int col = gave ? Ui.RED : Ui.GREEN;
        FrameLayout holder = new FrameLayout(this);
        holder.setPadding(0, Ui.dp(this, 4), 0, Ui.dp(this, 4));
        LinearLayout card = new LinearLayout(this); card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(Ui.box(Color.WHITE, 14, this));
        card.setPadding(Ui.dp(this, 12), Ui.dp(this, 12), Ui.dp(this, 14), Ui.dp(this, 12));
        TextView ic = Ui.text(this, gave ? "↑" : "↓", 20, col, true);
        ic.setGravity(Gravity.CENTER); ic.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
        ic.setBackground(Ui.box(gave ? Ui.REDBG : Ui.GREENBG, 20, this));
        card.addView(ic, new LinearLayout.LayoutParams(Ui.dp(this, 40), Ui.dp(this, 40)));
        LinearLayout mid = new LinearLayout(this); mid.setOrientation(LinearLayout.VERTICAL);
        mid.addView(Ui.text(this, Ui.dateTime(t.ts), 14, Ui.INK, true));
        String n = t.note == null || t.note.isEmpty() ? (gave ? "أعطيت" : "أخذت") : t.note;
        mid.addView(Ui.text(this, n, 12, Ui.MUTED, false));
        card.addView(mid, Ui.lp(0, -2, this, 12, 0, 8, 0));
        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
        LinearLayout end = new LinearLayout(this); end.setOrientation(LinearLayout.VERTICAL);
        TextView a = Ui.text(this, Ui.money(t.amount), 16, col, true);
        TextView r = Ui.text(this, "الرصيد " + Ui.money(t.running), 11, Ui.MUTED, false);
        a.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_END); r.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_END);
        end.addView(a); end.addView(r);
        card.addView(end);
        holder.addView(card, new FrameLayout.LayoutParams(-1, -2));
        holder.setLayoutParams(new AbsListView.LayoutParams(-1, -2));
        return holder;
    }

    void txOptions(Db.Tx t) {
        LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL);
        l.addView(Ui.text(this, Ui.money(t.amount) + (t.type == Db.GAVE ? "  (أعطيت)" : "  (أخذت)"), 18, Ui.INK, true));
        Button ed = Ui.button(this, "تعديل", Ui.TEAL, Color.WHITE), del = Ui.button(this, "حذف", Ui.REDBG, Ui.RED);
        l.addView(ed, Ui.lp(-1, -2, this, 0, 16, 0, 0));
        l.addView(del, Ui.lp(-1, -2, this, 0, 10, 0, 0));
        Dialog d = Ui.dialog(this, l);
        ed.setOnClickListener(v -> { d.dismiss(); txDialog(t, t.type); });
        del.setOnClickListener(v -> { d.dismiss();
            Ui.confirm(this, "حذف المعاملة", "هل تريد حذف هذه المعاملة؟", "حذف", () -> { Db.get(this).deleteTx(t.id); reload(); }); });
        d.show();
    }

    long pickedTs;
    void txDialog(Db.Tx edit, int type) {
        pickedTs = edit == null ? System.currentTimeMillis() : edit.ts;
        boolean gave = type == Db.GAVE;
        LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL);
        String head = (edit == null ? "" : "تعديل: ") + (gave ? "أعطيت " : "أخذت ") + cust.name;
        l.addView(Ui.text(this, head, 19, gave ? Ui.RED : Ui.GREEN, true));
        EditText amt = Ui.input(this, "المبلغ", InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        amt.setTextSize(22);
        EditText note = Ui.input(this, "ملاحظة (اختياري)", InputType.TYPE_CLASS_TEXT);
        TextView dt = Ui.text(this, "", 15, Ui.INK, false);
        dt.setBackground(Ui.stroke(0xFFF8FAFB, Ui.LINE, 12, this));
        dt.setPadding(Ui.dp(this, 14), Ui.dp(this, 12), Ui.dp(this, 14), Ui.dp(this, 12));
        if (edit != null) {
            amt.setText(new java.text.DecimalFormat("0.##", java.text.DecimalFormatSymbols.getInstance(java.util.Locale.US)).format(edit.amount / 100.0));
            note.setText(edit.note);
        }
        dt.setText("التاريخ: " + Ui.date(pickedTs));
        dt.setOnClickListener(v -> Ui.pickDate(this, pickedTs, ts -> { pickedTs = ts; dt.setText("التاريخ: " + Ui.date(ts)); }));
        l.addView(amt, Ui.lp(-1, -2, this, 0, 14, 0, 0));
        l.addView(note, Ui.lp(-1, -2, this, 0, 10, 0, 0));
        l.addView(dt, Ui.lp(-1, -2, this, 0, 10, 0, 0));
        Button save = Ui.button(this, "حفظ", gave ? Ui.RED : Ui.GREEN, Color.WHITE);
        l.addView(save, Ui.lp(-1, -2, this, 0, 16, 0, 0));
        Dialog d = Ui.dialog(this, l);
        save.setOnClickListener(v -> {
            long a = Ui.parseAmount(amt.getText().toString());
            if (a < 0) { amt.setError("اكتب مبلغاً صحيحاً"); return; }
            Db.get(this).saveTx(edit == null ? 0 : edit.id, cid, type, a, note.getText().toString().trim(), pickedTs);
            d.dismiss(); reload();
        });
        d.show();
    }

    void menu() {
        LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL);
        l.addView(Ui.text(this, cust.name, 19, Ui.INK, true));
        String[] names = {"اتصال", "مشاركة كشف الحساب", "تعديل بيانات العميل", "حذف العميل"};
        Dialog[] dd = new Dialog[1];
        for (int i = 0; i < names.length; i++) {
            final int k = i;
            Button b = Ui.button(this, names[i], i == 3 ? Ui.REDBG : 0xFFEEF1F4, i == 3 ? Ui.RED : Ui.INK);
            l.addView(b, Ui.lp(-1, -2, this, 0, i == 0 ? 14 : 8, 0, 0));
            b.setOnClickListener(v -> { dd[0].dismiss(); act(k); });
        }
        dd[0] = Ui.dialog(this, l); dd[0].show();
    }

    void act(int k) {
        if (k == 0) {
            if (cust.phone == null || cust.phone.isEmpty()) { Toast.makeText(this, "لا يوجد رقم هاتف", Toast.LENGTH_SHORT).show(); return; }
            startActivity(new Intent(Intent.ACTION_DIAL, Uri.parse("tel:" + Uri.encode(cust.phone))));
        } else if (k == 1) {
            StringBuilder s = new StringBuilder("كشف حساب: " + cust.name + "\n");
            for (int i = txs.size() - 1; i >= 0; i--) {
                Db.Tx t = txs.get(i);
                s.append(Ui.date(t.ts)).append(" | ").append(t.type == Db.GAVE ? "أعطيت " : "أخذت ").append(Ui.money(t.amount));
                if (t.note != null && !t.note.isEmpty()) s.append(" (").append(t.note).append(")");
                s.append("\n");
            }
            long bl = cust.balance;
            s.append("الرصيد: ").append(Ui.money(bl)).append(bl > 0 ? " (عليه)" : bl < 0 ? " (له)" : "");
            Intent it = new Intent(Intent.ACTION_SEND); it.setType("text/plain"); it.putExtra(Intent.EXTRA_TEXT, s.toString());
            startActivity(Intent.createChooser(it, "مشاركة"));
        } else if (k == 2) {
            LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL);
            l.addView(Ui.text(this, "تعديل العميل", 20, Ui.INK, true));
            EditText name = Ui.input(this, "اسم العميل", InputType.TYPE_CLASS_TEXT);
            EditText phone = Ui.input(this, "رقم الهاتف", InputType.TYPE_CLASS_PHONE);
            name.setText(cust.name); phone.setText(cust.phone);
            l.addView(name, Ui.lp(-1, -2, this, 0, 14, 0, 0));
            l.addView(phone, Ui.lp(-1, -2, this, 0, 10, 0, 0));
            Button save = Ui.button(this, "حفظ", Ui.TEAL, Color.WHITE);
            l.addView(save, Ui.lp(-1, -2, this, 0, 16, 0, 0));
            Dialog d = Ui.dialog(this, l);
            save.setOnClickListener(v -> {
                String n = name.getText().toString().trim();
                if (n.isEmpty()) { name.setError("اكتب الاسم"); return; }
                Db.get(this).updateCustomer(cid, n, phone.getText().toString().trim());
                d.dismiss(); reload();
            });
            d.show();
        } else {
            Ui.confirm(this, "حذف العميل", "سيتم حذف العميل وكل معاملاته نهائياً.", "حذف", () -> { Db.get(this).deleteCustomer(cid); finish(); });
        }
    }
}
