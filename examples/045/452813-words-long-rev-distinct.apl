# مثال 452813 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق عكس الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452813-words-long-rev-distinct.apl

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
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown quick window"), 1, "حالة 2")
تأكد_يساوي(ف("item eye banana rocket tree noon"), 2, "حالة 3")
تأكد_يساوي(ف("code market silver yellow brown market"), 3, "حالة 4")
تأكد_يساوي(ف("forest ocean light the data quick summer jumps stone"), 2, "حالة 5")
