Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750548;
	b=3M4g++jA1bBRfoIZZBE5txnGS62mKjedOsxc5LFxH+zqcxyBNl05DBDsVMuBUSheRMQ2
	 Pykx7R9Ovw2NRPb7Kvx0nojoNbs+7JKcFuq+Tly6emawVC7yb3BY508UaN3KPhct9FABN
	 jUiCTSDp2LQHbgX1L/F4FnP2/lD8vxuoN9mscxV4VpIv6XErhOV7QbVRQ8Flv0tPCrxn0
	 60HOTp8mMVcHdpFLJfTQR4SC3qUVK8XiBs3erFu/r8Ra7e5bg8QWa4NtnOCP3ME5D6OFw
	 7p/7gP9+fReUJlU6MYYXS1lm0+YO1NEdAgoxxTFH3x9zbRzZxqFXK0Mj2vcx1vT+J3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
	b=v4Yz6Z21PpZiJE2+Dv8YZgCFyIEUg2e0BQ20ZAQEbhL5t/oXrFElPatOIhQInnVskJ2A
	 7aq0bGbHm0/kU3wC1BlaC1F8Ljze5r6OlnHlJS82UvdL6jesCruJp7xfaREhVmahFy9pg
	 Nr/Pf08Ixt79Ycliyvbl2FzK54AtARbXSIh/LI0Poc/ZfNky4YSYDcgTjiJOm/hwFIpZP
	 sk+3Tgl8N8o1HWqo1X8hmMwSUyk9DZOVsgiwjg1sHdfyfsaiFnoJ57knm7srqOpaY/Rsm
	 0aBN2H67XM1qBsWH1hsRwCuoUqXp7gEG345CEyCzYab0d4n/lY2mjpwlXgaR5R7LE2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nmNL/QV9";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408A960A3820
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 408A960A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmNL/QV9
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38acbc73b74so8034610eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750547; x=1799355347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
        b=nmNL/QV9wJtC+7hi8uhBLdTqDt++Cu5M+p1BeePcIhDyqsrN0g02pp3kKGL2M6tcXY
         FljyudC37PWwf/JSyuDsVYYIE7wxAZXe7c26odhBezg2b+/xZeuukkokZa34P741xx8I
         eFUz9QLPza8Mqq29W/mAhNbSVyDzuZRfcaI4aijEn7A4EN9JwMmD6fGBju3ULesMeL9A
         LClGzHefEQkGqa0TpYNR68johVcOu3s7XIJhaYAtLTHDsOUKGZgpa9IiJY8pfURcQOJz
         mIj1Peb+bYFPYuOQsyaIH/pNgu2DhDuf0AZedr4jmlgqLjsZzbFm6NFXH87OPupT3rkV
         ntHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750547; x=1799355347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
        b=oPamQC6bpII8iTMJkjJe7e+AOub0dUI3ZmznrjIeCNNhdWN1gpzuYCBdEMG6atzKao
         zCQ0pWKTJff4g5cVKfb+lNZqouJ/3r7k7Rk0Z4o3bC/SZizWnJibp9zXYZYEKx4KTWkX
         pbQjXHTFEdS99ScUk9FJy69uUK3h1T5IKl9Vi8mk98cCRTDKEo0RyT+ktMl9alPG3jht
         MdayRoK4uTQw+Gjc7D7KZBKbDSHKMz8gOC8pkZzeT8Z46v+5X2ZoSi3kWPCEP/4RSb2t
         UjAW9NAdKQ2aQYXFsuWH1B/zBHL86w4HlTF6j5SnzXP68ohRCgPkXOFnQ8AU/E8VvG9o
         bygQ==
X-Gm-Message-State: AB4q+uH5e5eVJAhkxtV9Zkg15ky0M5VIR5Y71I55cQfixQOEwRwDBU0E
	ZYEFc2yxTaiP/+FSezkbYAcjxOoG6X6RU6kKtYvASDZQhxcGa9Q1ZG5q+i1Cag==
X-Gm-Gg: AZFdTZffuX56Q7nIPh1KWR5/XryvlP3h/bmp2eDI5N+YSX/dXdQb0RVjhlazb67DgWU
	rvGIsl7mVJv26SRZE2VlZ7rCiP58o4B9tiTJin1ygZntVREcGASGUGuNOyD6O63i01U/fqL37mv
	ri2FocWhrVsXaa631nvpU7hARd7zp/qfq6Fv2VRsGAozWHZ209GqqeRPUYUbQ0i3rKlBMJckqUU
	4eyCaYk7v4/8KdbIkjZA5PZAwrCHvEMnC0ieMgO29YBxAkarGnWuk4e3hrPjUsmc3UXiF0p3dGy
	+81wvwe/C9o/76Rrj8YJ6jeXsub0ECPEZxkSkvhIscpuKo4M6wAU5lvwdreZK2FKaiqlcO6gkyx
	wao9F/6cuCns1MkAvpAHP2EYZHYR4toEXDa+4ZDYNZ83eFQmpUayodWYrknlPllhrNFuPfhytPz
	yg5GjGddjOd/8YXAKs3Fv9Js9dkCbPE8OH0d09UN71aOhXNNmC5W6rszVanUN9QiA8+OqXJPcm9
	AEfPlCSlihQ3WPuto3uH6keyas/exLsfxcQMPY7UNTKZyR+O0tQyBw5eIG238zAoWGerihslTW4
	oBXVManf/N7ZADEZ9/tl6BK7WT+micmnGs4ZM6mZAZtRnBxNN8o=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr23095388eec.9.1798750547398;
        Thu, 31 Dec 2026 12:55:47 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:46 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 08/15] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Thu, 31 Dec 2026 12:55:12 -0800
Message-ID: <20261231205519.1376908-9-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

The MAC DMA engine updates each receive descriptor's address as it
transfers data. Clearing the descriptor control bits during reset does
not restore the buffer's starting address.

au1000_init() only set RX_DMA_ENABLE on the address left in the
descriptor. After closing and reopening the interface, a receive could
therefore start partway through its buffer and overwrite memory beyond
the allocation.

Reload each RX descriptor from rx_db_inuse before enabling it, as the
receive completion path already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index f72b4af3aaf3..3ec130d1e47f 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -727,7 +727,8 @@ static void au1000_init(struct net_device *dev, bool restart)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

