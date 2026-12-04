Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369716;
	b=3AqALuHSgRPY0Oa35f2eGPQ8dxX5jU4mNRfqeDfCdIMbXzKtRm7CtsCWo3I0qGGTQRGC
	 6C7BG7yZvhawHz7C7ZIdpZfBaVBMotKUUW179llzhOm/xqZRoEdFgWxl9+BW6Ra3a5WM6
	 OoMrSR817Fk1dx6z6ipDmactFYakNbnPUQp2WwR1N0eaZq9SHCsSK52wdkP/vT50VwmCq
	 ncPnUoMGxgQ/4OtmQHQ1+NZYKZ9LQiKMnxPZuw/xeUlcx+UIy/JEarXKnCIdc+7OzeCui
	 3OEtaKuo+gE9Xfj7Fcfr1+fpowpwXJ09w9lo5uzSqTacm2lqafYNMClm4G0cW0t7sHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1ZiL/jtRjxnpG9tRQM8Jzx+hbgQIih+cBQAKYmSYL48=;
	b=QE6G3ctPIc0qG4lkaK8cCcf/lQVOfcqzs+uZ6QyLVvPIhtzrxBJMcNPk9zXG9SkXrFRF
	 7aZEhw1Tu+kJZjxY2ButO1GiPEY0mcsOBwc/CHjRtEsK7W8W477ZWUCYdsXEpwWI3aT4u
	 4SOzGUuW6aAeFu38LDYau4ViFFpiGWWF/eA24x9bKYufBsztaRaQaY93b4Dtv6EFavXpB
	 qKgI+1F7s65Izn3QObFt3T+WbDN6XeiVj+vdVwjNLPFtTL7SxjbUaDKhCqUxKXKcWwYAQ
	 SJ6va+7cZI2Vk3aj+bHYKkopTNWnq9Rfrzy3arVMxODNL22LEnJDMAS9tjuFUeo1M5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Q0WFqEz6;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87237606A680
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87237606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Q0WFqEz6
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so259342b3a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369716; x=1796974516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZiL/jtRjxnpG9tRQM8Jzx+hbgQIih+cBQAKYmSYL48=;
        b=Q0WFqEz6ts9ZvFWZwTfUl4G/+2K20m/sds6ji2sAy9hlTVywSbZ1fakedCn9mGafN2
         M+u+qS+OWJxRAr4FhF5PbojlxgXPz4p7vYO1LyS6VKkPQ3mSBAXr3FMrPXQbH2wwyRMC
         EFNV6z1zcqNbpOXb2Osn2+ns3CjssaO6zgjuhHjH/4piyPZzZJHxfo3hulHczeJLXJfp
         2+wbvv8qHFuvfHCTvvoe7Jtnc9UZII4/tdGNcv2e9ryzeB+NudoiWxQG0N2PxS4Kbzq8
         aM6+4/RtIpKqPETCkKVBggLnlNZXRv9V2dNuVQ/d7Mfjsl++U+pSuNjjt6Y1zFuzWg7h
         kIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369716; x=1796974516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ZiL/jtRjxnpG9tRQM8Jzx+hbgQIih+cBQAKYmSYL48=;
        b=ctNly+tlAKrENYPUtz2BiDoRB1WYoJE7y6ZYyVjCAPRCuLTRO6BDJOjfCwYBS6K8kj
         MXO8N+2GqWvIk8w3IjmOUV+Hz7QHO3XA813KZNGLUNFozld0kIs4rrl67kTPh1UCf3RY
         uBLDvYc+ktK3yJrLAxeyXm3BQkAXDAPpj9sua58J59V7PTQAcxLMFaMUSv/I2LVR9+nj
         sch8UJRfdcahKtxok12ysp6NcnwR/UW2WIUV/5Rucd3SBK+gVt4HIQ0W+gzbMRX88rmu
         L03abTwGZuV6dgdph99zsIpz0LgalGvX18KwyVrErR1+cWwbYjFjlFKDek4Yt7io2PLO
         dKrQ==
X-Forwarded-Encrypted: i=1; AL+hErHqs05Mvj+0CqrJimeTRdxcFArVjsDDx9LOilXDvPppkFBF8bh8p5CFu2uKavsz7zhw7sGN49c=@vger.kernel.org
X-Gm-Message-State: APuU4Z82lHtQDDTa/YcVSQamVzaouaBkIg35gjAnapLuQXqC5VnhDDIl
	t/biqTpf4i2iGgaT7xxHa7V043jXEMIu+yR6iIChw0+dxdChF4LeYMWX8aXUbkemlipn2Nc6OWj
	r5JYinzjGhwoA4fkAhbJmNFrRvVabOFdXwrVnRzdGcZ187Wr/tHVg
X-Gm-Gg: AZFdTZdRwuBCvsy4eatJtT5YhZWR2h3PF+ghemlPN/hJWCPBsH3cypeoPARmYtlrXKK
	pe2P8XFU7aoIe4Hg4ks+1EhLwGMBD8s0oE9dLIIKJP/blSxob8P5CL23gDaxOFuImOWZhr4NJ1a
	xgb95mxL30cPdJNFVYsJ+SpYwb6ZX3EJ/6kTDONIaXL29T+Hkmo19RarVmDkGqLBUAhwUC0ykNJ
	ifyzZB9SMsqsfJ/38PKBSkRswadgnHtOYocFGVtLP0cJR99iTia2J56+J6NO9g3rfvJHfGHGY8x
	kauLV1lTZ7PhnKXeQaFSRl3cgQOITMe2MjIWBI5HdsBwbyG1XfixrmbyhQU+vdrTwNdCB6BXZsj
	bO8eYhvbznBu7k4NLV2CH2IBd8SXn/0jUFoQtMAvQ+8ZFMQ==
X-Received: by 2002:a17:90b:3912:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b5e06628a3mr946469a91.26.1796369715830;
        Thu, 03 Dec 2026 23:35:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 5/9] tc: tbf: refuse a limit that does not fit
Date: Thu,  3 Dec 2026 23:35:11 -0800
Message-ID: <cd26c3fa-6eed-43b1-8e6d-8381256f938f@mid.andrii.net>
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

tbf computes the limit from "latency" in double and stores it
unchecked, so "latency 35s" at 1gbit wraps past UINT_MAX.

Refuse it instead.

Fixes: aba5acdfdb34 ("(Logical change 1.3)")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
tbf latency 35s at 1gbit: was limit 80042944, now limit out of range.

 tc/q_tbf.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tc/q_tbf.c b/tc/q_tbf.c
index cbe11025..60c0b6d5 100644
--- a/tc/q_tbf.c
+++ b/tc/q_tbf.c
@@ -13,6 +13,7 @@
 #include <netinet/in.h>
 #include <arpa/inet.h>
 #include <string.h>
+#include <errno.h>
 
 #include "utils.h"
 #include "tc_util.h"
@@ -208,6 +209,10 @@ static int tbf_parse_opt(const struct qdisc_util *qu, int argc, char **argv,
 			if (lim2 < lim)
 				lim = lim2;
 		}
+		if (lim >= (double)UINT_MAX + 1) {
+			fprintf(stderr, "tbf: limit out of range\n");
+			return -ERANGE;
+		}
 		opt.limit = lim;
 	}
 
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

