# مثال 717712 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717712-words-late-rev-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), ["rats"], "حالة 2")
تأكد_يساوي(ف("kayak banana lazy brown"), [], "حالة 3")
تأكد_يساوي(ف("kayak the orange orange noon garden noon fox"), ["egnaro", "egnaro", "eht", "noon", "noon"], "حالة 4")
تأكد_يساوي(ف("noon over pencil banana quick radar forest"), ["kciuq", "licnep", "noon", "radar", "revo"], "حالة 5")
