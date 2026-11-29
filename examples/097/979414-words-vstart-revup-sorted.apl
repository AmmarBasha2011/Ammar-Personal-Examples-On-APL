# مثال 979414 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979414-words-vstart-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), [], "حالة 2")
تأكد_يساوي(ف("pencil winter loop over"), ["REVO"], "حالة 3")
تأكد_يساوي(ف("banana ocean level moon garden winter"), ["NAECO"], "حالة 4")
تأكد_يساوي(ف("data noon lazy summer eye river eye noon item"), ["EYE", "EYE", "METI"], "حالة 5")
