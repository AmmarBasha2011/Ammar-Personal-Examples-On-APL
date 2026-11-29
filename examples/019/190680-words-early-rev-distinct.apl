# مثال 190680 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190680-words-early-rev-distinct.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("kayak market pencil"), 1, "حالة 2")
تأكد_يساوي(ف("dog light ocean lazy night"), 3, "حالة 3")
تأكد_يساوي(ف("code light garden pencil fox"), 4, "حالة 4")
تأكد_يساوي(ف("data tent yellow river night winter orange pencil"), 1, "حالة 5")
