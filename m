Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369717;
	b=zJbHWdyCoijO1bMz2uBJbtooC69sPMD5oAg8fwagwXNPZxYAJViDowNW3hd2ErTY4Sgi
	 6eXeUhzi2AyZ1Im8cf3UFSlQl7I4BCy13sbroA517g2nxdrd89dSFZYkAgt/8kkOK16/9
	 A0TkXVnNiJCNl+eFWjKrkKVg5FQ8TYUZlVtTTMwCVLi41PEetzEzw6dcxMVZWDyTcHOJC
	 /r3awyJ6gHKe+53BRmyzz5ZidaKSiZ0oOq5f2IJanKRY3Dgz9K7sCPiVEmUerbwZyEkrd
	 +0lL8IAc6s9F4hPewQ1H3kmLqlvnC+x9St33z40KlbJX6YEMMqRMke7ARqhhgxEbs3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9g3OsjaCPoE6HlUjcTrpp2DYVmmBmTOk1t5XuNsWVnU=;
	b=b6Vc5Oug77WjOequBH9l22hHfS5RSKYoZJImCPsbB4lvcmd2ZxnD5QsFA9xxTByQUF3s
	 e6yXW+MctQFmdj+39QgW6le/AIM/3a6JQxuR1bNBFgBj7XDp5MM0XABMiLqLU7QExSMQI
	 5t0zM+8OCo4v9dOMeKIXTqBw/WtXy5XqipvhwT3bJMkS5NO2iwLGP2sFHSGjAiw3mrxLX
	 fBJ9UJo6/dq/lzSaR9yL5vPZey9+8SU0pLvoxYPjBBXcOrAx5JczEZUahZakzKAOSkEYQ
	 K2oDmNGXqeprdrydlPzpboLpdF0AMaIhunHXer10mgeyo5PSMxStg0et4qfpzTnDIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=C0xyMlcs;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F2F606A33C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F2F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=C0xyMlcs
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8b2382bf051so358821b3a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369716; x=1796974516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g3OsjaCPoE6HlUjcTrpp2DYVmmBmTOk1t5XuNsWVnU=;
        b=C0xyMlcs+naDwb3hGsEyrWJvuqTs5cDNFFpS+AuLsFOWFR7vK+EFYvWyInsj68RMUf
         5ueke1Na2oSEVvZ9IwWuiohMmjZ/YQuu7P6rhLE5v85Gukdy54pOadxOEvBBAiBGViUB
         /364PEfQiWR9/CeDN/dygGajqX3mjjXBrvmnwT/L1nj8mrBt1zcY0XnEKejg4GyzLHA5
         ktjlhE+apELE+SVvnHAPRPabdf2AG/Q4mrxQcWarhqnwrNkCDSCiGqAGprA8XyDuiBKl
         lpn79wxvl+Gr7KxX6nEHoP2rAAxw/fg7w7XOaK5yCUkPmrchxhb5MlRkXVVvGatio5qD
         Cr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369716; x=1796974516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g3OsjaCPoE6HlUjcTrpp2DYVmmBmTOk1t5XuNsWVnU=;
        b=WGIaplLG3OeT5q1bgBunAq5Bj3aZW8FqdRWULG2JUq3q/xqwB8GnR7o1jQmmSF69Vh
         iIu7VFhRoZnc/rHNu4M/2SeHeh7DJS/EToBimo8h22DrEHHoaqUf1nTdpPyA8u/sT9u9
         ID+SILqtRzGprcRq+u0sFK5/XrmKhwBW3q4xdp616IRyY3qzQ/p+OkpGf8kcYx8SBH2i
         RkVlBBftIhDRqQ+14I7rRYXkwCLVNuEhHqPe7Np1li7Q2AniBOFq7qSS0lPcnnKyeZed
         1RxGgv3+68LVuoh8Vq7XPyt/JjqKFQLvC8hCC/7CQvNBkyWWrnbPTDsgW0x+ZtRDtDjy
         nOwA==
X-Forwarded-Encrypted: i=1; AL+hErHzwuv+lorasQLJx/nFYwHW4kshK6/wKA9IOneFfq2K9VNmovMGAnddkhgdJX18MpjZoX3CoRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Udf4epBwrXNe53WcV+qprGldVs78UD8+oK9IYoglzaJEdfHIf
	An48UTpHH4ObjhB6gS3PoPd/13a7hUMAl0Slk352XORITTj8xIFr2apS9ulgPfT8EXylDm43ZrB
	Fcz9y263PhBLCCNe4sTy61X5bwi4RdZ3RqdW9Pt9cUBEjFlzaprcP
X-Gm-Gg: AZFdTZdqP6xS7YGAs2QRRh7/klRduLUCgh853UfLOV7gkGI2qkSB8LROjGVFMU5fPQj
	EFuUm6qfxY/425ORP68STIhzkRLNKekse9mMyKFJNs7d1QltSTe70VI88zc9eAdZr9/djUtp0mu
	7mEbtWN6PIjdNiZPRp6843UpUuZAU25x9RG8NKkv/NCkeYLHeYAmpnj5eQ+9T59871e8KlVKg/t
	6seb82TJrAba7Wnhj4AV6fExifkrsC72Ce7cNXuk9loztvF8Md+r6RZbYS9TPibHSPeTNGidRf2
	AtG8AWcRI3jjbufvIR6niu4ptQrFyJcp17LjLdltMMTGgEB7bi8WEAWPSIBsD08aPoqK5d8zCqv
	YDq/Q9QAN0V4VxQCWl1BrkG67xAFvMhY2CCcbgxu1LBvfPA==
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr895097a91.59.1796369716302;
        Thu, 03 Dec 2026 23:35:16 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:16 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 6/9] tc: sfb: refuse malformed probabilities
Date: Thu,  3 Dec 2026 23:35:12 -0800
Message-ID: <03079d21-15de-4480-979e-3ff08cc24223@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

get_prob() takes "nan" as 0 and ignores trailing characters.

Refuse both.

Fixes: d7f3299d591e ("tc : SFB flow scheduler")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
sfb increment nan: was increment 0, now Illegal "increment".

 tc/q_sfb.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tc/q_sfb.c b/tc/q_sfb.c
index 6a26b71a..9ea7cc28 100644
--- a/tc/q_sfb.c
+++ b/tc/q_sfb.c
@@ -13,6 +13,8 @@
 #include <netinet/in.h>
 #include <arpa/inet.h>
 #include <string.h>
+#include <math.h>
+#include <errno.h>
 
 #include "utils.h"
 #include "tc_util.h"
@@ -34,8 +36,10 @@ static int get_prob(__u32 *val, const char *arg)
 	if (!arg || !*arg)
 		return -1;
 	d = strtod(arg, &ptr);
-	if (!ptr || ptr == arg || d < 0.0 || d > 1.0)
+	if (!ptr || ptr == arg || *ptr || isnan(d))
 		return -1;
+	if (d < 0.0 || d > 1.0)
+		return -ERANGE;
 	*val = (__u32)(d * SFB_MAX_PROB + 0.5);
 	return 0;
 }
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

