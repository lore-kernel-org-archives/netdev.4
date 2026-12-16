Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459223;
	b=GcJ7NLuUwbt8EvZTIy82g9k5xGUs0d7zTwvLLrvKU+GECZ4QqyC4I+b9RfvRFz7OzfbU
	 FIT4iOIV8BIPDU805p5dwMC3NqQyvUDQP3E7wDb8DRDXzBwdNrYG4WXXBYcBE5bw9wvw/
	 PBY/51CIaqG48RXFCIgnySPERcvYbv5dSzYNXGp+OTW6Gq68qT8J7WhwvOKeQtQ73SpBN
	 JvVz+jovl0uUBhVkr3NXkzZo1ny6/3dB2qJ+kNtDQy+I/HLhRtG6c0kNdbTKniWyCwCLM
	 p1nkVpnfJFn990xRQt0bS+/JIiKKpR3/nTvIbz6LzVlfOz4SLu4Qpi+Z18TwjuIrqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lq0OCurRqGZW3JIGUZOhldcM1i1WjBmTxJOwFI9SpKA=;
	b=wLp7e6etodTkMxwDGN7jOq51JyKIvBueuN+bQNVtTyfukxgt3EnkSA1SK3YBMuxrjeHJ
	 Yi5QathG0eb4zTLy5XfiEvbLgk67W4HLBNJQl5AyJM/mxu8SqwH74gFkyOU+HuGMv/d4O
	 ARizrGBsOSjOHE8/vdslM4pSbVQpS72r47j4rZ/BugY5D1Hb1DYZF3f2F/TgEM7gXzmw0
	 z8yTr3d5WlpYB411DltPQwlQHass2LfBv8P5S8u5aIlMIGmaKBINaCNuKJ7jn5Aijbv7U
	 IdRw3TbfCv9c9mBR5ORIe8GCRqeRFYtRzt3GDUP1cXS9tw4CGApXszWEUutuiNu4ldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KXmsy8CV;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83020606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KXmsy8CV
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so51018b3a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797459223; x=1798064023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lq0OCurRqGZW3JIGUZOhldcM1i1WjBmTxJOwFI9SpKA=;
        b=KXmsy8CVS3GyTQAaZ2rkS4fRq4o+//tT1Uvyw/Xgt4X/FQWwS+4WHOkuyzYr+s2tvT
         8dm2KqQVT7yxXDRX3hc8BgeoL2JMkTJvYmyVqGzF0Qn6xzMmKfJhsRC20L5c12CWdBLd
         CJ0RvYEKal7sr5RMfWz+iXHNFZsXEDLHqyWRKHZw/nzjHBztNAqSVhyL65TalXpprul9
         yJWi/B3EAVRmw+PQUB0E4EmWJCEQury4MGpKbd+ZMOtSKPxfE76MaBSjo47bq6/Fd1up
         ZKwe9Gaw66UEGTiiKJHP4cT6iZ8FHAQ48+scxJAMNcX+K3/6UvpQFSb4i+dHXJiIo7QC
         a6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459223; x=1798064023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lq0OCurRqGZW3JIGUZOhldcM1i1WjBmTxJOwFI9SpKA=;
        b=NsJ1dn5Jc918GxxlkHrFK9sCo3bWaxrlbqx83g9x8UwogIqNoHoEZPumrYl5ia5lz0
         wkENrq8AMo8CvPpljo0Bt40FdlISozR1rUcBqb0kxSU5gLyZ41PFTVvT2Xz6jY6HQDNa
         jkqMcCfTjr7ATD59cZZt4F4A3HhDOva0qLZYG6fMD3qElSXj2IaKkT9+xWYJP4EBiJ6H
         qEdznv+/qtbg6ZWlTpjuO6KSgEB5qqq7uRxODXzzjbLHJVii46lfCD7Ywj2uiUvYjEnW
         Lej3BGaTsf3zeiNFvcsLGeyMsITVueVaUrxheYJnFnzriFkjRSQtNyIX1Ww8dlgKecrM
         kiaw==
X-Gm-Message-State: AB4q+uGdDYgg307oalK5U4ZbjwMJ8n2fQimWl0Wa64i0F61OnbqBVbYY
	fGjWioN3kZL2ExVXURh9xrbYs9M2lz1sM+Y2xm1Uo9NaUxchJXOso6lSZEVyBl3lxTmsqcNllxY
	mRw9s8nA=
X-Gm-Gg: AZFdTZeyM67D/6OjbTA7nF7n45lJYAwVWTc0uLl5ID2pUhu2rxkA4mpaCAjHEzbPt6G
	uKTL1JnnggaGmOUDL9JHqe1j8SrWeui0KybSUGBdwt2rxJifELnWx8vIMulyVgXxUTv8539BMKw
	YJvDLEHU3m/Tvl7uZaohihebvjbVxUQL2sSvQBHbwEwKtzSHEaGeAcGJxegZ6NvcjWbnpHD+fgs
	pvXo2+oJ401IxlAMbD5PfJKg1dS8TwCjfBsv34KqZNUaiUopXBfL8mMxDIO7+u66lDH2s5RThAQ
	7nml/c+aI37XtZRQq5xJ6RkJKI0Jwgw/T4itcU2dr6r+ef4pPeGR1I0RMzgE48uuYY25tTKdtdZ
	uQYOpqPf34kjEfhmGX8n+LT+E9AaUxZgwWfaUsXgZtgTNiZl2h93jbDJ0M1ItsmLs7jNFUl6eBb
	XXi/eLMmq1Z2TsVqNz1Hinj6gh0O5y1Rbl41Rf6Ho/ecPYzypoevn6Avh+MmHnaEKMSsI5PK4YH
	qIcrBc7aILpRk1WwDTkVDTZQ0ygibaEq9HyKbAv0Bg99xAyc8xFB4zSteMDRlhb0T2Ow8kFW0+p
	CXhAEjE3fJ3WpP3y6nX4mJAmnJvD4I/dQ18gcyayUeo6DqgISThyRWor5CFTlSAk8zjja2GttH/
	jogP6WsCpq5zX1/ULHLdjp4JC0bbSZW4mAoE=
X-Received: by 2002:a05:6a00:440c:b0:899:74d0:8a58 with SMTP id d2e1a72fcca58-8f0a37fe4a7mr3382851b3a.55.1797459220010;
        Wed, 16 Dec 2026 14:13:40 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm6217645b3a.16.2026.12.16.14.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:13:39 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 4/5] lib: validate UTF-8 continuation bytes when escaping
Date: Wed, 16 Dec 2026 14:13:33 -0800
Message-ID: <20261216221337.942426-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

esc_ctl() takes the length of a multibyte sequence from the lead byte
and skips that many bytes without checking them, so any byte hidden
behind a lead byte is never escaped:

  name of "\xc2\x22" passes the double quote through unchanged

ss wraps process names in users:(("name",pid=N)), so an owner can pick
a name that closes the quote or carries a terminal escape sequence.

Check that the bytes covered by a lead byte are continuations, and fall
back to esc_all() when they are not.  Also replace the two byte C1
controls, U+0080 to U+009F, which the single byte test cannot see.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/escape.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/escape.c b/lib/escape.c
index e4646bc5..f04740a7 100644
--- a/lib/escape.c
+++ b/lib/escape.c
@@ -78,15 +78,30 @@ static void esc_ctl(unsigned char *str, int len)
 	for (i = 0; i < len;) {
 		// even with a proper locale, strings might be corrupt
 		int n = UTF_tab[*str];
+		int j;
 
 		if (n < 0 || i + n > len) {
 			esc_all(str);
 			return;
 		}
+		// a lead byte only covers the following bytes if they
+		// really are continuations, otherwise the sequence is
+		// corrupt and skipping it would hide the bytes inside
+		for (j = 1; j < n; j++) {
+			if ((str[j] & 0xc0) != 0x80) {
+				esc_all(str);
+				return;
+			}
+		}
 		// and eliminate those non-printing control characters,
 		// plus double quote which callers use as a delimiter
 		if (*str < 0x20 || *str == 0x7f || *str == '"')
 			*str = '?';
+		// C1 controls arrive as U+0080..U+009F, two bytes
+		else if (n == 2 && *str == 0xc2 && str[1] <= 0x9f) {
+			*str = '?';
+			str[1] = '?';
+		}
 		str += n;
 		i += n;
 	}
-- 
2.53.0

