# مثال 190163 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190163-words-vstart-tag-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star tent item"), ["i4"], "حالة 2")
تأكد_يساوي(ف("radar data kayak radar the light"), [], "حالة 3")
تأكد_يساوي(ف("level loop level tent lazy list star"), [], "حالة 4")
تأكد_يساوي(ف("light bridge forest river jumps stone orange code banana"), ["o6"], "حالة 5")
