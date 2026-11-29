# مثال 716213 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716213-words-vend-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple forest"), ["APPLE"], "حالة 2")
تأكد_يساوي(ف("banana planet forest yellow"), ["BANANA"], "حالة 3")
تأكد_يساوي(ف("fox light market silver pencil"), [], "حالة 4")
تأكد_يساوي(ف("quick window stone banana stone jumps stone"), ["BANANA", "STONE", "STONE", "STONE"], "حالة 5")
