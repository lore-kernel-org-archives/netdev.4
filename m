Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621524;
	b=EkmenyWc5pW8bn3kP18rTt9jusl4/NVeg4+aUHD1pIEFiPNTfTjWvg6V4eNZlXHtgw9l
	 CLFuZCPLh1C17pyUuXLtn+VwPR+sN1eA4jprmScci8oowjBXR8FTvntLHQLctrEHB6o0f
	 X7LHR9rzcPBLvkPNsKTGEWV+d/GP4Vk5Bot0u/uSO/kv2965Zr+HD0NT0TNwGCZYwHY2x
	 dH0WcWNbkEaQH9v/AxYSoZOAmhwBXLJNGVLvT2/1TrzDvlDiABllg+G02ddgfdUnH4ohU
	 oXxFYXCHZh54Imd2VolHhyXih+PTtAWACEzbrNjB4uD//070TyUe9JcrS0dmkTTUMfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jko7kmbXh2Ofxx/31Emgz7r5oo/CEo+Rl+ZrCifl1Jk=;
	b=OTWOgaRG8cHdVsFafPerB4ye8sOTntOjj/ywn/mUaX3ks0h/WqT0nMmsoDs7Bv1GibUf
	 PGwhXunL1+6BJiPpIPUKycbYfay7H4zG3L/5zfmOsnnrXcx8H9GOP3J9GphMWeNucyHoz
	 8u5h72uVPdamUkOxI0S3sziXer4o56VOgftgCLvQ8AtkcIv8fa5VeQhmo4f2Nkf+l5jaq
	 De3EPzSq067QpIM1LQ2g/gIJTiF0UFUYJk7Czb+ylMyapMzoHDa/fzuUTJGFusj4Wdn9O
	 YcWUPiEpziAxHIt5REJFE38VtZyOMWgu8dZor/NA8LYev0ePJJLS9W/sXJhSy9rfgKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=KpRp6iQz;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37D8606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37D8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=KpRp6iQz
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so2816070eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797621523; x=1798226323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jko7kmbXh2Ofxx/31Emgz7r5oo/CEo+Rl+ZrCifl1Jk=;
        b=KpRp6iQzR9K40mZErFkQBL2qEfVtWBcH4o8gQsyMyq9GtsilXxelGZzcjYsqKETO/l
         mAR2qiMFFQaAWSMmpSeAvr1f9hqUwi29XpHwOgfyj9ccqrRABIWdtgPna4YoV7fJYC6W
         156JULauMm/duArUUy7BHDvS/EWYcz3wL9oUt0H/5i7An8TifmcF39BKX/XxnItQ7et9
         TlFEpNbszAKI0uQJgWZGtjbdtXabpTJ+h6eI15xT2KFOYhNiUr+zM8kUbggjXaTSkzE+
         6sGUSK0Md2v6LHSGcIeIC4t6gWDIRgGYKTvDE/qlhiZIzyxCRZK/P3udxd2V1WlHCwt+
         mQKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621523; x=1798226323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jko7kmbXh2Ofxx/31Emgz7r5oo/CEo+Rl+ZrCifl1Jk=;
        b=YjBZ1QJrcD0B+jLmaU6A+lKb35vzIjeGyi2qloMMzw1OPRauAIb0m2wSNBcBGJpNoh
         8ZPeqL+FLOmT5NuzfqN1Dee+OyPKAa6o/L6nwyIvLjZpx6Bbtmp0RPYIkQ3vKgYURPd4
         XBJpfPnjNkcqZitrpw3Z453v97z6wSue+PktGdWkLUpKWeVS01KzOscu8UzJMBMZK2Qd
         Bod3YpU9TVKF3h2G2Zldn6KWlIgtbqt0vp/m47iI3sga8UmMNxiScJr0PID1dxWR8FLt
         rOUyv8YJ8Y3lCf7Pl5cp1f7kTqcRf396nzyrK230pwUAtrJmART1k9YjAooGqL4tzt9K
         hWqQ==
X-Gm-Message-State: AB4q+uFGq+k/hYmTR5G8sZ1RoIPHtC6pRRvYnYH7CJ2ATTt2vpOIXWRb
	gaFAlxL3KQtjyc7+YFAwYtCT8ZxaykhhJC9Mg0MxM2KhEhglU9Gfyf6EPHu0PzGVQg1A6GXP11c
	/w/zdCw==
X-Gm-Gg: AZFdTZcdkZvrd/V6CvCHkvve/7eo9XY1RkSpiOw+JT7hEtG+PmBuNuFv/m3CBCmp+AK
	xzqnpHObk0PEGTY9J1y7YPauOZl30pjK1dp6V4roN4PwG189seGh8hrszL/chtitQ7AoXYz/Ji5
	vYb0ijyAPA9OyW07GTndJtOLPeO7X5KTb4I3bISUqjY6BFt2qGT5ecRTlBFwlTO2XOpym0P5nv9
	PhLbrYPpMQsu9QEMdqBzk8H2QTC9yKdibJZqqPOYuPP+x9kJea20ArTB1l6J3aCbbcdgwlRAzSy
	VDDMllL/SeJWIZ51t8Hd0F2hC0uTDdbQfnTCJKD0j2lq7ZO6GHv5v1wNYHRMYl+glJC4cvjOQt4
	jA4HSmJX4UsBI8qgFf9LD1otfR/kBmlDKNdNyIyWPNpmNL4QDoSMcClU5X1YrnD/7WZTZOaDXcG
	mrQy/VlZRYk6F4Po4xFPCeDmkq2pJ1DQlo7BBbAuXdpF2gzzAQTN1KbQTkrWwgJQs/wDcfPhGnr
	iKPdjrSbyfoykKk8XXYcem1fSZnKXryP1sv/AQrRctE2WmO9P5wI9SKkdxj3lQhc08NzGIv4hEa
	lqjLL2Gr52/iS6xcXzdHHDe+aQrSinxpPqH5L0KoZOP8Z8NOxSZn9UIuew4=
X-Received: by 2002:a05:7300:72d0:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38a84dd0d7amr4164775eec.25.1797621522591;
        Fri, 18 Dec 2026 11:18:42 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([155.94.157.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm13192863eec.29.2026.12.18.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:18:42 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org,
	pabeni@redhat.com
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	vega@nebusec.ai,
	x24n8t@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net v2] ipv6: cap RTA_DST and RTA_SRC copy size in rtm_to_fib6_config()
Date: Sat, 19 Dec 2026 03:18:36 +0800
Message-ID: <20261218191836.4000637-1-weir@nebusec.ai>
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

From: Zixuan Wang <x24n8t@gmail.com>

rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
(rtm->rtm_src_len + 7) >> 3 before prefix lengths are validated.
Because rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, a prefix
length > 128 causes nla_memcpy() into the 16-byte struct in6_addr
fields (cfg->fc_dst and cfg->fc_src) to copy up to 32 bytes,
triggering a stack out-of-bounds write into adjacent fields of struct
fib6_config (including from fc_src into fc_prefsrc regardless of
CONFIG_IPV6_SUBTREES).

Cap the nla_memcpy() length to sizeof(cfg->fc_dst) and
sizeof(cfg->fc_src) instead of rejecting prefix lengths > 128 in
rtm_to_fib6_config(), preventing the stack out-of-bounds write without
altering existing RTM_DELROUTE behaviour.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zixuan Wang <x24n8t@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
changes in v2:
- Cap nla_memcpy() length to sizeof(cfg->fc_dst) and sizeof(cfg->fc_src)
  instead of rejecting prefix lengths > 128 in rtm_to_fib6_config(),
  avoiding RTM_DELROUTE regressions flagged by Sashiko and suggested by
  Paolo Abeni.
- v1 Link: https://lore.kernel.org/all/8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com/

 net/ipv6/route.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73ef4525..93c103b9ced5 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -5285,7 +5285,8 @@ static int rtm_to_fib6_config(struct sk_buff *skb, struct nlmsghdr *nlh,
 		if (nla_len(tb[RTA_DST]) < plen)
 			goto errout;
 
-		nla_memcpy(&cfg->fc_dst, tb[RTA_DST], plen);
+		nla_memcpy(&cfg->fc_dst, tb[RTA_DST],
+			   min_t(int, plen, sizeof(cfg->fc_dst)));
 	}
 
 	if (tb[RTA_SRC]) {
@@ -5294,7 +5295,8 @@ static int rtm_to_fib6_config(struct sk_buff *skb, struct nlmsghdr *nlh,
 		if (nla_len(tb[RTA_SRC]) < plen)
 			goto errout;
 
-		nla_memcpy(&cfg->fc_src, tb[RTA_SRC], plen);
+		nla_memcpy(&cfg->fc_src, tb[RTA_SRC],
+			   min_t(int, plen, sizeof(cfg->fc_src)));
 	}
 
 	if (tb[RTA_PREFSRC])
-- 
2.56.1

