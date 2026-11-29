# مثال 979437 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vstart, map stars, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979437-words-vstart-stars-initials.apl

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
      r.أضف("*" + w + "*")
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent fox pencil"), "", "حالة 2")
تأكد_يساوي(ف("data level river apple night eye"), "**", "حالة 3")
تأكد_يساوي(ف("code summer silver moon moon winter purple pencil"), "", "حالة 4")
تأكد_يساوي(ف("kayak night tree level lazy noon forest stone eye"), "*", "حالة 5")
