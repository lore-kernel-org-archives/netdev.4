Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787463;
	b=YBG52QkEvCT4suY4jYa2/yvOkVxFqQAWYZoYAzxSV/4QsP5a+KBl5IiyyulxGPN++hyA
	 FDUr47/8opThY0br+q0ySzxjgXqVrPH8iicH8RHhcFF4bXHFXUEyszWW9jX45CEEgozzH
	 fR/b2Nj4PU8yFz8IA5fFrOdenSf6K335ohWL69TR6sD+2K7TQW6ygJRQgwqaCLiMTdcvf
	 B8c7R6g9nORm+WFV4Q4IquGkVQsh4u9QWS/sJLlZ2Yx0YR8zWEPSso4OEPkaK/OVcnfIz
	 fDh4C5lRoOlzlU59lfJQo+RVokMWNg62f3iWbK5J49tiaH1MHhT6sicaw0NZ4UGJ3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OwZIQvZr7PpqH//qSTaFcyIwZuLoO9WqJK76i5LQHd8=;
	b=jVcDZhJwYJeHwdSBXEHfBUHFeM3gO6cISS4Igz4NB44I1uA5z3jfmGHjG6OXs5/AmEcL
	 Ynly9v6nDAq/QdCo/4EPRlRyeiy+/U8Ky2DCagicda/VxtPaKGIsvSv5LHAJmUa6yaGkV
	 35KGIxXk0C+DGRNinwrBPHZY+TEaZ0nngJBVVFuqrpxUedeyqV+hkSHtoYWU1NTsGq8EV
	 xAdpSm89NPOTtiuuqqAOEtjsrDgZk/81U/LCRpZ+xDUre6iAML2HQNH1JyMT7f+Cc3eRQ
	 +r8AlW41c64/n9fMUYc6p4BazPMQZZSiYzzj3ONIAxHpxZRlBb9kOmS+jpWtuupnAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtXl53rk;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD83606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD83606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtXl53rk
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so769683eec.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787462; x=1797392262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwZIQvZr7PpqH//qSTaFcyIwZuLoO9WqJK76i5LQHd8=;
        b=OtXl53rkfy8Z5DEOZY3ioFuWutGY/r4K+zRXV7SmqihG2go919mEuT15MxCnLnV+FS
         htV3aMbZFkpUCuYKNIV+vweO+r73ySeJ0cAOZzzJ+aOfvpuj36f6tRX25+z+jf4Gpg47
         hDGJBKtfIQ0W8udsj+21v9htbYvpnUAKaqZJDhS23nlS6SsNNC+9uuM4y44ViJz+KBPN
         hqrvBxagZVZ0vpKSVTG2JHq2Ux1mNjyZu+SFPR7gcmyYYglbri23J1z+yJUqkO4hMhD6
         igzSSvihJGmD2pfrysVRp0NTj20vktliVi44rv6L1Lj9tyO47a6ekbAUoF/fNpFc7utU
         wWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787462; x=1797392262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwZIQvZr7PpqH//qSTaFcyIwZuLoO9WqJK76i5LQHd8=;
        b=mHTWm/ooHrbmgFhFLYpTs23avzvZAzdbJ+kszcS/ASzhICRaZ7Co1XWbyb1xVxrdAz
         MVpjziRy0nDPZiOYyqUTf/Ry8QL7YeO+9E4J2ofjGrAwpwRy5s2N4GU5Qu2D8a/A0RKO
         39M/WdM+K9hZ7RgkOPY09g/QH+iUeQ/Q7TsVzXXUCINNsWez/UASRCYj054S3vkeHrcC
         IB91RtAXQO77oXcD5VRF2nGdaKWAq2Zag370wOzvZC2RbtCnmkahk7t97c4Uub2UmMQv
         HsIu0HqSB0JNi+tICJd5tWdOinZE33jO8smMJSP5DA2uS3U+eSk1y1VUw65/HWF5M7W8
         gGLA==
X-Gm-Message-State: AB4q+uEAW/9ap75DPxf5sNDAukjVrDeoIzdbRs5IwUcdIHBpEs25DOqY
	G+9b6K7fzmmHwyIyIZuJh4bZNdwCr21iqxxFTcCUkSVPWtoo4csUjOX2b2/LHg==
X-Gm-Gg: AZFdTZcCgokzkiQ2zhGu464yoaevfwXvtJsnrkfk4+WPxB5Q6z14SiCD56lCrlwM1CV
	K5x50LCz0CY5lm24nbGvR5wpG3sjQcCR5Z7JtOhWdGU4RIlpc/+TtqLFZ5chj/oDYRqkaAdDlIY
	aTYiW4cDPGQQNpd7Enf+VpYiTEzvdCrh38BDNTCPqUydHcbOu878+oLa2cfweexRK5Bcb3YOvPK
	ZCZNGMQOi7Ds0kP9p5bt5FLGIMJyC3Gx1VE90mvEm/NrXLZDoZMqSX4PZNulR+jPb7t6XUYRq0i
	/4LZqmUcAIyH936VrPjA5rAmy6Eg5rJ0H3+Ti8aesbhP3q8iD0VybA48T0JkCQHhK4J8RKbSpW5
	BhQ+0Q4k+XEmYqsH7dDo2qR44qOdallgC/ZVaBjLjiTBIpNJF45zwC9BeLebPGefIRz20Wi9mZ4
	/jFp+8K4zfxSZmbnDJNs5wrljOZIQI4L5EQA6cL7XJQeC1M8C01GHvq417bfGB3o3BTk/82+W8p
	XuyqSbLJCxrbgGn/1HFRfj0L7uhb/BIzrI+h/1o+y0DcxpXD5K4bV/fSw+b4LDCGuul6LPhB3wu
	3J80Wj0lx8Z8eMlxHJ/CWHIMQ3FVbbhOQp5Z4cgly0WtB+iDuaszHN3SWwIOVBPxjEpqnHQxGbA
	yRU9Zp4cBB9W1k5/6X8ISRhzaoXqdHJHmM0WqWsCi9qtyjw==
X-Received: by 2002:a05:7300:e9c7:10b0:387:4952:474c with SMTP id 5a478bee46e88-389bc3a18c4mr1573770eec.21.1796787462041;
        Tue, 08 Dec 2026 19:37:42 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2956930eec.13.2026.12.08.19.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:37:41 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>
Subject: [PATCH iproute2 1/3] ip xfrm: check the AEAD and auth-trunc payload before the key copy
Date: Tue,  8 Dec 2026 19:37:37 -0800
Message-ID: <20261209033739.2472028-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
References: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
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

The AEAD and auth-trunc printers alloca() and copy alg_key_len / 8 key
bytes before any length check: a crafted reply with a large alg_key_len
crashes ip in the alloca(), and a short one reads the key past the
attribute. __xfrm_algo_print() checks the length only after the copy.

Check the payload first, printing (ERROR truncated) as it would.

Fixes: 1758a81f49d1 ("ip: xfrm: Add AEAD support")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 ip/ipxfrm.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 4a63dc16..37754672 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -535,11 +535,21 @@ static inline void xfrm_algo_print(struct xfrm_algo *algo, int type, int len,
 static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,
 			    FILE *fp, const char *prefix, bool nokeys)
 {
-	struct xfrm_algo *base_algo = alloca(sizeof(*base_algo) + algo->alg_key_len / 8);
+	struct xfrm_algo *base_algo;
+	int keylen;
+
+	if (len < (int)sizeof(*algo))
+		goto truncated;
+
+	keylen = algo->alg_key_len / 8;
+	if (len - (int)sizeof(*algo) < keylen)
+		goto truncated;
+
+	base_algo = alloca(sizeof(*base_algo) + keylen);
 
 	memcpy(base_algo->alg_name, algo->alg_name, sizeof(base_algo->alg_name));
 	base_algo->alg_key_len = algo->alg_key_len;
-	memcpy(base_algo->alg_key, algo->alg_key, algo->alg_key_len / 8);
+	memcpy(base_algo->alg_key, algo->alg_key, keylen);
 
 	__xfrm_algo_print(base_algo, XFRMA_ALG_AEAD, len, fp, prefix, 0,
 			  nokeys);
@@ -547,16 +557,33 @@ static void xfrm_aead_print(struct xfrm_algo_aead *algo, int len,
 	fprintf(fp, " %d", algo->alg_icv_len);
 
 	fprintf(fp, "%s", _SL_);
+	return;
+
+truncated:
+	if (prefix)
+		fputs(prefix, fp);
+	fprintf(fp, "%s (ERROR truncated)", strxf_algotype(XFRMA_ALG_AEAD));
+	fprintf(fp, "%s", _SL_);
 }
 
 static void xfrm_auth_trunc_print(struct xfrm_algo_auth *algo, int len,
 				  FILE *fp, const char *prefix, bool nokeys)
 {
-	struct xfrm_algo *base_algo = alloca(sizeof(*base_algo) + algo->alg_key_len / 8);
+	struct xfrm_algo *base_algo;
+	int keylen;
+
+	if (len < (int)sizeof(*algo))
+		goto truncated;
+
+	keylen = algo->alg_key_len / 8;
+	if (len - (int)sizeof(*algo) < keylen)
+		goto truncated;
+
+	base_algo = alloca(sizeof(*base_algo) + keylen);
 
 	memcpy(base_algo->alg_name, algo->alg_name, sizeof(base_algo->alg_name));
 	base_algo->alg_key_len = algo->alg_key_len;
-	memcpy(base_algo->alg_key, algo->alg_key, algo->alg_key_len / 8);
+	memcpy(base_algo->alg_key, algo->alg_key, keylen);
 
 	__xfrm_algo_print(base_algo, XFRMA_ALG_AUTH_TRUNC, len, fp, prefix, 0,
 			  nokeys);
@@ -564,6 +591,13 @@ static void xfrm_auth_trunc_print(struct xfrm_algo_auth *algo, int len,
 	fprintf(fp, " %d", algo->alg_trunc_len);
 
 	fprintf(fp, "%s", _SL_);
+	return;
+
+truncated:
+	if (prefix)
+		fputs(prefix, fp);
+	fprintf(fp, "%s (ERROR truncated)", strxf_algotype(XFRMA_ALG_AUTH_TRUNC));
+	fprintf(fp, "%s", _SL_);
 }
 
 static void xfrm_tmpl_print(struct xfrm_user_tmpl *tmpls, int len,
-- 
2.56.0

