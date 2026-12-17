Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531445;
	b=Ij4boJJs7kMsyg0EPS71zcHPEB85pJG3to1FZfQD6fwOxLIJcOq8sIoRff6Xz01yWLVl
	 UofVJdhBxLtpMRu50SR9HhdwIbiYiLFHr3L0Z6XYQFuCrd7mfMkLQ6fq1odMqKq8DHEo1
	 g3T8Pwc7ih0Uy3Yc0kFGwF/33n4Ttt3VSZgeOoz3N8cxqVX4X6dkoKFlbREC6sLwqr6Mm
	 wqjrdzEuwFAP5vXkqBV5oHg9DxA+MQOfNF2iL5Pe7SkxtoLYzWyr4okDdng1L2kk6/y7k
	 tBuZ0WC8AXfaaH8Fa/DovDmtuW2yMjiqbN3BCO7jB/4YPeUmQ1w3Bg3c1APzHxJUyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N8Kr+19hGX4MpZcaCRi4ASum66fSWdozFKu83PC9kpU=;
	b=z5RzPr8PWvB0IX8k2ZCOC1t5ILmhib9aWWWjcgcvoKZjBulkE2+jpjFwAhsjM6DH/VfN
	 6VPJXjdpPbuwxhQQn1UY0j+LlxV+vzaAFj7zCUgme9N6toToMOiiqBdh60G1UpnQV4HuS
	 sAads8iS7b7y2pRNGJi5Wr80qsL7DhW6XGHwLnoBNHn5I49L9wa0JZ2gfVyUoNaJ277m+
	 pA9XQB9NhysgObmLUuWuZlVWOowMI+Z0iLcpj2lr6oJrsLmRBX8dC+ltwAeeZMQ3BPcNK
	 X4qfrdLYFrwd5kwByG7nhK5GZgtPjD2NOGhABeoOrGfJtS+jfKTUmL+LzE2F8ZQIH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WlDWEEP0;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039F6606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039F6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WlDWEEP0
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so490559a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531444; x=1798136244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8Kr+19hGX4MpZcaCRi4ASum66fSWdozFKu83PC9kpU=;
        b=WlDWEEP0cHgaWybVqQCCMBEiRACb+KQo6RWJhTz/DKC/M+fspXjFlexHrpXJFTDVTq
         Jbu0GCxDHMK/OHrHRS11xGq2AP/e/RlDF9nkVplXG0oqGAmAVTRusTFbU9MMFxPSg8Ac
         SmKYbZe31xwhh6PM2FCqb9RfcwXSU8EG1Lt60dPuoR5Bb5jIAl3CxfHIiJyaMVwVh0f/
         T51NyGK0b8oU9ZgMqYHlRMlrcYMEi2OBbFA5IU3fi8rZuY+zAlNbbuQG9MMr+GmVlGe5
         8omhTu/kmFjwNXY+oh9kx+mXhoUJkgaVRIYod1BkrgTU07LdyhqYrIXwLD9w8TxaVdCU
         /dhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531444; x=1798136244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N8Kr+19hGX4MpZcaCRi4ASum66fSWdozFKu83PC9kpU=;
        b=eJhlhdeDV4HLjjDqYRLxFc0OjdBvSP7D9GftLPcN5MNdtMKcKQ1qAT7AI6hGVIjl+Q
         y7bcohfrd5NDWQONcupE3D5p/iDKW1wPIr4WWWqxgTfNIFtSZky/vOzrBruGDBZqotMz
         3GO/epR6tnvjzk+6o+wLfJL7YuFHKepeWYMVRhNILdmmCZchMHovQuMFJ4+s2yDaPzVN
         bWNlukOhEsnNsMeJBb2ju6zqoSw08Px2GJLVRz0eGmWvEn2kHW1lplCGTKve/ebxUPlm
         HThdS7KIUxdCBm5qR8jozu+/uxCp16yPqInDZ+9mcV7Xog2L1DbQLhJv+PWSj3klflE+
         nO3w==
X-Gm-Message-State: AB4q+uFcKCrxqObWTLQUTN4axkv19JCyQppQWowfl9VAG9MmfKqwgOnn
	Enx8tJK+CN9Fb9lDa2gUcIY82Yq6cYJXwEBDGuZE3+Nfc+eqCd5MWboeRmfcyC4a2ewyZF6XtSG
	Y7kWwR5w=
X-Gm-Gg: AZFdTZfJF5tshk3RASPmpQZhC1BegtMTnTea3TlHUl/jwvLtMaqD6SJu4LvTcBUpS/t
	dI8ORaI2sf7isOMwjkozPyiIhKLo8aa4J1qJIHbfD40a7DnSFekTakLFRRNBen34k9AK5VbnJoO
	WCB7q/7RuH3UKs+6yWtoixDoJYIuDVdbNhMmxoa14WrEVCEYQNvtz5evK5+oU0LAO8QUinpFEFo
	RFCYjajV/MyBlO8wAwcnhh9JVv86M//rYFz2VjyU04KQayD85Zy6QbksaFNFOuE6cJrvEDF20Dc
	ooAoEXaky22Hc6YMZ82Rjtn/khrqPLnCVi4gEsekU3BKkLz2HKRhsLSflb5zWJlpTrN2mfH0gLZ
	664xuv3z05SXUl08xks2++ZKEB8ovuJbEi9PcPk2Z4DzIQcR2XbZkgj8JYk/tJTaJIZTeKuFHYK
	A/73Z3a+Pl1DzRHGd1JK2YPm6au4lP0DgZjms3E8W7ojX9UZ/iCUJtjW87QAoqIwbG+piuGXNMg
	/QxcrNAnZg2cyqlxHIm3s8HIDxMT0BUnFSmjh7PKH+69JFV3odlr+uSaTfb514uzbSY18WfiJSR
	bgALKpIPw+iZcySft6bsMAX4ZCqxzi1UYqHW4N/ub8mc8xhFKutaaBw6C9V4Qs3BgocfOe5bVk2
	9O0zs3n/HsUlbzAo=
X-Received: by 2002:a17:90b:2705:b0:3b9:47cb:f674 with SMTP id 98e67ed59e1d1-3b96ffdfb22mr1921564a91.52.1797531444207;
        Thu, 17 Dec 2026 10:17:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 03/10] ip xfrm: JSON and color output for algo printers
Date: Thu, 17 Dec 2026 10:15:44 -0800
Message-ID: <20261217181719.309782-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217181719.309782-1-stephen@networkplumber.org>
References: <20261217181719.309782-1-stephen@networkplumber.org>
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

Convert xfrm_algo_print and related functions to support JSON.
Use unsigned where kernel struct is unsigned.
Errors are printed to stderr.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 95 ++++++++++++++++++++++++++---------------------------
 1 file changed, 47 insertions(+), 48 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 1c5843bc..90dd20f4 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -500,55 +500,60 @@ void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
 }
 
 static void __xfrm_algo_print(struct xfrm_algo *algo, int type, int len,
-			      FILE *fp, const char *prefix, int newline,
-			      bool nokeys)
+			      const char *prefix, bool nokeys)
 {
 	int keylen;
 	int i;
 
 	if (prefix)
-		fputs(prefix, fp);
+		print_string(PRINT_FP, NULL, "%s", prefix);
 
-	fprintf(fp, "%s ", strxf_algotype(type));
+	print_string(PRINT_FP, NULL, "%s ", strxf_algotype(type));
 
 	if (len < sizeof(*algo)) {
-		fprintf(fp, "(ERROR truncated)");
-		goto fin;
+		fprintf(stderr, "(ERROR truncated)\n");
+		return;
 	}
 	len -= sizeof(*algo);
 
-	fprintf(fp, "%s ", algo->alg_name);
+	print_string(PRINT_ANY, "name", "%s ", algo->alg_name);
 
 	keylen = algo->alg_key_len / 8;
 	if (len < keylen) {
-		fprintf(fp, "(ERROR truncated)");
-		goto fin;
+		fprintf(stderr, "(ERROR truncated)\n");
+		return;
 	}
 
-	if (nokeys)
-		fprintf(fp, "<<Keys hidden>>");
-	else if (keylen > 0) {
-		fprintf(fp, "0x");
+	if (nokeys) {
+		print_string(PRINT_FP, NULL, "<<Keys hidden>>", NULL);
+	} else if (keylen > 0) {
+		char *buf = alloca(2 + keylen * 2 + 1);
+
+		buf[0] = '0';
+		buf[1] = 'x';
 		for (i = 0; i < keylen; i++)
-			fprintf(fp, "%.2x", (unsigned char)algo->alg_key[i]);
+			sprintf(buf + 2 + i * 2, "%.2x",
+				(unsigned char)algo->alg_key[i]);
+
+		print_string(PRINT_ANY, "key", "%s", buf);
 
 		if (show_stats > 0)
-			fprintf(fp, " (%d bits)", algo->alg_key_len);
+			print_uint(PRINT_ANY, "key-len", " (%u bits)",
+				   algo->alg_key_len);
 	}
-
- fin:
-	if (newline)
-		fprintf(fp, "%s", _SL_);
 }
 
 static inline void xfrm_algo_print(struct xfrm_algo *algo, int type, int len,
-				   FILE *fp, const char *prefix, bool nokeys)
+				   const char *prefix, bool nokeys)
 {
-	return __xfrm_algo_print(algo, type, len, fp, prefix, 1, nokeys);
+	open_json_object(strxf_algotype(type));
+	__xfrm_algo_print(algo, type, len, prefix, nokeys);
+	close_json_object();
+	print_nl();
 }
 
 static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,
-			    FILE *fp, const char *prefix, bool nokeys)
+			    const char *prefix, bool nokeys)
 {
 	struct xfrm_algo *base_algo;
 	int keylen;
@@ -566,23 +571,20 @@ static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,
 	base_algo->alg_key_len = algo->alg_key_len;
 	memcpy(base_algo->alg_key, algo->alg_key, keylen);
 
-	__xfrm_algo_print(base_algo, XFRMA_ALG_AEAD, len, fp, prefix, 0,
-			  nokeys);
-
-	fprintf(fp, " %d", algo->alg_icv_len);
-
-	fprintf(fp, "%s", _SL_);
+	open_json_object(strxf_algotype(XFRMA_ALG_AEAD));
+	__xfrm_algo_print(base_algo, XFRMA_ALG_AEAD, len, prefix, nokeys);
+	print_uint(PRINT_ANY, "icv-len", " %u", algo->alg_icv_len);
+	close_json_object();
+	print_nl();
 	return;
 
 truncated:
-	if (prefix)
-		fputs(prefix, fp);
-	fprintf(fp, "%s (ERROR truncated)", strxf_algotype(XFRMA_ALG_AEAD));
-	fprintf(fp, "%s", _SL_);
+	fprintf(stderr, "%s (ERROR truncated)\n",
+		strxf_algotype(XFRMA_ALG_AEAD));
 }
 
 static void xfrm_auth_trunc_print(struct xfrm_algo_auth *algo, int len,
-				  FILE *fp, const char *prefix, bool nokeys)
+				  const char *prefix, bool nokeys)
 {
 	struct xfrm_algo *base_algo;
 	int keylen;
@@ -600,19 +602,16 @@ static void xfrm_auth_trunc_print(struct xfrm_algo_auth *algo, int len,
 	base_algo->alg_key_len = algo->alg_key_len;
 	memcpy(base_algo->alg_key, algo->alg_key, keylen);
 
-	__xfrm_algo_print(base_algo, XFRMA_ALG_AUTH_TRUNC, len, fp, prefix, 0,
-			  nokeys);
-
-	fprintf(fp, " %d", algo->alg_trunc_len);
-
-	fprintf(fp, "%s", _SL_);
+	open_json_object(strxf_algotype(XFRMA_ALG_AUTH_TRUNC));
+	__xfrm_algo_print(base_algo, XFRMA_ALG_AUTH_TRUNC, len, prefix, nokeys);
+	print_uint(PRINT_ANY, "trunc-len", " %u", algo->alg_trunc_len);
+	close_json_object();
+	print_nl();
 	return;
 
 truncated:
-	if (prefix)
-		fputs(prefix, fp);
-	fprintf(fp, "%s (ERROR truncated)", strxf_algotype(XFRMA_ALG_AUTH_TRUNC));
-	fprintf(fp, "%s", _SL_);
+	fprintf(stderr, "%s (ERROR truncated)\n",
+		strxf_algotype(XFRMA_ALG_AUTH_TRUNC));
 }
 
 static void xfrm_tmpl_print(struct xfrm_user_tmpl *tmpls, int len,
@@ -747,20 +746,20 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 		struct rtattr *rta = tb[XFRMA_ALG_AUTH];
 
 		xfrm_algo_print(RTA_DATA(rta), XFRMA_ALG_AUTH, RTA_PAYLOAD(rta),
-				fp, prefix, nokeys);
+				prefix, nokeys);
 	}
 
 	if (tb[XFRMA_ALG_AUTH_TRUNC]) {
 		struct rtattr *rta = tb[XFRMA_ALG_AUTH_TRUNC];
 
-		xfrm_auth_trunc_print(RTA_DATA(rta), RTA_PAYLOAD(rta), fp,
+		xfrm_auth_trunc_print(RTA_DATA(rta), RTA_PAYLOAD(rta),
 				      prefix, nokeys);
 	}
 
 	if (tb[XFRMA_ALG_AEAD]) {
 		struct rtattr *rta = tb[XFRMA_ALG_AEAD];
 
-		xfrm_aead_print(RTA_DATA(rta), RTA_PAYLOAD(rta), fp, prefix,
+		xfrm_aead_print(RTA_DATA(rta), RTA_PAYLOAD(rta), prefix,
 				nokeys);
 	}
 
@@ -768,14 +767,14 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 		struct rtattr *rta = tb[XFRMA_ALG_CRYPT];
 
 		xfrm_algo_print(RTA_DATA(rta), XFRMA_ALG_CRYPT,
-				RTA_PAYLOAD(rta), fp, prefix, nokeys);
+				RTA_PAYLOAD(rta), prefix, nokeys);
 	}
 
 	if (tb[XFRMA_ALG_COMP]) {
 		struct rtattr *rta = tb[XFRMA_ALG_COMP];
 
 		xfrm_algo_print(RTA_DATA(rta), XFRMA_ALG_COMP, RTA_PAYLOAD(rta),
-				fp, prefix, nokeys);
+				prefix, nokeys);
 	}
 
 	if (tb[XFRMA_ENCAP]) {
-- 
2.53.0

