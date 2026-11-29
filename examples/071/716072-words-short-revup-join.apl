# مثال 716072 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716072-words-short-revup-join.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the tree"), "EHT EERT", "حالة 2")
تأكد_يساوي(ف("market summer brown tent"), "TNET", "حالة 3")
تأكد_يساوي(ف("noon eye night eye silver loop market item"), "NOON EYE EYE POOL METI", "حالة 4")
تأكد_يساوي(ف("river brown bridge forest quick summer dog over"), "GOD REVO", "حالة 5")
