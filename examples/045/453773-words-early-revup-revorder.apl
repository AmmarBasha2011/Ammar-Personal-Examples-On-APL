# مثال 453773 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453773-words-early-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple data brown"), ["NWORB", "ATAD", "ELPPA"], "حالة 2")
تأكد_يساوي(ف("night over ocean item"), ["METI"], "حالة 3")
تأكد_يساوي(ف("tent banana banana jumps level purple yellow lazy"), ["YZAL", "LEVEL", "SPMUJ", "ANANAB", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("lazy brown purple tree tree apple cloud market brown"), ["NWORB", "DUOLC", "ELPPA", "NWORB", "YZAL"], "حالة 5")
