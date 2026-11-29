# مثال 452892 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452892-words-long-revup-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star over moon"), "RATS REVO NOOM", "حالة 2")
تأكد_يساوي(ف("item stone item lazy pencil"), "METI ENOTS METI YZAL LICNEP", "حالة 3")
تأكد_يساوي(ف("banana fox apple tree item"), "ANANAB ELPPA EERT METI", "حالة 4")
تأكد_يساوي(ف("star pencil quick yellow data river stone"), "RATS LICNEP KCIUQ WOLLEY ATAD REVIR ENOTS", "حالة 5")
