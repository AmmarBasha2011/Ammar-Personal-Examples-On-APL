# مثال 979301 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979301-words-short-revup-join.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow planet"), "", "حالة 2")
تأكد_يساوي(ف("list forest moon tree item jumps"), "TSIL NOOM EERT METI SPMUJ", "حالة 3")
تأكد_يساوي(ف("planet the stone moon pencil jumps kayak apple"), "EHT ENOTS NOOM SPMUJ KAYAK ELPPA", "حالة 4")
تأكد_يساوي(ف("moon level list garden night brown summer loop code"), "NOOM LEVEL TSIL THGIN NWORB POOL EDOC", "حالة 5")
