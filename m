Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280021;
	b=Yxuke+2drOyim9vZFuhJiKPPnzSy5EZhjccF0EURU2oXLE4dT4RX1mlgBUzU/dYQGIqY
	 0jmV/P88lnriHIB+sjrzwf5e7CIEQ4soVQ46K0yliOpt16P3OhrlCU+0YB3TRpCM9TaYe
	 XpZHG7jfSZ+j6ZwfeQzXLU5PJEpkoM4k2fx3J4if3s/3SHpS88FZppHrVv7Lonu7SLLo4
	 pHOQMn0/7icdoz/k1i35i4DKdzzn+4h5T02XSpFP/ILHxIVjsxWHEshQ7seDElcyxFOrN
	 BBeQjFQfcxAVkQNFJXpleTS9Y8kIo/kMPlTYdQ6ycVtfyE/kx0qHRKNoyKclCJ04kgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CT/LGwM7lOub5sMnCJVZVPY0J+yDHtyq3ateV5DmPv0=;
	b=WsOR2wDMXxa4l8Qh/zFcsTr4pQJlkYiwXsJdsuH/4YIUvAnVVwqBLKVt16wlLizro03p
	 c5HR9j5Pnb2guoKG/rh69yrdbU6TUTGHarkYTykv74Mi76xBmH2inH2NMbV/LKV/SiWfq
	 e9u+f7zi2Res7DhU85qBTefRlE/ceQMEh8vJZh6SjPNB3yetdOhRO3IxHzxT1EPSzbsiy
	 zDeKNTScMZ9w2m1RB3tVzdPV6npBSzLhX2HiwSS1bY41N8p2EVHi+ubna0NWKxQmAMZoI
	 +fM2GwvlQ3B44iX7DRfIXNILIpOASxJn327xmEBTkKvrUY0p/NlNUCYJ7IQhhVGDnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEIXFQSw;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A47606A33B
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A47606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEIXFQSw
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11085418eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280020; x=1796884820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CT/LGwM7lOub5sMnCJVZVPY0J+yDHtyq3ateV5DmPv0=;
        b=PEIXFQSwUDg91HtdkMpdvdS3OjfJckyWOlvERce3CZ6gR5eey4sg8uSkaCyXS4pgVO
         osN88iZ/LShIg49BL1Er6OhPHfiOauWKkRA7xDXHwalnzuAFo9DpJUVACEyJl7uEpWlC
         78n+81tPbNzK+c7ElBhOBCN0fPHCZ9CAQUkpmSaahl0f5KBIkUqDnAcnMm8kUZ47axja
         IH4BYcYio7u2vheN1Iwf9kD8dWoZYb++Ud8gWrxvHrXcBD2cHJ6WS7J7kXZIrwV6JReR
         GhtDbeWV83jq9X69iU/7sAFdNb8fTTe/6tR9Zz0ZANCYhVkB7uycs1UMO9IlpYMpV+a3
         NmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280020; x=1796884820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CT/LGwM7lOub5sMnCJVZVPY0J+yDHtyq3ateV5DmPv0=;
        b=Rm2i6aD0LX1+KhZBxG01kEs2wxmSUN0gL6Z1KVOKg1knso/EjH8i2LUrXLa7v2AdJL
         7rV7zaYBEUKzlYon1qr0zo67YMHi58lgAx/samCG/zSXdVAoAAf4qvwVp6qx25C6ebra
         4SbG/fOuPohfyYGoKzg9WGZ9cksF6zYyx9WkXVYDZ0nkcHry9GVCNGmLqfoPdR2rU0Pq
         RjFjjow1HmIjIT5vDHKGr+8MUZgpAdFZ1fjRAGc9q6N3xslcMPf680BpvaqEQD0Rwmbt
         28C6TDP/goycqQDTPn22BCgpBzGu9CXTuqPx1EcrGbs8wUX6qiRahkt0gNdd8AFSczOl
         GQdw==
X-Gm-Message-State: APuU4Z8q8lZeXoTXcIe7ZqdX7QR07MaBBd3z/CWUhcz8qDUTRkdNto0r
	y1S4gn0Cg33EQJ2sqNAjymgB3BsuIWdN7/Vt+/bAMtACWc7zMZivhm+YXtp64g==
X-Gm-Gg: AZFdTZfiWlwswdpJOyINeYInSqwskqbtm9W4OFIntfq7IoypYxQ7RXI1v9xCigh4viB
	N18cyqPFqj2b8JrVhw82QMPyn3zrYkD70emN2+Rkj9LR3fl3rk2yij/49OZR+JHltThWUi8uX31
	FaAIDGrg/3zjTmkiMO5sA3L/jyctuB5QXGCG0VyedENJ+2olSwdOgM0+BviuOCM0v4Fy5VYYm9Z
	ZodoBs4OFUO2THV4KpMFkHn0SH4gRrHbm218JKWifz+WuT5hafZePKqXWAXWxQkkkVyJGm6KLIK
	yqlKGjFpFgo20Rdcu4wPNLfRArX2rOgnZhQgy0KqEhgKccQRE+C+bBeTBNsdNMXgeHEF1/ARFC9
	vlUANVVsXHH/hMsmQtpXsDyrQZGA6UpTPIb4uZq8RSiEuRHN83VxWGSC1ztgMYRMplCLOGe9hIr
	rAiYobl7j0JMuWzDIL5FDBPxXLqjYpdjVZJ+C0zfK8hjc1pZf+0xfYJpt6MrYYeqdhiy9aQUF2X
	cL0pdbAm2Qq9CYANpCT7j4NL3uaVGDzqa0viqo38sO2yN9WaolQ5DN64UyFILurdDN7JR1DnNFU
	1EQ8jlYNrYKNgVFMeMNQPWZLtCyGNYVieGO6e9ICQfygeleydOZ4xVYDLsfFTo5EWPIUCw623ii
	CFR5aV5N6gxahezBvwDqZGdzZA4o3rXfmdLerT6Al/LGy
X-Received: by 2002:a05:693c:4151:10b0:387:27c3:7fae with SMTP id 5a478bee46e88-38727c38792mr7906491eec.30.1796280019949;
        Wed, 02 Dec 2026 22:40:19 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:96f2:cc7b:ccf:89d0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm154823913eec.10.2026.12.02.22.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:40:19 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 4/5] lib: reject a time that does not fit the result type
Date: Wed,  2 Dec 2026 22:40:13 -0800
Message-ID: <20261203064014.2272012-5-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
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

Return an error from get_time(), get_time64() and get_time_rtt() when
the parsed time does not fit the result, and from the first two when it
is not a number. Today

  # tc qdisc add dev lo root fq_codel target 5000s
  # ip route add 198.51.100.0/24 dev lo rto_min 5000000s

install "target 705s" and "rto_min lock 705033s", and

  # tc qdisc add dev lo root fq_codel target nan

is accepted and installs the default target.

LLONG_MAX rounds to 2^63 as a double, so get_time64() rejects equality
as well. get_time() truncates and get_time_rtt() rounds up, hence the
different 32-bit limits. The cast in get_time() is needed: UINT_MAX + 1
is 0 in unsigned arithmetic. floor() is not used there, as lib/utils.c
is linked into ip and others without -lm.

get_time_rtt() cannot see NaN: a string without a '.' is parsed by
strtoul(), and one with a '.' leaves a suffix that is not a time unit.

Fixes: 54e0b2e71d72 ("rto support for ip command")
Fixes: abf70ef494fd ("tc: support conversions to or from 64 bit nanosecond-based time")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/utils.c b/lib/utils.c
index f4bd53ff..7314f5b9 100644
--- a/lib/utils.c
+++ b/lib/utils.c
@@ -307,6 +307,9 @@ int get_time_rtt(unsigned int *val, const char *arg, int *raw)
 			return -1;
 	}
 
+	if (t > UINT_MAX)
+		return -1;
+
 	/* emulate ceil() without having to bring-in -lm and always be >= 1 */
 	*val = t;
 	if (*val < t)
@@ -1722,6 +1725,9 @@ int get_time(unsigned int *time, const char *str)
 			return -1;
 	}
 
+	if (isnan(t) || t >= (double)UINT_MAX + 1)
+		return -1;
+
 	*time = t;
 	return 0;
 }
@@ -1781,6 +1787,9 @@ int get_time64(__s64 *time, const char *str)
 			return -1;
 	}
 
+	if (isnan(nsec) || nsec >= (double)LLONG_MAX)
+		return -1;
+
 	*time = nsec;
 	return 0;
 }
-- 
2.56.0

