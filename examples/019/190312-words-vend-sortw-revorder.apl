# مثال 190312 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190312-words-vend-sortw-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone pencil"), ["enost"], "حالة 2")
تأكد_يساوي(ف("quick summer cloud radar over"), [], "حالة 3")
تأكد_يساوي(ف("code bridge yellow winter cloud"), ["bdegir", "cdeo"], "حالة 4")
تأكد_يساوي(ف("light bridge window star level night"), ["bdegir"], "حالة 5")
