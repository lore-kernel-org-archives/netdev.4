Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401538;
	b=U3JsSylg8j1iBHNyB+AR/J7IJo0+teqxPq5tdRPqPWQntSRazzRThSmAGUCveCYYZuy3
	 PwLHXi0PvNdKCNXkBpkSRCLOCVb3li5ugX2uwhciYTqBr7Q2sRGhnJji4coQ9tHQPzmk0
	 Aa1OXCx+v43Q5aRgTswPGLEEN+z9WLIkS2zQgy6TRzAOuDqxTDgBMmMiDQJxcqO34lkso
	 ZhMVgun+aeNT+JeIpDDH5stNWbQMy2+v3Kdw0yC5Bv2mcRFbxGrbAdQmsZn/Q46+mxz89
	 NyeWSsaL+RQ71vOuKWyfSCtI7MrrY5v2rA+4xD+ycNZdFD3kzK7WBRaQNzt82sLeinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5MyvewBEZAYACY6XA2XiKswIApH+BAOgTe8j1UQNZ00=;
	b=a2loQSsHa3vHcAEg2s7X5ZBCBxdPg/7CK8io8X11izSZPv3Tgz5DivE+TX4ZimYoRdl0
	 gzEXvDVtlMrtyD1pWMzT4HaVcU7iTO49eyT4tjva2Kdh2stWliI/mIFcQG1llQpM91+fs
	 J1+2nQP+4hdhCzRVPZDx5IND8fPq6qfLLcm8SY1sE4nA80BPt0Z9aiSR4EacjVjrqcb+J
	 a64rYnXSRw3mX0jhNVlXi6xUUYxSeyedS8cpQ70hogS6+fv1qYv5UmrCVmeu0NGlmwYr1
	 c7mOelNBgqb/8H5jBuxmZ6KiDhUFs5xJypl3rLDTEeynx6RnaFvDSyYbvCzpIra6j3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TOq1Q2RW;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B374660A2620
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B374660A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TOq1Q2RW
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so733621b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401537; x=1798006337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MyvewBEZAYACY6XA2XiKswIApH+BAOgTe8j1UQNZ00=;
        b=TOq1Q2RWxQIR9gDdfNi/0DhcIfFN8DKDNPT4pB7Ag0crh938mfKCG9T5W1gUngO68F
         aCU8N4wO7XRxuvXKj0+fuXeUd5QeQBfJttf9pHARf4NJU9RsEvyq+tvmtbClz/cedkvl
         b+hC81mLfITwnKQAtOSqjwZY4WV7F/N2u/QQG2HC47XHdysPma7nKmEKFd29Yj4F+jfc
         hFEaXMzxnisorkcLA3WWURE7u/iB+m3zn7Mr3vDbFfBicMpvilxxtTod/sTy9TjCLdIb
         DTTChzUbrPsv6Qw7smH8kg+txgOUw1LcG6/0pXrkGOMNh4VRDJvLO6eGCXhFQ/6ZPGQA
         8jVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401537; x=1798006337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5MyvewBEZAYACY6XA2XiKswIApH+BAOgTe8j1UQNZ00=;
        b=SOWl9c4q+HEX3WdmDr5UWc+uFkBFE4EPfmvry22kDnVoh6jeUDCChEQ8vsGwGm6msR
         LhSJC/W7RviKzXXCIxLYE2dQ4wJW4c/mSYLHjuvsutGaRpn7T6ywebM9KeiS1sPnmnci
         hNX/5Yl1HY1ZlNUoZ5AyDqFCUEjObcgmGIahu4/hkk16OcSlJieIK+FVkxKX1KZ96UPt
         x3uaCUjlt2ZpT9vsPJgMUaSHhuPX6vw7kx8PgSUHIG4DrZEPr4L6XVHvlSXCIoiNLaxZ
         QbZVmdPZp+r7ulzxjiQLH9bLnpIySzHcQNBS0XXy7dd3GZL5sIB+wcDuX5U9NhHZunwQ
         dahw==
X-Gm-Message-State: AB4q+uH7sq7w+JqlSsUeL6XsRAcnQgOkUyzwoXj48dHHicZFm/EKTHYh
	NDjuSkArnpsjD80Y0sEnou+5kLgYbrk7uAulIPBTpEagHF3Yg/X+GXSwTkzKzmg5FfrKTv2ebbl
	/oD+0Na8=
X-Gm-Gg: AZFdTZdK8HPndqv9JKlU2OkRh9H47BUHn1wwOsjklSD2aMLbbeSJAVIjZq3m0L1t0M9
	i5QBNoSvToykY968hIvUl7pREG/46d68AVjSJi1duPELgdOq4+4N7oY3xYtBUoafk1EJ2y82yn2
	rF1Mn929moQSmb9EZ4MjdPJvAjp0g0ptCA0rO/UQcRWwuaPsP1aBbKsgbNNjiZHqjOAT5C87LdB
	4cIFs26D8Hj41L46I1LCfX9dJbm/pEatMXfVjZToZuQcrJWPI0jcT3GTTVPHXZ9hjDtMFD5+5So
	tJ5gE+eA74r8E87c+CXJinzejCIvCa3Hi/uiWSUNQaaHpoPLR2Y2I3iLUkRGtQbMu0v0rN+FnUO
	M9XFpc8kS59mh9XDM/IJuozioNpfLNI4kSAU7HXIVW4kC/KFkPRhdfLOg77IzAg5OYOUBm91//n
	isHbEjsHj0EhvyiXMsRd2hthVX7XWNWbn2CDevPQ4wobqPhCUVPhnwPSwN9ZX66LmzTHXNl0JN8
	RUDjNxSc1QCKKl9l7DnG1qvCaySyqbx47oHxBih8kOEb9zFRvp6J2dSZhSHD1PNXPp74PJkfOtM
	ldQO7dZfCq0THFy4gM1/tB5AhlK1ShfAeO3jyIKW9w2mUs1slkcsLETkJMhu7xrSv+/mwSHWU7T
	jX1PhSYQ7FQwRTQ==
X-Received: by 2002:a05:6a00:2ea1:b0:8e3:d19b:c857 with SMTP id d2e1a72fcca58-8f08e079ebdmr1229366b3a.58.1797401537005;
        Tue, 15 Dec 2026 22:12:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 17/17] rdma: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:30 -0800
Message-ID: <20261216061203.430016-18-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216061203.430016-1-stephen@networkplumber.org>
References: <20261216061203.430016-1-stephen@networkplumber.org>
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

get_port_from_argv() only checks the first character is a digit before
calling atoi(), so "mlx5_1/1x" gives port 1 and "mlx5_1/99999999999"
gives 1215752191.  add_filter() runs strtol() to set is_doit but keeps
only the flag, so rd_doit_index() parses the string again with atoi();
the two disagree on "-1", on values past UINT32_MAX and on "".

Use get_u32() for both and keep the converted filter value.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 rdma/rdma.h  |  7 ++++---
 rdma/utils.c | 11 +++++------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/rdma/rdma.h b/rdma/rdma.h
index fda0a45c..f9d6c91b 100644
--- a/rdma/rdma.h
+++ b/rdma/rdma.h
@@ -41,10 +41,11 @@ struct filter_entry {
 	char *key;
 	char *value;
 	/*
-	 * This field means that we can try to issue .doit callback
-	 * on value above. This value can be converted to integer
-	 * with simple atoi(). Otherwise "is_doit" will be false.
+	 * When the filter accepts a .doit callback and "value" is a single
+	 * number, it is converted once here and "is_doit" is set. Anything
+	 * else, a list or a non-numeric value, leaves "is_doit" false.
 	 */
+	uint32_t numeric_value;
 	uint8_t is_doit:1;
 };
 
diff --git a/rdma/utils.c b/rdma/utils.c
index a85e8422..9b3c6e8b 100644
--- a/rdma/utils.c
+++ b/rdma/utils.c
@@ -92,7 +92,8 @@ static int get_port_from_argv(struct rd *rd, uint32_t *port,
 
 		if (isdigit(*slash)) {
 			*is_dump_all = false;
-			*port = atoi(slash);
+			if (get_u32(port, slash, 10))
+				return -EINVAL;
 		}
 		if (!*port && strlen(slash))
 			return -EINVAL;
@@ -138,7 +139,6 @@ static int add_filter(struct rd *rd, char *key, char *value,
 	struct filter_entry *fe;
 	bool key_found = false;
 	int idx = 0;
-	char *endp;
 	int ret;
 
 	fe = calloc(1, sizeof(*fe));
@@ -181,9 +181,8 @@ static int add_filter(struct rd *rd, char *key, char *value,
 		goto err_alloc;
 	}
 
-	errno = 0;
-	strtol(fe->value, &endp, 10);
-	if (valid_filters[idx].is_doit && !errno && *endp == '\0')
+	if (valid_filters[idx].is_doit &&
+	    !get_u32(&fe->numeric_value, fe->value, 10))
 		fe->is_doit = true;
 
 	for (idx = 0; idx < strlen(fe->value); idx++)
@@ -206,7 +205,7 @@ bool rd_doit_index(struct rd *rd, uint32_t *idx)
 
 	list_for_each_entry(fe, &rd->filter_list, list) {
 		if (fe->is_doit) {
-			*idx = atoi(fe->value);
+			*idx = fe->numeric_value;
 			return true;
 		}
 	}
-- 
2.53.0

