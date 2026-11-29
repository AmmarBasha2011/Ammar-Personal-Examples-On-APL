# مثال 979342 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979342-words-vstart-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar loop"), [], "حالة 2")
تأكد_يساوي(ف("kayak tree apple jumps ocean"), ["elppa", "naeco"], "حالة 3")
تأكد_يساوي(ف("jumps eye apple level orange fox lazy item"), ["egnaro", "elppa", "eye", "meti"], "حالة 4")
تأكد_يساوي(ف("planet dog orange brown rocket yellow yellow"), ["egnaro"], "حالة 5")
