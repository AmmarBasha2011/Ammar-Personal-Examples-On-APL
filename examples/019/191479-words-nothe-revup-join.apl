# مثال 191479 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191479-words-nothe-revup-join.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden market jumps"), "NEDRAG TEKRAM SPMUJ", "حالة 2")
تأكد_يساوي(ف("planet star light level yellow"), "TENALP RATS THGIL LEVEL WOLLEY", "حالة 3")
تأكد_يساوي(ف("lazy moon tree forest tree radar moon summer"), "YZAL NOOM EERT TSEROF EERT RADAR NOOM REMMUS", "حالة 4")
تأكد_يساوي(ف("lazy over forest silver code data the"), "YZAL REVO TSEROF REVLIS EDOC ATAD", "حالة 5")
