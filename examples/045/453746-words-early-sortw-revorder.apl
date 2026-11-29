# مثال 453746 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453746-words-early-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak banana radar"), ["aaabnn", "aakky"], "حالة 2")
تأكد_يساوي(ف("loop market kayak cloud noon"), ["cdlou", "aakky", "loop"], "حالة 3")
تأكد_يساوي(ف("loop list lazy list tent bridge"), ["bdegir", "ilst", "alyz", "ilst", "loop"], "حالة 4")
تأكد_يساوي(ف("bridge code radar quick market dog code cloud"), ["cdlou", "cdeo", "dgo", "cdeo", "bdegir"], "حالة 5")
