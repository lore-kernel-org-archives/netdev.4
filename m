Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747752;
	b=1OAQ3AHafr22opoiTjADOm9Amk8jxkXVdBegNH7+eyuq+rrzHnWGU3I++WTY0xt/zQY2
	 SrYigMYa9Vc7DyZmNAM8nTp8UKMfS9VlcZLDBBLw+KrqUiiY7vPGC3yPPLerrW7iL9kZo
	 CYJge6DZt4qic4hpQApXJC6iwmtyTPqOeCgi2XtyjPdl9D0/xnYFUxqr0ENNUYvGnerYj
	 3q8LMaZ8oi48CJU/S+GA5+f2b0H5IlNx8t6S0D6CcJAAOt3Jtc6zV7L+/iWnvHtS+NGnU
	 sKXXrqDxARgsrvz0v0PqrOfqebVjRAqxapqwgzqE1AMljuBIIPVTRX9jAPNrVpXHsIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xri+b3EhSMl7N9viFxytdDRqkEsR0Lv2rJ3cxJizsOI=;
	b=ie99ZTaAjuje8xLtOuZHpOiHodlpIlThzXxIL+5R8r16TVHULIv/KQnCbxpEs9JLrY5x
	 arEXhKWFzQxv45vlyp23EtZ5fPQt6u9if7rjacI8feAoQUd3WQVBOW//UaDTxNDV5T2MX
	 +GXGaqOfGe55xyiso1TRtXt9kEUqyGxmkujCJdPLT8PvvJHn6aBuQj+3QKIxvB34VcF8z
	 Gtaf6N82UMSXNSU95CDTYPSpVQxZv5YRn5oB+oxSnqkEbUJGC29h21CAQBrVF6ph7VYqX
	 dfuMKc/eGY4JVHsX0C4LmRw2n/ZmP+P3PY7StNPBSD9qEFxEiaaLFHXgD/nSkdCEmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBB1VUra;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3ED606A6AF
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3ED606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBB1VUra
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so2512379a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796747752; x=1797352552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xri+b3EhSMl7N9viFxytdDRqkEsR0Lv2rJ3cxJizsOI=;
        b=tBB1VUratfcq/fFJM3QhfvFJi5O6yVvUK4AazuXjNI44zYIJXAqZlghj5Ij3I5Xmn8
         amXa4xTrOSNbi+Zx7LsRD5VzlElyVjtZzXQFRLRrailUIMNdXtOdehnDf8Z8Hl0PM3tF
         SQFWKHVwoYkp2ZfrLY/XJe5v2VcZLSuQt6Ph4OSN5n7rDVTZXH3GbKayioX0UbQXAjzL
         D/RM//Qr2bI8iXs9MYQkG7fXa9bIllh4vI11PjlsxmTjEy2wcvquRgAWiyL3GfWcXG3E
         fmBevnMIVvGk6UoqLf15qgKP8FPzw+WzNKIqhmrq4vjNRX7X93NKkqjHCusVeeWd++1v
         S/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747752; x=1797352552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xri+b3EhSMl7N9viFxytdDRqkEsR0Lv2rJ3cxJizsOI=;
        b=IBlQNkraMMTSyHy9hQUqhwf3ZTYBhrtJyeFLdLLTb2BeVq95NpkRbiV1X29cD1hGM5
         lgoQlmfmI9Fh1SX39u4NAmcIM2yd5MZFeKlsrISt+K4F0F36jT2RxlKhYuGFWPIn3g5l
         qoEIkqUWusod1acvF8er/SBU9o1ememRhVXxq+HhJAGp39R+HxrbkJviDiU07QZ3/I5X
         ZcXwm+EjEVusL2Ov6x4mZsNVQPydrQ08xa2WVsF87oUbbIAdM3nc/DesQw+MUtrxQN8x
         YyE2ixqgVXYVICIXW1Spw7LLeoUwWODzkd4bAYVN5dzDg/stPseFbluJjjyBxby8c//1
         RNXg==
X-Gm-Message-State: AB4q+uF7nUQq+SJwB3Gs83ZYgf1HgOhOjFeaIYW4J+MWinTJt8AcxU+J
	G1ZCp/hhTLx6iUYWPJlCNB2AV6NEvhfutNK4K4IF+kNEvB+8LW9RtsJF+L7dbsGFtMnZ57OORjJ
	YS7LX
X-Gm-Gg: AZFdTZcUqTxb7XKkQ2w3F29HzjrgZMa5y+cjpaPFuleT9qjy5SHOL/HKmPF3jYzCcln
	dhFk6OOMr2yhnj+rDMln+K7sCYJMxRDqIOOdFPxqo6wWnYZvQipZUHffuqx9hOAQwO/AvIltRc0
	3wE3kVtb8opuWwHBTw2wUWqxyyoWJ0mIqsvJHrE5Vh/gKtbpaTN78QYHcwRUFOaK/zIHvxuKRVE
	H8IUYFR7iSCIpY1OSu1ERE1Ui/uY7CK7KLaXPS9zvnL5WCpQvEWWfunMraLNUXGy6WfsQVkIY4h
	X6DZfJydWOnqp171n6PsCNpJ9rutsn0MFAm9VlTgthkOcMTPrje4riGuZ/4lDLHbh8U63ZMy2B3
	Jf/s3ljSLLo1UMX7BmyiYqTyBDQL78CXnZrJMfj0FNNr3P/p2k9mIkkhsrV73gwGyJ9uvTmAgw9
	KB0xO3nu+m+wNUtAfAV+U9jn/wkvlYaBkj/jvk58qoDMorajJPNnSwrLyb/N1syVWwmeNJ5meyS
	Svl7/GpkNB7gBj/D7Mkhw/a0jtRt5jfMTkYk0toIVWNh6Ot1iU0lTd9o/vqnyIgzeMs8ISTG7U9
	+Jyz8BtL8kJrFyi5ynNYCGTKJZxQCknTm8lvyKlgV3fbr4ScRgU0zXZ3dBmsUvYw4qxgVw==
X-Received: by 2002:a17:90b:2f0f:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b86f6ce7e6mr54336a91.22.1796747751870;
        Tue, 08 Dec 2026 08:35:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8849sm5220660a91.8.2026.12.08.08.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:35:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next 2/3] tc: drop the unused xtables.h include from em_ipset
Date: Tue,  8 Dec 2026 08:35:11 -0800
Message-ID: <20261208163548.25162-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208163548.25162-1-stephen@networkplumber.org>
References: <20261208163548.25162-1-stephen@networkplumber.org>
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

em_ipset.c includes <xtables.h> but uses nothing from it. Checked each
plausible symbol (XT_ALIGN, xtables_error, XTABLES_VERSION,
xt_entry_match, XT_EXTENSION_MAXNAMELEN, xtables_globals): zero
occurrences. The file needs only the in-tree uapi headers
netfilter/ipset/ip_set.h and netfilter/xt_set.h.

Drop the include and the per-object xtables cflags that came with it.
em_ipset.o builds clean with no xtables cflags.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/Makefile   | 2 --
 tc/em_ipset.c | 1 -
 2 files changed, 3 deletions(-)

diff --git a/tc/Makefile b/tc/Makefile
index d3f1aa3c..081b66e5 100644
--- a/tc/Makefile
+++ b/tc/Makefile
@@ -134,8 +134,6 @@ clean:
 	rm -f $(TCOBJ) $(TCLIB) libtc.a tc *.so emp_ematch.tab.h; \
 	rm -f emp_ematch.tab.*
 
-em_ipset.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
-
 ifeq ($(TC_CONFIG_XT),y)
   LDLIBS += $$($(PKG_CONFIG) xtables --libs)
 endif
diff --git a/tc/em_ipset.c b/tc/em_ipset.c
index f97abaf3..d38a65aa 100644
--- a/tc/em_ipset.c
+++ b/tc/em_ipset.c
@@ -20,7 +20,6 @@
 #include <stdlib.h>
 #include <getopt.h>
 
-#include <xtables.h>
 #include <linux/netfilter/ipset/ip_set.h>
 
 #ifndef IPSET_INVALID_ID
-- 
2.53.0

