# مثال 980590 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980590-words-nothe-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple silver"), ["PURPLE", "SILVER"], "حالة 2")
تأكد_يساوي(ف("banana stone star window bridge"), ["BANANA", "BRIDGE", "STAR", "STONE", "WINDOW"], "حالة 3")
تأكد_يساوي(ف("purple lazy quick tree data noon code"), ["CODE", "DATA", "LAZY", "NOON", "PURPLE", "QUICK", "TREE"], "حالة 4")
تأكد_يساوي(ف("market market light window jumps light"), ["JUMPS", "LIGHT", "LIGHT", "MARKET", "MARKET", "WINDOW"], "حالة 5")
