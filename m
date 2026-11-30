Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018186;
	b=22J3kLuANBqha/wOOOlPvRTUD/yRLLxqYhGed9We+pWaweJC0/ZkBBKj3DBj1I4FxkqC
	 yJqMaRqQAxGNojkwGsjAkuN8+nVwADrQ4T/GxqqmdvoS2xq5PsIFJKBbZ00Gg3L3pD5ty
	 3lAPWR7yFm/tbXcfTZaU8z8ynv5M86NOuOBcdr78d6uGAM/hEg24quB5CafYqHy0Id2SD
	 NC1f+vN7eEbY4/YRasYIjR42Wy0UYrJYYtm6K0xeZkZvk9liaJ/JPVz+SzUq2iRuoHOr7
	 ZofqekdtzxwGIREoY5bJ+XQuZ6ytZFpiB98iIUvtv7RURJnmz01PMB9sJ7oG+dFz5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eotZfsXYa2e0mN1AJUGOyofj6cFkkcuWTK+XWrWbRTU=;
	b=5MPwV0GLa+KQwj+0evJB8SjgvJgTjY7tnxbgtO88WSCtg0a4Gn3W9ig42VxlSNgrK0n6
	 6I806P1NP5RI/ib3Ofuaza0bFWJPNqEJadrWQhfOq5x1I1VUfRSPlIjR8XHZ0+Tsv9/nV
	 dbs6hDgwPhXsEgbP10vI1kGW5GWRmjKL9on/eG+Fj3P681OCzXUe66LWhbKFXsn6Tww0u
	 qAk5IT9++dJtDnds/AhUA0i9f6fwjDPd34FoO2QQq8iBFPR1VHSi633BvZthsI23vDK0z
	 vUsOM5867JREpmwlQtvALMUDYvMOdkTejttD4hB0UuqztSb+bj+JYYrL6TrwQkgj6kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upOcb1Ky;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453D6606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453D6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upOcb1Ky
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cddc250d815so3774644a12.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018185; x=1796622985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eotZfsXYa2e0mN1AJUGOyofj6cFkkcuWTK+XWrWbRTU=;
        b=upOcb1KyjDdtdTRie4ZrsNBnDaO0trRFVjvk0o1siDK6zArrWCBIWXmnE+7TowiquC
         BNFgnfstE9e+ZeadswrWZL4aOd9yZkCbrY4cVIW6x8eXGpRKt5NPHnZtIlaSFW7cxJnC
         wu84ciYIZPbJ1/cts+LA0wGMNsRtkgtR6q56zju+xWhBR2QNwEX2vc8DvXP8H5ISrO7y
         KalmNJlF7uTaqIJkGShKJiz2xF/Qqat0rZAiQU4gtJjGu9rm2q4lIeIVOjkKPukb7nIt
         vl3byBMcmKqQZVHIOlLCAGWGS5/XgfNYQC5rhR/khwJMf8ITPERFLSwm3odObzZEensZ
         QyOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018185; x=1796622985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eotZfsXYa2e0mN1AJUGOyofj6cFkkcuWTK+XWrWbRTU=;
        b=c6Tvzns4rbHeNxLg/ETtF4KibHCPgvpPpPjsedejMRta/2t1kCZ/eweC6zbMlfH4de
         6Mz2A0O7m8sLECfo/bjc/fleiNpTlHolFf6VdSgTFIgYKVhYqkfsE4a+Hs8eh/clHFqe
         pR1846pOiErtLm515a6mUrYvU85NU9IawFHujklaPAVA5EeJiL27fXk69rwptl6Xcs9X
         dGwX+Fml0qOEA3il7FnFy7qY8AtYI4c0lW4mxfU1SzgyEY4nLv3wCKXpCfsh9LzyLN13
         D6KJSf4x+R4tz3OInmiESnwlKCmRnlhU0nZqUfdq+F+2hz7rswEu4FnKXAPZXNTTeTtQ
         X18A==
X-Forwarded-Encrypted: i=1; AL+hErGlXKEpB7egdsqS96YbSivM76x+nHHvC75B05TStRAelKTqTa5hRJ01o1IC30ha0tzpdamjrwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/WpZv+IBxSchBD3dDFZK9ccUTGCB+wlUEnhn+BVXOqNG5d5xt
	PT2r4j3hkyw6j9z14bavggLKPTS9mZ/JaLRxdI00jcXjOj9Vc8rWaBsI
X-Gm-Gg: AZFdTZclWCF0c025hbh3lOusc60F/zc2MIfw/HZLbR2yPgJSSpql+TDGsGq9vH3zt+l
	ho47iLV3Qs+nw+NOml4BBi8aJp5Rrn+qLNMypP1eUfE16HD2m8n5UDTP7Hq6sBEM/qsbZ81i/j5
	yvyenwRtvzukpzSaFP410iA0UlEzBdxz8whnGZdDHu3mzccUjXKPIIRohDftdEVswHHH3q0QWuF
	EZoEaQOxyg45naVCV2ljfxCgh5Xf1NnMTtzr6a3dVPv+8XnudHhj/6VYoCUJzFSfYvctFY5d/CR
	6Nu0O9aU6rRLD7bkKyQjyouwRIYof9BD1C7PRYNHK7Mii7qmbQZkRjx3ANoeeq9ro5kOY5SQtq/
	RARdCZYc5mc+hGY7mIfVxPhnDl/FAQJ3aIAaVjDUZoHxWUhF4UMWhoFJDYf9nnwPEaNopMbT55h
	quYJwGiGtl557xTalYUPHSCeZm/2vBjLQ9lnxYkzkXBzKj05kjJ0gTAHIqsVDRrFzkS9VFN9kdJ
	hmFui3/XfdGtjx9AFuIgx1YafcKwuPwcaTqIO/LOIndqITKUAAwtsBmxv1YXRAaLaAono/Yj0+h
	041uZ7nx4mTGdMJhrmmdzkenEuGdAdsO2hOJR7K8EOVzROLX//y6fZAGHG1UqBI+Ytqd8wzu4dv
	wAQHlBEjECd9J
X-Received: by 2002:a17:90b:2b50:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b41c98245cmr31736113a91.62.1796018185515;
        Sun, 29 Nov 2026 21:56:25 -0800 (PST)
Received: from d20be28ee783.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm17578233a12.3.2026.11.29.21.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:25 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Dmitry Kozlov <xeb@mail.ru>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 1/3] ip_gre: clear the optional GRE fields in ipgre_header()
Date: Mon, 30 Nov 2026 14:56:15 +0900
Message-ID: <f47cbe20b0581760174e281f0b457d2cd8f57337.1795755931.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1795755931.git.kyuwoncho18@gmail.com>
References: <cover.1795755931.git.kyuwoncho18@gmail.com>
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

ipgre_header() pushes the outer IPv4 header and t->hlen bytes of GRE
header, but fills in only the IPv4 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/ipv4/ip_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index 5485586fa0e6..84dde2e16f18 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -907,6 +907,7 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	iph = skb_push(skb, needed);
+	memset(iph, 0, needed);
 	greh = (struct gre_base_hdr *)(iph+1);
 	greh->flags = gre_tnl_flags_to_gre_flags(t->parms.o_flags);
 	greh->protocol = htons(type);
-- 
2.43.0

