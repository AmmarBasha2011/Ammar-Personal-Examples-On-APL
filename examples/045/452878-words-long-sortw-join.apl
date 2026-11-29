# مثال 452878 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452878-words-long-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data"), "", "حالة 2")
تأكد_يساوي(ف("ocean kayak star quick item level"), "", "حالة 3")
تأكد_يساوي(ف("code river planet code list over"), "aelnpt", "حالة 4")
تأكد_يساوي(ف("orange dog lazy loop fox summer noon kayak yellow"), "aegnor emmrsu ellowy", "حالة 5")
