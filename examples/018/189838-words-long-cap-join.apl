# مثال 189838 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189838-words-long-cap-join.apl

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
    لو طول(w) > 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer dog loop"), "Summer", "حالة 2")
تأكد_يساوي(ف("item planet stone yellow code"), "Planet Yellow", "حالة 3")
تأكد_يساوي(ف("the fox eye lazy over loop code purple"), "Purple", "حالة 4")
تأكد_يساوي(ف("quick kayak stone kayak yellow bridge banana window"), "Yellow Bridge Banana Window", "حالة 5")
