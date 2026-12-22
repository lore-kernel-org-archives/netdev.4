Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961536;
	b=l36tDlaCkRK3Qlps4VO8kE5MSc+litYqqHZrgbhjlWjSzesdxYxvOIu/pSLyVcyr7OJi
	 RqtalFNSnrmf94paGBRJPrW3c0ri8r0Rp3JsZA5MCm4EQsh8I8cng3EI+xw6KvleSUkEK
	 Tt8SQYZ164WEpxBgOFK+Oc0lK1cfswbdFA5P00XgMvTxQp1qhrL+OYsfar+hdXIjiq9KA
	 KZF8T1TdUY0CB4Oq9fkkxgysZ7zNfwYzgcXqAcLsMFG/MEIAecxgLZQOvF4CPVgOdq8sZ
	 e0xca0IcxNdKogzgG+B9H4hkIa9fXQq+iJoocK3ZtzBi5bhqd+U0o1OMjGTvvKUZYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=TurFc6J8XP3lHvXJz19308GftuSRVNtO7MIvvcnxOS5GA1++0vhfeVb3cKS38C3EOAB4
	 YxbQ9uVVNEXERZHvG/NUDwEBtDAl0MR5+ToLEjF527O8ahvYnlu3IuEL0206/L0bxj5vK
	 9Zc6KsodMr2ZQCTkNYAxJKxeVPirO1C+x2L2wgGx4qeCXGk6joahAmmTC/2BAd1xRZqUT
	 maamLA4xzl3zLqLoexrvwKqgi8GjFkjK0Gn0LRmeOeIx6JUKJ6+iTIaS28debJTBlWAh7
	 ZRQbAhMpxYxAtDfbFW4+t49w9CDPNke8C3OAOQrbwjNlztsh/gIpBcWyht6xt16Az7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8gsobyu;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E92606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8gsobyu
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so1274629c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961535; x=1798566335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=F8gsobyumUcKcKls9xWHwqJoGnO/4Z1qkzb7aKPCNR6YNKWr8NRTIzzs5XBVem16Rl
         uyzslgHMim47A5rAZB7UXzLfvNydRwyfsgTG2yLOuX/DCx7bjZRyYga+Z/CLgEBse6ga
         t4gruToJ8T4sGk0yCKYFn/kMLwFmL1zwxtvx3kYA4nM1KOyswc+FX62eX+1G0sOrqXii
         MnKOfpk/w8QqaEku4oO7tmTFkc65XWzq2zLf6aF8cvNWFUzvx8baBi+IQ27Ye1lqcYxH
         wVB3NfE5CI5BIERQyaWZAQin0jCTW6QJ84I8m6A9f3l5nOttU2NYtNOZECLrawzT9VMl
         pBFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961535; x=1798566335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=L16/4F0KQTTrKZwUFxM9lYTKORbD8a0BO94u83vqcgGeDMce1haWBrX4F2p58xenMo
         z0cQtZ9/MSe5TuP5pHb3r6Nf5G+aMR3G3vcZQ0OKAxTcaL4rTRHG/nMR6+rN5orzbxcV
         yWiwUBXd23x83F+ki7hfKpZBpz1g9W66TQAYK1vmPLUi+MqHpWdLR2uHzGMc33Arqofk
         ejrtzWG4igwbEbHZYWv5koei7w+35eDQLkzY5yHqAZI1dJEntZat25sLSso5HPZNvD1j
         NxpgiRmyva3idocS/kIrC/46g+rWBsDpNV3XcJZU8kugCPeqjgxTru8oO1kjtBExa5CF
         aQFg==
X-Gm-Message-State: AB4q+uGP0mntc051f54Dtm5xzDIlyPllKd+KBuiTt9u6MMDpGBv+lBC9
	u5W8VFXQ3iuBpSd2TDB0IEoO5Z759pFPQWSUd5jO0OydXV3EUdcqMpk1US2yDw==
X-Gm-Gg: AZFdTZdsj9lORChosGwwFGn8zBnSYQN0+YcBfPTCf1qy7rgDNqTPW2gYCJwegioEfH8
	aY9grEWx3FEx5QPuXwTvPoQHlgi7pNEH09YIy/Db92AFia6wTV8Ee1pc4jn7ZZkhJ1rT8Vb/jo3
	yg9DAEEWFU8ZjU01kbF0ZfmuLu6OzuPy+/11EiWDMJEVXNT3CKlnR0iVzKNpCeC3MaqqHw1kRXB
	+LIDiqPcQoUwCBJtWSzzq+7ryCLqODrI8WwP9ekNpLORnB488k8KIl2bjS1LxouwhKHd1WnZqWF
	jamY+O4JMjUocPeGDvBuHc8EYE5zJExH/r1XiYM0n3V4iC6YJBR1pwlW7X7gQqGe+sYOBYEY55v
	hKFbs9jBJ0cILI/kphbbK1RMLmQfxIZ/1uqr28MO6V8gLlAxS+ixCqPguRgh3yL9RBJiyToNzCl
	0u4pm1lh29cqrYhes84zQBwlkfCA1ulO0hJYOv19Bt+542kRtb6vVOqPSYIaGiGSZfibMFDnomT
	+bECPaFCiBVOkJJL+mD9s4HlYFb7r3V7Vno2jYSjWpeRwS8q7zeKRvssiqUPybTUVaMPA8U2rtB
	U1o56orkDjtjQwpUDewdX1PX4DpnzA==
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr2455100c88.28.1797961534631;
        Tue, 22 Dec 2026 09:45:34 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:34 -0800 (PST)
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
Subject: [PATCH net v8 01/12] net: au1000: recycle RX descriptors on allocation failure
Date: Tue, 22 Dec 2026 09:41:22 -0800
Message-ID: <20261222174133.2885567-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

