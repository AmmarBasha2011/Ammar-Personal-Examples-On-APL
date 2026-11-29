# مثال 190227 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190227-words-vend-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter"), [], "حالة 2")
تأكد_يساوي(ف("bridge list orange loop data garden"), ["atad", "egdirb", "egnaro"], "حالة 3")
تأكد_يساوي(ف("jumps data pencil star item"), ["atad"], "حالة 4")
تأكد_يساوي(ف("banana star ocean banana over pencil"), ["ananab", "ananab"], "حالة 5")
