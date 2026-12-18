Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584220;
	b=BCqUy0iGnaaTt6es+NvSvaokt5tTOj95fAaIUKj/jMg8/xR4B6zTZAqYYtmL4Dr4UP8A
	 HEVgB1POMTa3g2CfdmNkji/uDkUE63mXYsKY/Wz2V5Dm+IxIcAglcW6c1GIq8Tz8fYikc
	 0A0fX2v6tpf5cPD3WX9p+Fnhm3xX5jnDh7U4o1dj8kXXb7omJBP6J9cHF/VLsWoTz6Qnb
	 JYL03ASiFvBuYDamD8UWDF/6QYochAe5pb2MtPzuY+N9lRkzful0fDDwTmMg6sAC9az90
	 21882DPPzyxvFPik5vnhoIIrGhG0OH2pzng5qf6WtON3tkp50H4mEZlxcqwK+fjKY7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
	b=4mv1525seHv5gjx2Itfbzpe5quSQWqWPIFrj45x8C4emrOFHawykI6SjGUhvQjunEtcv
	 n5nUr3oVSmG7ImgdwmNa3tnx0H+waA7+ljD/TOVdR5vHgROiJ3GX9HBRppRwDPvQv/v92
	 JLMXspkYMC/oNJAktp1Gj/t6kBwU8PWYqCl6Zs0biXcg5hS63ykey5j+dhbPNj8ZTgKVN
	 yMq9Zv+wSpMIUbcOGCHCUNIuHAcGlkZV4Dzv2+l/zexJz8Fq5V6G8LKcCFETTFQKBn4RL
	 ow9orw2+VHy3USZJXSoOAMHAoeN9bn7EcGijbD4FcgSGHdnjSov/ITSSQ3UOCfR7zWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Xf3HlAoy;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E9C606A680
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E9C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Xf3HlAoy
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso1466728a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584220; x=1798189020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
        b=Xf3HlAoydzbHtJxCDUbTofzcxPomeP164+DogZXx9d5pI2h6HT9QPbRbGpdkEfLcWU
         +mD1c9PR20zNrdLtP8QiVn50Q4mLV0C75nc+sNnSIdndtl3kmAVa8qNzQC4SZ4YDxl/i
         0c0BzN24030iEvz6huTrAzh4jKV8NB0W32Eyhm99Wp1zXqnArU+rZcmvhPIH/uy6NRGG
         3ThU65OlYTv2z8ejxo9ElzDb3SqgkL1IxmX3yDd6mLb8ktUrfR3uUTTJOoRobGdCBGef
         kU7LktjAXj2ZsA7b+WHYeerJYm8/6aAUHt0N0uRdOPqXDe/sYiBQAPMbnZvHaSyppDxz
         CWjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584220; x=1798189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
        b=Odm+gIEHT9/OjPVzegb7QWY9C9ZdGoV/VzD8cSFkMy4rk3tOuHcZ2N6FiJXIXqYD2p
         VsTkwS1cC3TlcjzKgsiAMw9zDrBhN5OR1IWBC3BLptPXwclQegQvsVfZ69P9U1uJCHdU
         9MdMI7MeyqPJI1JrVhWf5BSNO1em4M9a9sfDmXwVUKtBNGIMkNYc3iCK6nm8NLjbR0p9
         cdH69k3eNpdH+DcoCY6ysrrj/f1mjkctIg/XqZoo0q2AQWrgRJR1w4zufO5y0zx8iJPm
         +rjbqWJ4x5GZ5egjkg3upO7crlPmhOh9/LW9KIg0paZj9mqieI1UTamCuDKZtDfblOSl
         ksqw==
X-Gm-Message-State: AB4q+uGbShKTZHm5qAX+WT3b6u3D+b5V1D3vjuTDIlpNsU+y6LXgctcB
	EDjhnOHpe2MDubit2GrmLB32mEWIZZqpztYEB/ldwVh7QocX616fm/ALOBYp7dWCn0I=
X-Gm-Gg: AZFdTZdV+7zG1nTVi29egBiZ603WISiDoogB0GhvyQj/5BFXxloiX/GEpxditPCudad
	FSBOpYZjl9vkqTtChVN8QXddjOqHXCQeU3czBU0ts7oXgBsHJjfY4a2XEqGJ804J4wKhN9lNHbS
	y7fwSmgzKgSxQg+h+j9rFy4s2rZulGvWa7W6zu5NSYADY/ox0Ye7JBY48mqywKOOCmJApn7X5Jo
	oxv6B9uwn1AKBcm7e281t6vnupXNKz1UP5qAfGFW6Quj80HICAsT3fo18FhPs+Z9LLgzqvjl1bY
	aUCZygFng59mFLd3u/7zhSPZILK6JONl91+LoMXqJ8sl77QbUMDhIDRwHbVfkt1nI+XU81udMLu
	VxQ5YV7zgqRX9wRMPHjukCDzkQsIALaeXTS0I5UcBNfJz2aVnZ+36gZSfFo5AHTtT3t4OBEmEgv
	gC5O8VlG/d9hFoUk4lvAob7S/4HxhsUcNDLDXKRpC6BTLgdm4HKn7GykEXaKSPPxqhb1nkXWEQ+
	XZUuq8eThfWteKEbArYeRwV+q0BpHtK6cXmuDP4mcozUG0GNKpAp889pHptJ6BOiO5LWVzfekJw
	eorELrLzX2/Aj+TC5rLKQZJZF17wAufG/UBpXVpswH6nlIkFOWdSKjUIAIxFXfcci7v/6WZYLWM
	o8VCV9XKf2Sz+xpy9FBs9FZpJG4TObAVCc7df
X-Received: by 2002:a05:6a21:6116:b0:426:6a79:e674 with SMTP id adf61e73a8af0-42b453d80f9mr1374396637.39.1797584219841;
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 02/13] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Fri, 18 Dec 2026 08:56:45 +0000
Message-ID: <20261218085656.3904602-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc1.299.g237ac43ce3-goog

