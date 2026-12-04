Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369715;
	b=Ug6ap59VangOVQLOls7rYfblalCmcnZ8aC2nm6TCCNFQpuQeyfRhmjUBDym/yc2mC3EZ
	 n1c3jBt6d1hbtqGdQpDBe9krDNO1ujcW6hKxZgw/b14fBXBb8+j73HJ5EsqiNc91DQw2y
	 dT7qpFRH6E5t3may7wEiygLfEZGwgy3JrJXbSDasH7oI8Q38r+2cqtXWtj+EEf72WYFr2
	 Z/3YJO/6bZZFdCIPyXmphWWs2P1aVta6lmh3kXiaEJPCCdyK4QnM3AQYoWAe+IXppYak0
	 Lo0aOq/CjPWJijT0Hwz8IhinO+IlaPUtWEQ65nt3Bh3ieb7wRXQ24fFF9HzX495VTTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dRWDtBSiUQHtJYn+QB8spqRKYtg/wNlQGnos1gkyoF8=;
	b=3ZqRFWXVJmX88cuBHKJwbw+Elwk0lZHHA4EcGwcaAGvoa30nTwFDNQnwm6NaBodgGXEL
	 QL1zIekG0qlisTA1veF4gEODtWoxJ4OjC7qJ8llzte/aoV2MT8yeT1bdMWaoZqN/gZxqQ
	 /gGUvCeZJ3wsoXvU6QwKbo5i+OPVGGAojLsy4KLu1sjOzzvZFZngHcUs0J9mmGK677FNy
	 j0u4BK2c1ssSbhgfYtMB3SepS31CoOlO5iCz2ERfrlIOr0H0P0+GpYgvTuOyx3tmNPADv
	 UK9NzcjwIs7IXcfLSCpl0w12BC454+ic5dCUVOefnhWRQai9/q8+5y5UspqpCpGq20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PTTfIwGf;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B068606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B068606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PTTfIwGf
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so420288a91.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369715; x=1796974515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRWDtBSiUQHtJYn+QB8spqRKYtg/wNlQGnos1gkyoF8=;
        b=PTTfIwGf6+JzfIN4TzOL1HdbKIIqjci3qOfg4z6nSscnZdLhQ42FJb/cpFsCUOmx6w
         F3HrKwsO2/47VuDcz7IUTh/zNyycgoOQTLC9PrJlM1iH7MvYX3Attc/B6lFDqtRUqNxO
         SbxbA0TmCc2P+4AkBJqZzvtFV1HvmNna5p2lNy1Ga32eS5nMwGHJ/ZSs8xzySKTTBN3n
         RSJxqK6yC2gLegrRlCO2Q5EW9DwHlKUtFkV1uKqLHUvs0dkwD7Ot82D2Xcn3gf2ZsWMX
         nuAL72UYy25EHShjp3jtjpMSXtniwIZREqg3iMEB2g2BEY1qGK5JD9o5vCVu7j+xnJ13
         oH0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369715; x=1796974515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dRWDtBSiUQHtJYn+QB8spqRKYtg/wNlQGnos1gkyoF8=;
        b=tNwHKc8rVDYYqIPsLKJngrAcMvZMJn3aafg19/4AH6FVD98tKGzFdYDyrxJa/gMTck
         at/+aj30mr/kmK1Fv1cn8OPhnZr4EfL+uc13Zs5z21ZIoR2nzqC/PGXEjMspe7V5pqNs
         xrbA9Z1B48DIS5sdmnh+GRwYeg5dZKIQrs0jI8sKm/VH3xjRs33zOqk02iKjBy07/eyS
         hSdBhqwAjEtsh6/IXnicz39nGkYQnG4lhrO7yqAUuJ7iKm8+UFdtdZnU9dRd89k1wh3t
         BiF/Vh21ylgVsXbEusGwdx/sDTGkypmHzqyAz2LX3igUmQNTztgPwiCSflaWOI4pe6pf
         HnDA==
X-Forwarded-Encrypted: i=1; AL+hErFrx+WNzUn2z7U1GQQV5Qa9InEDczQQY1w7jQSzVWkLPKfctDC1w2cGOJj+w5UfJJ2Z+d10mkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MQssxFS5GRushfD5Hr560D83ohrOaUQqFm1QBDMNKItQAMrsm
	fJlYkrjnZ+l9IVRyU8Ieq6qHZ1aMEqLjPbPTEkigFM8jR5Uy3MbF30PTTTQclAhFTn6SP4mY83k
	oSxokUisDOzHOrbOtX7v/qpXlUMtTv80jAp65Lk7LOttMJIuM2kgM
X-Gm-Gg: AZFdTZcEa/044v7qjvYI1hQxCSaw0tANmd0Yc2CDMhh8zhN/yiuWGmE2a4cZvrqr2KZ
	kA/FbO0I2OQIcSR4hTQd3KD3swjIyqb3JCyuAUrRspIibHQSEIl9jzR0CM0m2WcabAX6chsqVNp
	hHRx4a68fsOMkcUE6+jVaIHtG3yHd5amrolNjMl0ZJFBrK9KVIw2q5IzNc1eAwRA0NDZ+7crV+K
	nIrq2FfZAKqGmqOLmM7kvF9du/hqcIt3xfbSoW37DAUcedZheR2YddiBHQgz4BKVhjhem75LcmI
	khIEePwfi2tQpNKmA6OGCMqBnbP10EgL40dBV5ZzbKZ1HrkQ8ZzZo47jBXnwnrEv0GVeoJPBOec
	KUhK/XGBMNBdt9q+1usHUWQAIwZ+7PgywsoYFOphNvi5asw==
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr846532a91.22.1796369714739;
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
Subject: [PATCH iproute2-next v2 2/9] lib: range-check get_time_rtt after scaling
Date: Thu,  3 Dec 2026 23:35:08 -0800
Message-ID: <45df1db1-fb2f-43ad-a3d2-4740e31675e0@mid.andrii.net>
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

get_time_rtt() parses with strtoul, so "-1" wraps and "4294968s"
comes out as 705ms.

Parse with strtoll and refuse negatives and values past UINT_MAX.

Fixes: 54e0b2e71d72 ("rto support for ip command")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
rtt 4294968s: was rtt 705ms, now "rtt" value is invalid.

 lib/utils.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/lib/utils.c b/lib/utils.c
index b23d8dd5..62e4887e 100644
--- a/lib/utils.c
+++ b/lib/utils.c
@@ -260,32 +260,22 @@ int get_float_min_max(float *val, const char *arg, float min, float max)
 int get_time_rtt(unsigned int *val, const char *arg, int *raw)
 {
 	double t;
-	unsigned long res;
+	long long res;
 	char *p;
 
 	if (strchr(arg, '.') != NULL) {
 		t = strtod(arg, &p);
-		if (t < 0.0)
-			return -1;
 
 		/* no digits? */
 		if (!p || p == arg)
 			return -1;
-
-		/* over/underflow */
-		if ((t == HUGE_VALF || t == HUGE_VALL) && errno == ERANGE)
-			return -1;
 	} else {
-		res = strtoul(arg, &p, 0);
+		res = strtoll(arg, &p, 0);
 
 		/* empty string? */
 		if (!p || p == arg)
 			return -1;
 
-		/* overflow */
-		if (res == ULONG_MAX && errno == ERANGE)
-			return -1;
-
 		t = (double)res;
 	}
 
@@ -307,6 +297,9 @@ int get_time_rtt(unsigned int *val, const char *arg, int *raw)
 			return -1;
 	}
 
+	if (t < 0 || t > UINT_MAX)
+		return -ERANGE;
+
 	/* emulate ceil() without having to bring-in -lm and always be >= 1 */
 	*val = t;
 	if (*val < t)
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

