package app.hisabat;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.*;
import java.util.ArrayList;
import java.util.List;

public class MainActivity extends Activity {
    ListView list; TextView empty, sumOwed, sumOwe; EditText search;
    List<Db.Customer> data = new ArrayList<>();
    BaseAdapter adapter;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        FrameLayout root = new FrameLayout(this);
        LinearLayout col = new LinearLayout(this); col.setOrientation(LinearLayout.VERTICAL);

        // header
        LinearLayout head = new LinearLayout(this); head.setOrientation(LinearLayout.VERTICAL);
        head.setBackgroundColor(Ui.TEAL);
        head.setPadding(Ui.dp(this, 20), Ui.dp(this, 22), Ui.dp(this, 20), Ui.dp(this, 20));
        head.addView(Ui.text(this, "حسابات", 26, Color.WHITE, true));
        TextView sub = Ui.text(this, "دفتر ديون العملاء", 13, 0xFFB7E4DE, false);
        head.addView(sub);
        LinearLayout sums = new LinearLayout(this);
        LinearLayout c1 = sumCard("لك عند الناس"); sumOwed = (TextView) c1.getChildAt(1);
        LinearLayout c2 = sumCard("عليك للناس"); sumOwe = (TextView) c2.getChildAt(1);
        sums.addView(c1, new LinearLayout.LayoutParams(0, -2, 1));
        LinearLayout.LayoutParams p2 = Ui.lp(0, -2, this, 10, 0, 0, 0); p2.weight = 1;
        sums.addView(c2, p2);
        head.addView(sums, Ui.lp(-1, -2, this, 0, 16, 0, 0));
        col.addView(head, new LinearLayout.LayoutParams(-1, -2));

        // search
        search = Ui.input(this, "ابحث عن عميل", InputType.TYPE_CLASS_TEXT);
        search.setBackground(Ui.stroke(Color.WHITE, Ui.LINE, 14, this));
        col.addView(search, Ui.lp(-1, -2, this, 16, 14, 16, 6));
        search.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            public void onTextChanged(CharSequence s, int a, int b, int c) { reload(); }
            public void afterTextChanged(Editable s) {}
        });

        list = new ListView(this);
        list.setDivider(null); list.setSelector(android.R.color.transparent);
        list.setClipToPadding(false); list.setPadding(Ui.dp(this, 16), Ui.dp(this, 4), Ui.dp(this, 16), Ui.dp(this, 96));
        adapter = new BaseAdapter() {
            public int getCount() { return data.size(); }
            public Object getItem(int i) { return data.get(i); }
            public long getItemId(int i) { return data.get(i).id; }
            public View getView(int i, View v, ViewGroup p) { return row(data.get(i)); }
        };
        list.setAdapter(adapter);
        list.setOnItemClickListener((p, v, i, id) -> {
            android.content.Intent it = new android.content.Intent(this, CustomerActivity.class);
            it.putExtra("id", data.get(i).id); startActivity(it);
        });
        col.addView(list, new LinearLayout.LayoutParams(-1, 0, 1));
        root.addView(col, new FrameLayout.LayoutParams(-1, -1));

        empty = Ui.text(this, "لا يوجد عملاء بعد\nاضغط «عميل جديد» للبدء", 16, Ui.MUTED, false);
        empty.setGravity(Gravity.CENTER); empty.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
        FrameLayout.LayoutParams ep = new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER); ep.topMargin = Ui.dp(this, 60);
        root.addView(empty, ep);

        Button fab = Ui.button(this, "+  عميل جديد", Ui.TEAL, Color.WHITE);
        fab.setBackground(Ui.box(Ui.TEAL, 28, this));
        fab.setElevation(Ui.dp(this, 6));
        fab.setPadding(Ui.dp(this, 26), Ui.dp(this, 14), Ui.dp(this, 26), Ui.dp(this, 14));
        FrameLayout.LayoutParams fp = new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        fp.bottomMargin = Ui.dp(this, 22);
        root.addView(fab, fp);
        fab.setOnClickListener(v -> customerDialog(null));

        Ui.rtl(root);
        setContentView(root);
    }

    LinearLayout sumCard(String label) {
        LinearLayout c = new LinearLayout(this); c.setOrientation(LinearLayout.VERTICAL);
        c.setBackground(Ui.box(0x26FFFFFF, 14, this));
        c.setPadding(Ui.dp(this, 14), Ui.dp(this, 10), Ui.dp(this, 14), Ui.dp(this, 10));
        c.addView(Ui.text(this, label, 12, 0xFFD3EFEA, false));
        c.addView(Ui.text(this, "0", 18, Color.WHITE, true));
        return c;
    }

    @Override protected void onResume() { super.onResume(); reload(); }

    void reload() {
        List<Db.Customer> all = Db.get(this).customers(null);
        long owed = 0, owe = 0;
        for (Db.Customer c : all) { if (c.balance > 0) owed += c.balance; else owe -= c.balance; }
        sumOwed.setText(Ui.money(owed)); sumOwe.setText(Ui.money(owe));
        data = Db.get(this).customers(search.getText().toString().trim());
        adapter.notifyDataSetChanged();
        empty.setVisibility(data.isEmpty() ? View.VISIBLE : View.GONE);
        empty.setText(all.isEmpty() ? "لا يوجد عملاء بعد\nاضغط «عميل جديد» للبدء" : "لا نتائج");
    }

    View row(Db.Customer c) {
        LinearLayout card = new LinearLayout(this);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(Ui.box(Color.WHITE, 16, this));
        card.setElevation(Ui.dp(this, 1));
        card.setPadding(Ui.dp(this, 14), Ui.dp(this, 14), Ui.dp(this, 14), Ui.dp(this, 14));
        AbsListView.LayoutParams ap = new AbsListView.LayoutParams(-1, -2);
        FrameLayout holder = new FrameLayout(this);
        holder.setPadding(0, Ui.dp(this, 5), 0, Ui.dp(this, 5));
        holder.addView(card, new FrameLayout.LayoutParams(-1, -2));

        int color = c.balance > 0 ? Ui.RED : c.balance < 0 ? Ui.GREEN : Ui.MUTED;
        TextView av = Ui.text(this, c.name.isEmpty() ? "؟" : c.name.substring(0, 1), 20, color, true);
        av.setGravity(Gravity.CENTER); av.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
        av.setBackground(Ui.box(c.balance > 0 ? Ui.REDBG : c.balance < 0 ? Ui.GREENBG : 0xFFEEF1F4, 24, this));
        card.addView(av, new LinearLayout.LayoutParams(Ui.dp(this, 48), Ui.dp(this, 48)));

        LinearLayout mid = new LinearLayout(this); mid.setOrientation(LinearLayout.VERTICAL);
        mid.addView(Ui.text(this, c.name, 17, Ui.INK, true));
        String subt = c.count == 0 ? "بدون معاملات" : "آخر حركة " + Ui.date(c.lastTs);
        mid.addView(Ui.text(this, subt, 12, Ui.MUTED, false));
        card.addView(mid, Ui.lp(0, -2, this, 12, 0, 12, 0));
        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;

        LinearLayout end = new LinearLayout(this); end.setOrientation(LinearLayout.VERTICAL);
        TextView amt = Ui.text(this, Ui.money(c.balance), 17, color, true);
        TextView lbl = Ui.text(this, c.balance > 0 ? "عليه" : c.balance < 0 ? "له" : "مسوّى", 12, Ui.MUTED, false);
        amt.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_END); lbl.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_END);
        end.addView(amt); end.addView(lbl);
        card.addView(end);
        holder.setLayoutParams(ap);
        return holder;
    }

    void customerDialog(Db.Customer edit) {
        LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL);
        l.addView(Ui.text(this, "عميل جديد", 20, Ui.INK, true));
        EditText name = Ui.input(this, "اسم العميل", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        EditText phone = Ui.input(this, "رقم الهاتف (اختياري)", InputType.TYPE_CLASS_PHONE);
        l.addView(name, Ui.lp(-1, -2, this, 0, 14, 0, 0));
        l.addView(phone, Ui.lp(-1, -2, this, 0, 10, 0, 0));
        Button save = Ui.button(this, "حفظ", Ui.TEAL, Color.WHITE);
        l.addView(save, Ui.lp(-1, -2, this, 0, 16, 0, 0));
        Dialog d = Ui.dialog(this, l);
        save.setOnClickListener(v -> {
            String n = name.getText().toString().trim();
            if (n.isEmpty()) { name.setError("اكتب الاسم"); return; }
            long id = Db.get(this).addCustomer(n, phone.getText().toString().trim());
            d.dismiss(); reload();
            android.content.Intent it = new android.content.Intent(this, CustomerActivity.class);
            it.putExtra("id", id); startActivity(it);
        });
        d.show();
    }
}
