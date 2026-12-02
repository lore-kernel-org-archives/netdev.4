Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251818;
	b=A0wFZcXZs9P1H/Xva/xTlJc8SoXWwMbEqBPmgSuSmApykuRJW2Ah8ay6F4mh1GrRs69X
	 neFlAnqsI9fMvjqaCVg2Lf2c+aW5cW8p3cQe0khnHqe0Bzakjt2Os9CgaN5gsmzxk5saV
	 FJ5GZJEvPctfHk9jg18hJBRYsin+Yr+VhNXL0pJdEAL/PC5K6O1AwUWhDjEVO6ICFM/Jv
	 sWi45OT09F9RoskNjJTidF55SEBr7DUyS09/AWiIIC7l0c22DanR13nIreg0tXKPIeOiw
	 8Y2J1KfEL8ETIDRhUA8lZPy6b4pObG3Gunoglh8dGgzKRCtt179XNp+kjb6RYtBjEKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=Gy8zEwSZuTluWyB8rAPbQu4x7vw/un6hI3KJ3hVse/5V7CgqhEhoe3zqtI0L424hx9XN
	 rViK3H//+nhWmk0NuQmgqltarWsktd0v6XPaNc4zQA89Nq0oIssTRmhvZjPdlI9dKn1KR
	 TfX8oprKnxiY5o+7gJQD8TpoXA3Z3h/0VsqibrnYykb7QM1arTFzkoDYs28ZnEX0s6gwA
	 S+u6lgM2Pgo/DOSsUdAG2NddYiwtyhSDv3wSymTkuqdEtF/x96iDK8NC3ueziC1gsKfrM
	 wzwxPaIDnNlP3JHjHBQId2lm5C8/jquYCqVOk0zuDa6IbWp624d4Cw/jNpJKP4PHVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrxy73Ew;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB2C60A263E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB2C60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrxy73Ew
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b563e32936so9308480c88.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251817; x=1796856617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=vrxy73Ew3iRCX50xBYdgLZJ4pp4sd5Z5Avk1ORo4xoKRRrBZuRO8qGB9Lle2oin82E
         v8WPEdXw2NJZX/ARcy9YHXt9kIgSdxmfxcffAockkhuXeXTfAVR6VF8OC8VnBwqoy5tg
         94Am6xNOXjkfCQCFl3a+N8oQDyCjG7u6du7cw8qiaKxpgCidZ4o0ba+vN9SEqUA6JUfR
         9VGu+MKa0PGhn2Z52qvheAA26oYaySoSsmn+4JdNAONMmyscX3U9D6//b5JZp/oewfWd
         k2X36lTT7UQjgiXa0w6w6ZhZ7TKpdxjSRJ0aQh7e3VYuEL6+9ka+uTXDJV8CH+1KRiOk
         nW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251817; x=1796856617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=JnxedAiT8M2aTZtCmnhcXjbO2Ll6X3hs6Ozdk+dAAQ5hJS0KfYeJ396YVm6FsZG41o
         Bb0ptfS1QFDlT8DwUeFeLk5VBxKzs+bkSsLRJZv1VoXGTYHhoOhJe01EbUVSyF6aj8HV
         NKZaS78Jc+fzI7eJEoAYnDHjvwprPmsoCbmUIKxGSiMZjpDkQlmSpyI6+KKHuMKCRF7r
         ZwFpT1oRvRBjxmxCGIwT4Tyqhb4BYUVm9LOJxPLWrEG40rT8rvw6X10SisWNQQOvGjyZ
         LxTJqYIRtLlfVSJF+5Nivd96fTsYE1HNx5zkN33xseTl0Tr6qeizmP7UQKSGjJ6Pf61I
         Hw1g==
X-Gm-Message-State: APuU4Z/WHx0B+eHBa036hJoujfsbcuvDmrHS5oYQIyx37DsJbgcgSOTF
	R/tZbC7Rcsi53Fr7X3vDgP6FHUjCOkrmlcAQwmaQdB9BEg9xQcARQWdpsJNIBQ==
X-Gm-Gg: AZFdTZccCWtUxe+f4Mb/KB6l8NFUGwDptIXegPUcWuTuPBohvkb8+yI/UcLj/sYMjbG
	SReUPtS7qLm/U0TnzSGOKohPQF4agdEzACAjMEepJB9LIj+H2zVWcl58EWvEclaXCZO3PuteeR4
	ayCqVasTgyraaxV3UmERbRIfVY26RROYxUJuKtU4uISJWzK82TaxDHbO7gV2NAyfU88r50e0EE3
	/e0bLZEriTStr0PbvINT2cXuRXWNL9JdDs68NFJRaBd/2QZHHIbzT0EvTc6U6gb3R4C+xsvl09I
	tjvuI3Awsqn3JQgZz2sgNbLw0oOY6XK2pM0abKTZ268axfZsOES+v6vJoI3yKj6AkNmdHKByRxs
	UpGd/wAtueFHA1jz2F7mrOUpDzLq0vz+4yB5/kIaElJSaVjfS373vVAFIgRkKNwDM8KWNOBjfN5
	Af+AWTxHkAwvC1l5o5Wc1qRqyT/IbQpHhSBDUD6DtMepyf/Ikf6h2+d6sBsJF69iH9LhF18dctP
	rKHNCQrIDyj201T43+E6PINU9NmGvaKCAqAJzw7xmpWf2/F3QomMJ5WmjxMoMWYFUDQi82vjB4H
	pRDvPMgyTghKC6iTKysVYBRjblNm
X-Received: by 2002:a05:7022:b043:10b0:1b2:471f:c4c with SMTP id a92af1059eb24-1b5568ce1f3mr42423155c88.19.1796251816672;
        Wed, 02 Dec 2026 14:50:16 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:15 -0800 (PST)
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
Subject: [PATCH net v5 07/10] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Wed,  2 Dec 2026 14:49:54 -0800
Message-ID: <20261202224957.3043478-8-f.fainelli@gmail.com>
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
index ea2766343d51..ec28ed33bf69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

