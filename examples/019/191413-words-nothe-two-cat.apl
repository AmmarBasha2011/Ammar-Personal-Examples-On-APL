# مثال 191413 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191413-words-nothe-two-cat.apl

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
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "qu", "حالة 2")
تأكد_يساوي(ف("banana dog loop item"), "badoloit", "حالة 3")
تأكد_يساوي(ف("over radar data item cloud bridge"), "ovradaitclbr", "حالة 4")
تأكد_يساوي(ف("forest yellow fox yellow jumps cloud level river noon"), "foyefoyejucllerino", "حالة 5")
