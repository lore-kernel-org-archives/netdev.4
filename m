Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109120;
	b=Hji/ey9Voa4pM6MR6ydroXMiorkA54dXiokXjo1SZtrW1iBfSSc4NjpL6XX/7rdhjsLM
	 +vCDU0t/OcLUGKXTBRbJLbyjU/kwwAPK6sjoGWSveKwVx5A2/1VrErDYPVFipxllpK9Fb
	 vlluqfnu1D0XmgCrOdyAwoZwSonmpx9dWzlVqL7sZAA2EPFm2iyc4kzfPJwnX0dwHRPVd
	 ywoE/Cec3kFDGnK1lco1S0swrMRA8P+f/K3WTejBbkr6q6z5owTlFHs6U23WD+ORVajkW
	 jBXjA051lJGZST+op2JhwqUKrRKwKF4Ej1eVszv4wM0VQA4NLkBedz/wneqSRKrbmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UIysCdthm0/b3Rbnl2SWsWYmXyiSv0C9w1/a/22desw=;
	b=3fL6G9u+GHokXq21Pfvsu+/qMN2Hf+ixCW4ETsnG0uQXW3JONJ7DeHJOWjDvd+8brHMo
	 0ZolJ5D7FaPsJ/AnotcpgNsHJUQkk2RcOe2juSfohou/6Zvrp0SCyLQin5KJxwBg9NnDc
	 S9BqrRTKU2cD9elat2sbc0oeYHY4qky7vWy/PQi5hStarAacKG6PUGa4NwwXKEve7d79x
	 cTGjJSsxZoeK+HLH5iJI0jUKBCIssfzN5uZ3VglLtJYrRfpVoEB+an+z4zniHgdObSJBp
	 X4M3huFz0AFlciapLKC8aCFpEHWjcYilJHXcnzR9s+L0MR8gAiHwOk0D+2TXXkbermg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NozEkh78;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C26606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C26606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NozEkh78
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5300433eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109119; x=1798713919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UIysCdthm0/b3Rbnl2SWsWYmXyiSv0C9w1/a/22desw=;
        b=NozEkh78nZU6mVN+iq+udlVtMuybKHetHKDWwmX2++BAFbApLgSu1hwgzTbqGghVfD
         dcSjayNX1y0Q61IZByGe9LlgceG13fxsI/dPocaBGsAv1kY/qokbvD1SM9FXM4ZqCkyc
         Pf6ctbo7np6nR/lvk3qxA40nG46g+d7uZsRKzI7/ssK4gNMYpxAW75G0a/7FI0WYbDWL
         Hiwv/cn7NulfdTGr3fIq6XutrMg6kYWUtVvOCnIZe+KoYzhemUG4t7+XytkPAY78oXwe
         JsKPmJSj2IUA2bUO1VutlBWQpUnSGbyX5zZUmbvBkNtAEzwvBj099iRoOvhgmLB20HG4
         VW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109119; x=1798713919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIysCdthm0/b3Rbnl2SWsWYmXyiSv0C9w1/a/22desw=;
        b=g/yRXnjsoL15LZFs40PvFNH0boKUYCnr89Q3anLn9WTuRvhr+O3UWL7yrUFaU4arsP
         gB7cCAcwJCBNjwgm4dPHEg323p9WcH6HNk+Wm3jkre65dKHWyAS9XABeXeOTbWWvSqNZ
         MDjiOFLX4gXG0x+Pd2/BL8TbqYpfMlxS0R+PPIvMgXFa62vT8rzKjDojjLEpUDzOw9Uf
         +/tJHaKJTs4iWy9oeqA0daMDXtNZOiExBK4rAeclPuO9okjPOxXmkDOwaIMtozbQOH9q
         fGTLsi9fMnQT6jsvZxmd7kE3IEZ3sOjCuRsx9C9sOVOxVciCT5gb0JR2NdPnEfOes0g3
         c1cQ==
X-Forwarded-Encrypted: i=1; AL+hErGk6nLxUN3gKSsDbCU3DNwr4wX6W5AIyrcYNVqO7hKUfhRcsiv7fIfWzQLfA894cZRwZdEoFH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgKi/MTJvyDHk2ilSSkS9XlRQtvBw/+N801l+krQRLxhBO+T+y
	I016zmbuHWWfy47vxYGmNT55IdLvo1qklQoyuczgWiXMjAAw44DX0pfJnh2P
X-Gm-Gg: AZFdTZe2+aRvJRi9hfO/8fkSG9/5x9RyOagLy4gAYRSNmNefuxNxabIXdl6ln+0gBwp
	JQOn8l1/2XElbwAJCuiQBaPekxc40xpbgZIKdBlk1BEcGF2tYXGSDtRuYANcJSgLTdLDOVaj3dF
	EFRnboq8Hg4L5RY6G1VZy2ctBauoaS+7SM1T3N4bLXDeNAEs4D7S2uC+EEf78fYFkYSj5xP3lof
	/Olbit2Y4c/H/MRhsRSZ8nGYq6xVeeMONnd8acPU6sB0rE/9Rbp8/son9wN2SDzvE6z8txvkBdD
	gdylKMC7N3XxuwEy3GtirOEyKFqLlmSS9aQRF3XKWj20BBguuEowDopa2IZTDAjSu9joAwUNr3x
	N5yfJ/iPr9NPjOtRQqYo7EexTd4iws2ciqh6tKZsK/cPw606a/PW39G1kXy3ir95DoadMEN3EWN
	IcKRa9jpV1vkz5lcpifLd3okgY/sAb2tM1bj9F0olGsiPDCuLeSYnVbIBEIAkBH60HrYf6RrDgH
	SBNI6ARZPgTQ+vvNW8/aHRK7H711I4dwrzZxgDU8LGXkkBnsJTJt5eyT+p25WsAnRUS9LuDq7mb
	iSETOmB/FZSV4vqRZCeYg7SuAX08ISkWE6piVCl2FEzFqqrBbyAf1cPs/sLRwCiXKQ0qYvvQsw/
	ShNeeD5zxPBni
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr11257980eec.12.1798109119044;
        Thu, 24 Dec 2026 02:45:19 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm13241397eec.28.2026.12.24.02.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:45:18 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: David Ahern <dsahern@kernel.org>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] net: vrf: make the IPv4 header writable before rewriting the source
Date: Thu, 24 Dec 2026 19:45:14 +0900
Message-ID: <20261224104514.868586-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vrf_process_v4_outbound() sets ip4h->saddr when the packet has no source
address. The skb here can be a clone (for example a tc mirred egress
redirect into the vrf device), so its head is shared and writing
ip4h->saddr corrupts the data another reference still points at. Cow the
head first, as ipvlan did in commit a45dbf182137 ("ipvlan: make outbound
skb headers writable").

Reproduced on v6.12.123 (plain and KASAN) by redirecting a cloned frame
into a vrf device behind a delaying qdisc. Reachable without privilege on
kernels with unprivileged user namespaces, admin only otherwise. I only
observed a crash.
Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 drivers/net/vrf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f803..dcad1b921dfaf 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -499,6 +499,9 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
 	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
 		goto err;
 
+	if (skb_cow_head(skb, 0))
+		goto err;
+
 	ip4h = ip_hdr(skb);
 
 	memset(&fl4, 0, sizeof(fl4));
-- 
2.43.0

