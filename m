Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369715;
	b=th3GXSyuzXIySUcvVEVbQWkrZC78CYHDoKU8moyQ0wwFn+gBkOuak0PgGrVIHATXyNlV
	 zy9FFuH/aodVZ6cWC9Il5OKcoC0YCeqLwg8XFfuFw3r2cE77v2qFepaRNstbakp0lTzNM
	 rcBlmH3VrjDmWk0zuYmOdSJtQIGzNukbcY9NBQEZaH1KWcqJqyvyFypiFF7bxmUKxmzoB
	 lm/xWjg9FRvO8LgyRb4YJMGWaASrQKG7XT5zYThZk7euZIIu5LXh4X7t7sY1wHiRUad1Q
	 PEk54RGcopeUFFTroQ+0STZX0hZtE7HK0pdH6AnOgM2c4ziLtOBSQjXm5XAYUoNd+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EywzctDeRnTgC79zBH47zXHSMDq3O+en/XG/w0iHGqc=;
	b=bJf6632v66z/9igWzMLZzKSgDz4ivl/RdMt3zrX7CPb1V6pZkPUCqpy9fwo4yziaxFEd
	 wMorUR2h+S3OLHV0AJJ9fL9XWdDqOQT7vAJpXmFHeYXbxM8Gw9jjAr4HcM0wBkKuwbiEL
	 CWHPib9W1pP2g0EQu0/GLtgUD+pmuxotpaaVPmVZbXq48yJGitFNSOQsTMglmmae3zCrP
	 365+Gor1GdhPpiVD79cLE2XhWp1/v9VS39bt4cjIcxTMe4kYc6oZ8uhVtZX3QWl/E5gqX
	 ywF+n/ESRQsg1d1ppK089boWvrm3Nr0mp4s55OlekOJwoEke4FvnTsALo5K90rnzn9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=I7ozMcmK;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307BA606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=I7ozMcmK
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso286360a12.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369714; x=1796974514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EywzctDeRnTgC79zBH47zXHSMDq3O+en/XG/w0iHGqc=;
        b=I7ozMcmKqA7Fv1y6bWuBTV8bQIOyiucxuRM2nhKfmv5gVqFn8QlT2CXwWdhIr9uSrV
         X3G2MMGhJ8ctau2+h7QZVhe4c1h1+19TL9vNzJgd8If6Wkz8fnf61C1u65k456ST32t8
         e5WRFX1MtFPfggHNTTOmjomd06CJ1qWcFYPOWI224bi0ne1Ishg9LnxSSSvd9HZ4wr2o
         2E/4fHdjWIsO92j68TosPf8EQtjve9jPsJJFgfOGKsHeUZzh6z//MaQucqecNmLpcBpb
         9qaX1HYT9SMQ53h8zGuZvInpW5ye7KVl6d6XO8l8wPQW4lZrwmPvMHVml45rppxFoGYr
         IVGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369714; x=1796974514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EywzctDeRnTgC79zBH47zXHSMDq3O+en/XG/w0iHGqc=;
        b=uzf8IBLrW1VCKdVvLyHdQ3gL4U2pR3BgbSco80EZzhUotlG+ALedlZW6BO+WO+vfIa
         jzfmIJefovSxjraGfopHkv4lMowUXAlKzaGp+f9t8EY2x4exPCEZ2Or2D5X83q8NVWHk
         JR+e8Ytz0PizjCQs02//p50WeZbnq2N89HG9Woi1TfZfPl1+cHXD7fFBALdF7SJ6ajSq
         a5/S/tB51K/VPjAJW19D1Av1P+/7Wwbipj0FX6AfUWQpbHqHSJ98t7QZp65Bpq9lNANg
         EdmPDib5NqvkH4i7/k0gS97iNzSTzmyuKy2RKpXcLQlCxboBRQzfQ2Hj4Ymxw0bucSr9
         CHrQ==
X-Forwarded-Encrypted: i=1; AL+hErESxz+fUh6T+X5xE/IbMlblGk9c9mDCrmqBK/smNS7tsQEpi86YgM/Oy2SSDH2e6QuFutr5+Nk=@vger.kernel.org
X-Gm-Message-State: APuU4Z93sE8WdKXu8mJfqsfA00eszisPS9q2QZ7NZn5bpYwm3DUQ2qYz
	qsQL/gRCLzoRYfn0lCutRZL2OJapbcA9WBWdVGznVdg0DbZ34fEWlUfMyBbp9PCQLLeTN7W3gXq
	CKmehW3+pWcN6R0LK0tBSp1EAobwmwuXacP/PeivI1cM3smpWikLC
X-Gm-Gg: AZFdTZcBsaTQJSVPIecuEfSG+aWSGM862WQvdSFMp8vslzRa+VtrhD9YCqtXYtma3cB
	NESgjjrCjVmLo6TnxCv/m47dvp2kukpMIAthnf/W1gjV+vy6aLqfUhBvKXp7FwZ38hsKeD0TYZs
	a3IGr1DqprV5MpwNlygZlA7TlmWkBO8vQnG0qzKn2waKkxtVqhOtWXjmvOvILiUHy6JpqgMZdhr
	VM3SVDBN1JTi9xsEEa3SJIozXju1PdF8MPhULS62C9lVFHd3ugNI3jADyH7v3U4zk6WqK7m+Mb+
	mBvr6DLmFLmavfRPJUiUYDvLq9EI27NSST/W+hxdsfwiERmuP5ptqrAhyTZYXnzUS0hsNmFsoLk
	0cvB3eZDNjUgJw1nKG8kboRBEGCRhp96i+avH8E5p+rpztg==
X-Received: by 2002:a17:90b:2241:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5e0679bf0mr976501a91.59.1796369714259;
        Thu, 03 Dec 2026 23:35:14 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:14 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 1/9] lib: check time, rate and size after the unit is applied
Date: Thu,  3 Dec 2026 23:35:07 -0800
Message-ID: <b20b5c19-0152-411e-850a-d96d7b3393a3@mid.andrii.net>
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

get_time() and get_time64() check the number before the unit is
applied, so "4295s" becomes 32704us and "nan" is accepted.
get_rate() and get_size64() store first and detect the overflow
after, which is already undefined; get_rate64() has no check at
all, so "1e30bit" parses as 0.

Check after scaling and before the store: -1 for malformed
input and NaN, -ERANGE past the limit. Pass the result up
through the cell helpers.

Fixes: c99a85a7c8eb ("lib: add input validation for time, rate, and size parsing functions")
Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
Link: https://lore.kernel.org/netdev/20261130090749.593496fd@phoenix.local/
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
codel interval 4295s: was interval 32704us, now Illegal "interval".
tbf rate 2e20bit: was 'the "rate" parameter is mandatory', now illegal value for "rate".
get_rate64("1e30bit"): was 0, now refused.

 lib/utils.c      | 22 ++++++++++------------
 lib/utils_math.c | 46 ++++++++++++++++++----------------------------
 tc/tc_util.c     |  8 +++++---
 3 files changed, 33 insertions(+), 43 deletions(-)

diff --git a/lib/utils.c b/lib/utils.c
index f4bd53ff..b23d8dd5 100644
--- a/lib/utils.c
+++ b/lib/utils.c
@@ -1702,12 +1702,6 @@ int get_time(unsigned int *time, const char *str)
 	if (p == str)
 		return -1;	/* empty string */
 
-	if (t < 0)
-		return -1;	/* negative value */
-
-	if (t == HUGE_VAL && errno == ERANGE)
-		return -1;	/* out of range */
-
 	if (*p) {
 		if (strcasecmp(p, "s") == 0 || strcasecmp(p, "sec") == 0 ||
 		    strcasecmp(p, "secs") == 0)
@@ -1722,6 +1716,11 @@ int get_time(unsigned int *time, const char *str)
 			return -1;
 	}
 
+	if (isnan(t))
+		return -1;
+	if (t < 0 || t >= (double)UINT_MAX + 1)
+		return -ERANGE;
+
 	*time = t;
 	return 0;
 }
@@ -1754,12 +1753,6 @@ int get_time64(__s64 *time, const char *str)
 	if (p == str)
 		return -1;	/* empty string */
 
-	if (nsec < 0)
-		return -1;	/* negative value */
-
-	if (nsec == HUGE_VAL && errno == ERANGE)
-		return -1;	/* out of range */
-
 	if (*p) {
 		if (strcasecmp(p, "s") == 0 ||
 		    strcasecmp(p, "sec") == 0 ||
@@ -1781,6 +1774,11 @@ int get_time64(__s64 *time, const char *str)
 			return -1;
 	}
 
+	if (isnan(nsec))
+		return -1;
+	if (nsec < 0 || nsec >= (double)INT64_MAX + 1)
+		return -ERANGE;
+
 	*time = nsec;
 	return 0;
 }
diff --git a/lib/utils_math.c b/lib/utils_math.c
index 4b0ac266..2b823e12 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -45,12 +45,6 @@ int get_rate(unsigned int *rate, const char *str)
 	if (p == str)
 		return -1;	/* empty string */
 
-	if (bps < 0)
-		return -1;	/* negative */
-
-	if (bps == HUGE_VAL && errno == ERANGE)
-		return -1;	/* out of range */
-
 	for (s = suffixes; s->name; ++s) {
 		if (strcasecmp(s->name, p) == 0) {
 			bps *= s->scale;
@@ -63,10 +57,12 @@ int get_rate(unsigned int *rate, const char *str)
 		return -1; /* unknown suffix */
 
 	bps /= 8; /* -> bytes per second */
-	*rate = bps;
-	/* detect if an overflow happened */
-	if (*rate != floor(bps))
+	if (isnan(bps))
 		return -1;
+	if (bps < 0 || bps >= (double)UINT_MAX + 1)
+		return -ERANGE;
+
+	*rate = bps;
 	return 0;
 }
 
@@ -79,12 +75,6 @@ int get_rate64(__u64 *rate, const char *str)
 	if (p == str)
 		return -1;	/* empty string */
 
-	if (bps < 0)
-		return -1;	/* negative */
-
-	if (bps == HUGE_VAL && errno == ERANGE)
-		return -1;	/* out of range */
-
 	for (s = suffixes; s->name; ++s) {
 		if (strcasecmp(s->name, p) == 0) {
 			bps *= s->scale;
@@ -97,6 +87,11 @@ int get_rate64(__u64 *rate, const char *str)
 		return -1; /* unknown suffix */
 
 	bps /= 8; /* -> bytes per second */
+	if (isnan(bps))
+		return -1;
+	if (bps < 0 || bps >= (double)UINT64_MAX + 1)
+		return -ERANGE;
+
 	*rate = bps;
 	return 0;
 }
@@ -110,12 +105,6 @@ int get_size64(__u64 *size, const char *str)
 	if (p == str)
 		return -1;	/* empty string */
 
-	if (sz < 0)
-		return -1;	/* negative */
-
-	if (sz == HUGE_VAL && errno == ERANGE)
-		return -1;	/* out of range */
-
 	if (*p) {
 		if (strcasecmp(p, "kb") == 0 || strcasecmp(p, "k") == 0)
 			sz *= 1024;
@@ -133,11 +122,12 @@ int get_size64(__u64 *size, const char *str)
 			return -1;
 	}
 
-	*size = sz;
-
-	/* detect if an overflow happened */
-	if (*size != floor(sz))
+	if (isnan(sz))
 		return -1;
+	if (sz < 0 || sz >= (double)UINT64_MAX + 1)
+		return -ERANGE;
+
+	*size = sz;
 
 	return 0;
 }
@@ -148,13 +138,13 @@ int get_size(unsigned int *size, const char *str)
 	int rv;
 
 	rv = get_size64(&sz64, str);
-	*size = sz64;
-
 	if (rv)
 		return rv;
 
 	if (sz64 > UINT_MAX)
-		return -1;
+		return -ERANGE;
+
+	*size = sz64;
 
 	return 0;
 }
diff --git a/tc/tc_util.c b/tc/tc_util.c
index 45d76e75..5f03f950 100644
--- a/tc/tc_util.c
+++ b/tc/tc_util.c
@@ -260,12 +260,14 @@ tc_print_rate(enum output_type t, const char *key, const char *fmt,
 int get_size64_and_cell(__u64 *size, int *cell_log, char *str)
 {
 	char *slash = strchr(str, '/');
+	int rv;
 
 	if (slash)
 		*slash = 0;
 
-	if (get_size64(size, str))
-		return -1;
+	rv = get_size64(size, str);
+	if (rv)
+		return rv;
 
 	if (slash) {
 		int cell;
@@ -296,7 +298,7 @@ int get_size_and_cell(unsigned int *size, int *cell_log, char *str)
 		return rv;
 
 	if (size64 > UINT32_MAX)
-		return -1;
+		return -ERANGE;
 
 	*size = size64;
 
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

