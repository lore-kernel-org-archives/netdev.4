Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251808;
	b=HS/nhq7Z7hbR3dqlh4DBJimb0y2vZCQgE8IX0DYrdhpzXXsoNPlhh6gMS7Ts0dNHElpR
	 ym0HhnIx/eo/Zzs7AlH6MPETg4VADlhLlXlOX3ILZXZrkbjcv4v5jiZKOEoF3etNCq+iv
	 YbEbk+ZBJVLWhpGu4NQgv4Tbfth9ijU6rD+cWWGkE426U+N2ln1E2NH+ooMuZ1CAo+Haz
	 xeqUVctpc7iXLd/FiMxxGQqMu4f48NNdgJGdMhfrtvMiN1xu3yBvwh/LzUehgfzCVM3TU
	 8fYN+YKJnErGT9cLfvZiKqgQCZwwqPekODvnI/OzWJJvMhUl9+oV00R+aHrqlsgQAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=QaDBxzxOTwoTSUAEXWy91VbCxOXGc8ovIb0K4L+PcZyaE3VDt9c+HO7zejdKCRi14NpC
	 zR76IhNZ6t8QNqsyg9+5vKcKcPDQQr2FeC8BZ+Y33N6gq9xGQThumMRwz1JC9G18CfD71
	 hEbscG/iJjqYW5afAUcj9KhhqAK6HfFuaHeE0sdtfJc57jYrlklyinxZe/SuD4EAomDHS
	 mC9kx3Swp+Gd9OhszZKiG8kO6atTOAUIV85AYFfx3CrwDhAbLdop9NhizCwGqAs5GscQd
	 4bLmzp7glD0B5o0f+GUGZUEYvkp5rgtGwCDPxltfzXJJPQPXq0OqyMkO/sGzMhgj6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAlRdxRk;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DBD606A33D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DBD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAlRdxRk
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso4002219c88.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251807; x=1796856607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=fAlRdxRk48F1GYvvVQ7Q2v+S94S7bWF+5fXT314kiwtPU4BLb3eQniJ21NKlHurOto
         F4pesKsdGinuRZBNJtW4QRhYHroIY4gfnmgNk89GjnvPJYQAigQT0KUOJopu6vc7UhU0
         eIwgYN3kz28yuMxOm01fHz4v798Upern6hM4iTMzwiD1u1l4rbdVIckVyxK/BfkZqRRc
         zaD4g429GafFbct5DBpQzAGWH99QB/tjr60s0aLVdT8rr0KQkOrKRkjkxdbR0eOQrkbz
         fWiu++7ZGWE4JnlAJNCK4iOghJXRBiFDSHf4zTJXRMkVOhJrrb1r8ulvSRYQKEvQxsmv
         TeXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251807; x=1796856607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=0hn6sD0vSLcRTRrSg+cZi3nfSx82oeysfSrLZtQ4jMnCM6udaUfPVNITCka9B3c98i
         R0Hm8/MOPoWs2vzB8hXt/2FvQhACzpMftNzvmu2lKHoDveKu4+ET8ih1Dkgb8yAGT5fl
         rB/yonSZibRNpdwiAw2T8JKSXVqII0UJjzB517E/MpbxcP4plBnouyhoz3I+vXcD8nPv
         nMpsJkW9z/b8YhwGcXOYqPO+hOWRzNGoXD65DPa/mXYS9gE+QpqzGz4kVs/kCynxRe5u
         HNTExpcS+0VlYCn2XVC6i9toUizgAunZtjtJ7KjSVvZRc347Gj2AbUCYmK0Ztvn0aN6g
         sdLA==
X-Gm-Message-State: APuU4Z/POB8gqLE2KZvA2Hoyts54VVMLdjIqbtZAJ2YXPioq9+WUdQgR
	Vg+JCQftt++b8O5iFbzFWiL5X1Q+5e27mH+Pm7TV5IXZZAQvPiVuQh6nGrkmSQ==
X-Gm-Gg: AZFdTZcCEk4LuJwXnvgtov3fkY2CQ1byNwb+2OJhcUsOZR22mg18egpo3BE4puhzzHO
	ibxlp7ZflZJHBxakvkeSdUimCMrqrN0mWA6dqHPNC919XFpc+Fk0zvZAsuGVhPDhEZuQ/Z4ZzBH
	SfDhtOapPFrBQO27Y9GKJApTZECDJW9u/D7AXUa0jHcIHBWvW+UG5BfyeN8vsfXXIdrX4pTEjtz
	4HuU8VbN6RoHlviI5cXQE+JmG5G46ZIW2KQlRTFFNDgzKi+i39zIwa04TJ6Nvf3PaF98vyd957T
	eoq0f0oCh8qLsZTxexC4AiGEXNuFYcnFIj89oDReHxhk+WjGKrGjzW7w3V5M7GzJDQ05TyqO1zE
	NLFyu6UVgwiv+H4G0qQ/+YKwci5ThAPENIqFExqE535cmrz0OGsfoOUHB6V59ZZ9xqn0SmuL354
	DgKVHKqObPKrS0wvvGdSoIyRVeTZqeJZxHRpeZenjfdtCIsFSeoqO1tiaUpS1efwC3H/YDW3tp2
	BrXFxkt84rr1BqsFCCnd5exMyXO1o6J7M0MfEpmlHBPi82J/4y3ya+Ty6yEJ1KntMhhtJk/D9k5
	uJaN1CxjzuyRR1JRu/jFGXzTV0+08w==
X-Received: by 2002:a05:7022:3c07:b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b55689e9b5mr34532599c88.13.1796251806570;
        Wed, 02 Dec 2026 14:50:06 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:05 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v5 01/10] net: au1000: recycle RX descriptors on allocation failure
Date: Wed,  2 Dec 2026 14:49:48 -0800
Message-ID: <20261202224957.3043478-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

An skb allocation failure retries the same completed descriptor forever
in hard IRQ context. Return the buffer to DMA and advance the ring even
when the packet must be dropped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f..cd25248f4e3a 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -788,7 +788,7 @@ static int au1000_rx(struct net_device *dev)
 			skb = netdev_alloc_skb(dev, frmlen + 2);
 			if (!skb) {
 				dev->stats.rx_dropped++;
-				continue;
+				goto next;
 			}
 			skb_reserve(skb, 2);	/* 16 byte IP header align */
 			skb_copy_to_linear_data(skb,
@@ -820,6 +820,7 @@ static int au1000_rx(struct net_device *dev)
 				pr_cont("\n");
 			}
 		}
+next:
 		prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
 		aup->rx_head = (aup->rx_head + 1) & (NUM_RX_DMA - 1);
 		wmb(); /* drain writebuffer */
-- 
2.53.0

