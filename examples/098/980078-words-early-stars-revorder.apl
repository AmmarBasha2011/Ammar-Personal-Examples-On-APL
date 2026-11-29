# مثال 980078 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980078-words-early-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code window"), ["*code*"], "حالة 2")
تأكد_يساوي(ف("fox moon star jumps apple"), ["*apple*", "*jumps*", "*fox*"], "حالة 3")
تأكد_يساوي(ف("banana eye apple dog dog banana"), ["*banana*", "*dog*", "*dog*", "*apple*", "*eye*", "*banana*"], "حالة 4")
تأكد_يساوي(ف("banana planet yellow loop brown market"), ["*brown*", "*loop*", "*banana*"], "حالة 5")
