Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529501;
	b=GYIKdVp+aYrPbe1rtwBU4x/UtxGTUUDxZ+CYVDqgcivKnrcfWDkY65Y7BpFVc9gwPWYv
	 J7kGGhHYrAkqFHhTDLQadEOE6fHYZzOojydzofzVyCzhTFJzEWtaMeFYRIfWNCJ6woQYn
	 HOJauLjDMi+2yV0oUsqZA8ozgaPIjdlDw0IaZQ0BnnYX74Ld9PIslavsqjwh1rNWkJHFO
	 6syU+fBWGglz8Y/CoUzb8uuF3U3iGR+YwYJNBti+H16XznsqmiK5iVm8gskXT9MdlgLOE
	 ef+ovgFv/A0dT5zhAqjXdB+Lmekz8gMx2DT9j243QACqFg36dofJEilFiwxKMmxIPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g/dXlkqf9k31lhTIRw1jahNIJ2Z0MfrbF7qUEm0tnII=;
	b=eSGLyN4HJ9bMintVGcNjLo6WyDejjChWo6+V8owk2stnLXpN29Jc2EJ2zGiK7BcfFs5a
	 n5YFDEKomVPlygmxw7YNQoKn3JE+iiTxgfyJo9ExLZ/8W5/BjlJmg359HKjvOXdFuQZrK
	 vMg/Z69p827MJ32upyq9vivPCI/MZnffACzbjg04VaQBbm0dgxIKwOxq+kg9JOc1y55SA
	 rysh6CqVH/prUmZpKDyWbBuuYidz0OJFSaSh4apC1ODTZYipQa+c+as7A/MfGVDAeE6hB
	 ohZrnPEY0PSxbG5NmoIj+VwUFY2tY7J6NIW6QW/8QHte6F1v9grBYXo46789OhB22uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TL2AYrIc;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E86606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E86606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TL2AYrIc
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f066274caeso6011945ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797529500; x=1798134300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g/dXlkqf9k31lhTIRw1jahNIJ2Z0MfrbF7qUEm0tnII=;
        b=TL2AYrIckasVuIH+qvqmHhM3t9aw3/Mtw0rmeJgPgraWA2PcNxWOJ4/HoTKizmj7KV
         wFNnCpHeH7olFVMdKEmOjX1ddGy0dtC639CW9B+tRKoFE4d6CGSKZg8BHfKNScTnGbnc
         tpooHtWzFVcCoWd8yhq3p2xNafWVdlqgf6fRc2Pujwmv7f2/CIERhdz8HZOZ1XS7t2DY
         d6zYKWJS5ULlvGTTngxeDvxVQePrDGyv5atH6iDZtUpcuAy20RvuqDJianvHhfm4yiXB
         O9qpcd5JLldANA2FuoJHJtif+2MY9Aj5Zj0kKxvEp3v0PQgY2OybLMDUpCAqw+vo0HrH
         GAZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529500; x=1798134300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g/dXlkqf9k31lhTIRw1jahNIJ2Z0MfrbF7qUEm0tnII=;
        b=HdfjX3vaFdn9XJCr+S8+1FInMZpADMJ+U8b2REHay3n78dC/PpGp/JKU/oYrsy/KRa
         wAInvZVq12INeXPAKICGdl8rfhneG9+1UafPKifJtx2lbtziahi9eiSfcHtpyG/jziz2
         V2T/9cKNwVjTMoJ551eKVwwYsNfNLv0m5I2n0+lmS0KdQv1ZKaIMgRX/LXsvlhIWS5na
         i5Vk0ura8So9+jOJg59PRq5GmwWt15bP473pJTXtTfwkxpOx9y0WdwympHU0ULYdCw8m
         WXh+S2UNvNb7CqEJKi8eVHMW7DtTahMmaeCw+QyKs0F7iT/aQicR+xn2UYoFnUC7Gvxm
         DqeA==
X-Gm-Message-State: AB4q+uFeYr9zJ1zsctB2tTjRP0y3AomSMEAGEWPQiKPRC0WBFZJgagQ6
	FAOE65JOfwBR12lHUJf2ZX9Ws0x7goGBuZEseVfVvTsIQNwfxnmuukquZCCWWrXedKOzohnfpxE
	5hMbETWQ=
X-Gm-Gg: AZFdTZds68KaBRUpi6dicCauorMlMV/Aah5JJcbY61gWjueL+5I1mXLsWEtVjueTG9Q
	Alvb5mwsC+l/jE7L/AwxtvC9a0OgU+0V1CKXegPqaGeSuuGMl3EsB2l5kTlI2udkiipISg241x/
	nE6Jsnn+43SnfGcrP3HMVAtcDjQs2t/1NN7zThOdRTYTQ+pATGge0TxgyrN5BtMmzOxl5fcTCqE
	ctarqfWwRqVtuUdS/feYhwILa4zGePztm0GGJO41JZjdzbNZa8+kzROVRHpsp6Po+btPXD1N9UI
	M178NNQ5qc0FbnrpXeHe9nLax/5rw1A9t3UX8K2JuqidZTpGX3uv9kck8M1jou+Opo1Z6jiw00R
	2GqEBbRWApTP/RKwtC4m0l7plKgjqYbIxH2EAZ2KUaQtttcRdRAMV8tqhzMzW7Wq7/Qbg/blxll
	4MjkEMpOXMHBAlS7g4ECWwAxrjSs9bWm7N1m7Ki9pcDPD8QYuimqomV8vbmPB4+xDy60N17Qi4Z
	GqdASzDrQz6eEGGvIahR/dtLxa53p2aRLuwQaJe/31sC83a8OC2mFn8+KngQls2sFYczufxvH/K
	PEIhWBK5JduwU90h1iw6vLKfKK/yzKBQamFJ563oMphdEiM4kRPO018/AjzDMJqECL/qnR6jLU+
	0EOsIGDbUJXPzDQ==
X-Received: by 2002:a17:903:1b48:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f548ff0762mr24340975ad.60.1797529499568;
        Thu, 17 Dec 2026 09:44:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm80383325ad.66.2026.12.17.09.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:44:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	herbert@gondor.apana.org.au,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ip xfrm: check the attribute length before copying the key
Date: Thu, 17 Dec 2026 09:44:31 -0800
Message-ID: <20261217174456.166186-1-stephen@networkplumber.org>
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

If an xfrm state is created with an excessively large key length it will
crash "ip xfrm show" with a stack overflow.

xfrm_aead_print() and xfrm_auth_trunc_print() repack the algorithm into a
struct xfrm_algo, sizing the copy from alg_key_len without looking at the
attribute length. An alg_key_len of 0xffffffff asks alloca() for 512MB;
a smaller overstatement reads past the attribute.

Check the advertised key against the attribute length before the copy and
report "(ERROR truncated)" when it does not fit. Use malloc() rather than
alloca() now that there is a bound worth allocating.

Fixes: 1758a81fb6f0 ("ip: xfrm: Add AEAD support")
Reported-by: Anthropic OSS scanner (ANT-2026-LNYYPAKK)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 39 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 5dd7d3e2..620c5161 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -8,7 +8,6 @@
  *	Masahide NAKAMURA @USAGI
  */

-#include <alloca.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
@@ -535,7 +534,23 @@ static inline void xfrm_algo_print(struct xfrm_algo *algo, int type, int len,
 static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,
 			    FILE *fp, const char *prefix, bool nokeys)
 {
-	struct xfrm_algo *base_algo = alloca(sizeof(*base_algo) + algo->alg_key_len / 8);
+	struct xfrm_algo *base_algo;
+
+	if (len < sizeof(*algo) ||
+	    len - sizeof(*algo) < algo->alg_key_len / 8) {
+		if (prefix)
+			fputs(prefix, fp);
+		fprintf(fp, "%s (ERROR truncated)",
+			strxf_algotype(XFRMA_ALG_AEAD));
+		fprintf(fp, "%s", _SL_);
+		return;
+	}
+
+	base_algo = malloc(sizeof(*base_algo) + algo->alg_key_len / 8);
+	if (!base_algo) {
+		fprintf(stderr, "Error: cannot allocate buffer for algorithm\n");
+		return;
+	}

 	memcpy(base_algo->alg_name, algo->alg_name, sizeof(base_algo->alg_name));
 	base_algo->alg_key_len = algo->alg_key_len;
@@ -543,6 +558,7 @@ static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,

 	__xfrm_algo_print(base_algo, XFRMA_ALG_AEAD, len, fp, prefix, 0,
 			  nokeys);
+	free(base_algo);

 	fprintf(fp, " %d", algo->alg_icv_len);

@@ -552,7 +568,23 @@ static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,
 static void xfrm_auth_trunc_print(struct xfrm_algo_auth *algo, int len,
 				  FILE *fp, const char *prefix, bool nokeys)
 {
-	struct xfrm_algo *base_algo = alloca(sizeof(*base_algo) + algo->alg_key_len / 8);
+	struct xfrm_algo *base_algo;
+
+	if (len < sizeof(*algo) ||
+	    len - sizeof(*algo) < algo->alg_key_len / 8) {
+		if (prefix)
+			fputs(prefix, fp);
+		fprintf(fp, "%s (ERROR truncated)",
+			strxf_algotype(XFRMA_ALG_AUTH_TRUNC));
+		fprintf(fp, "%s", _SL_);
+		return;
+	}
+
+	base_algo = malloc(sizeof(*base_algo) + algo->alg_key_len / 8);
+	if (!base_algo) {
+		fprintf(stderr, "Error: cannot allocate buffer for algorithm\n");
+		return;
+	}

 	memcpy(base_algo->alg_name, algo->alg_name, sizeof(base_algo->alg_name));
 	base_algo->alg_key_len = algo->alg_key_len;
@@ -560,6 +592,7 @@ static void xfrm_auth_trunc_print(struct xfrm_algo_auth *algo, int len,

 	__xfrm_algo_print(base_algo, XFRMA_ALG_AUTH_TRUNC, len, fp, prefix, 0,
 			  nokeys);
+	free(base_algo);

 	fprintf(fp, " %d", algo->alg_trunc_len);

--
2.53.0

