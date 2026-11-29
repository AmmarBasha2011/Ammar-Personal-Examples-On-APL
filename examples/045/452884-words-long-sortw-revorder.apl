# مثال 452884 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452884-words-long-sortw-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star jumps planet"), ["aelnpt"], "حالة 2")
تأكد_يساوي(ف("river stone garden radar apple"), ["adegnr"], "حالة 3")
تأكد_يساوي(ف("dog orange the jumps jumps"), ["aegnor"], "حالة 4")
تأكد_يساوي(ف("night winter over loop stone star stone"), ["einrtw"], "حالة 5")
