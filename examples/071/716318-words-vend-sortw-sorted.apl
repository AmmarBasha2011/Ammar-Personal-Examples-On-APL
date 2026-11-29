# مثال 716318 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716318-words-vend-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana forest pencil"), ["aaabnn"], "حالة 2")
تأكد_يساوي(ف("kayak pencil summer quick the list"), ["eht"], "حالة 3")
تأكد_يساوي(ف("kayak bridge forest yellow orange banana winter stone"), ["aaabnn", "aegnor", "bdegir", "enost"], "حالة 4")
تأكد_يساوي(ف("loop quick kayak noon planet item garden lazy"), [], "حالة 5")
