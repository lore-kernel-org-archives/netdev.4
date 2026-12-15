Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307513;
	b=stMS0kc/5QrvNB1bKuAl3F04is2piOSEkpLpwzFHR60LBX03wFB4M+4l+CloyzZXWbw9
	 Mt11+aKy6JTaHZR+4I6aTkRqh0Ah+O50uF4KvqZyuPUxBcppsxFj3W73LxhtZ82QAG8sd
	 UcwZLs+WF7exs8ON93MU5hftdlQh46RhQEbDlXl5eu0EctIkQCip4bWte0apENfe++Owg
	 nh1LEP1kFfLYh4UyFPgkRjMMf2TN1AUNiwJq+StztvGIJC3sjqbcc3LvyZwOlK5JXmrVH
	 2L6MdBebpu+eCw+qQrpNsk6esRjkZmF2XRQ4BHX9HaiAk5XL6m4PO/MUwXea1bBKASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=ps2fzkn1J2SqhtIHr9sQIJ9zFz0cuxaClEkRvzHYVfSrByplXxSPzniV33ww/Tmm3C+X
	 tEpnTx8vK8BVuOCLNkVGekaAsfpYalahk6OqxiZn+MEGxFAX3NfttE7arAngCL1+HzwFL
	 jLTMz1iTZQwizSBl01BWafxQHvMmVtozOLAHCJMKGIUEji1Bg0R6hZpuZBG0ilZaKXzbT
	 0JSNsj6ejLxgYPEkfPbTP0ICH1yc3Z6F61FNNQwDLni9EvetyzR6WB9HBVBtqdw+V7d4D
	 5L+oQRBvUUwcHDFGDi2541/huG/7ktKRWqzKak2pVm64sbBqQ6eguJE0VDEoOMgIehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+BLNwX3;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8346860A2626
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8346860A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+BLNwX3
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so457601c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307512; x=1797912312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=x+BLNwX3KEFKW37DefTY59fJdjxUGv43yFirCoaN9mIU8PZmvUbflacbrmGr0Wx3Rg
         TX4LNTn65aWlsc2AxYIBXTMLbcqoGLkilIS2jikoTmpfa8reAG6LrGwIJH0lJcWJpPtj
         gi5SpbkFunfyx78GgiXZYbr5pU2aTJs8ep8F/pZNs1qIgOmM6iGhebQMqPEKnKeBDsKx
         vWMe4g8KElfb/ZWEz2dD1ub45G4u80Ot7+VJQnk0/aprfH0HW1poN1D8IHRDyMQ82xYB
         lLlLSYRGYNCOSWmPHEUkJDJ21YGYEt99ApfLS9MXML1us4kM05mEJTZ1VZk3rm0bJhID
         ydiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307512; x=1797912312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=wkk9f4mceUXEF5DecTzBODQoWS0VUWgPUHhMcBHLYViqqnyHnnkmSPqLosupwpZUoB
         G1m50U/NYnRwjSJmCg9jyqSuC1yBHsrte9bWhBB48O/Ok24uxMN6wDng+gbyYxI02z/I
         JjgWebMrXHqVxnE7wk9mf2YyJ6YJQL3cIoMqpqs81bJOggABnb0AfscS2u9A44ne39Ye
         QF7aOSbs9D2XluGGsuIs2KfYeoQjrMO6SmsmF63d/6pyMLtO+XM4taRmse7r5CZ394Jl
         OlQzlAe+ZIgvrQThKmiq8fZf7CEbs6t+2RygpSLSC/9361GIial6t4rMCnZyTSAuSzSZ
         RRIA==
X-Gm-Message-State: AB4q+uFt0a1LYPIUmQ9AWRm40ZYtnoz96TITzFLVbgpP/CWRdL5uKt4g
	5uVQXRLppq9eYcwFZ3wDn90gJA3PZIASZXJDEZgC5Tob7AZBKWBrJkOX/REHTg==
X-Gm-Gg: AZFdTZcextpUF13wVlK+u3OlO/DwMLRK/SaTeRWwGJ4r6k4UetNaizrEnCm/Ba2N+Sr
	jXBpvFOhe0+cFtrrW3kEtAsTf+j+wH0xB71RIHrEV9WViw0oWAJU2osr2M5eziZI/uLI/7oqYOG
	rclJ0nSyIRjVogIFof8FOdFZaS2Zp/vC7c+eBMm1XWwmeNScbEQnVwXbU0gwlcK9Z0bWWuAme0/
	mygMf58BXhItH4KTx1bSV90GcpyRys7rMg9HJp3NDzGX9FFdXqZ1EcNv3pUm2fzWweKYNFk0zFm
	kvi6u0i1yElwyCBee/nCgnwVhTSMOyt58ahg3oIh4G7RDMcCDrNUuFYuecrgShvJLvYazoCkajC
	qs1uL6JDqSeP04lrdLdNsLPQN1Jm1SLegrM1FAth9cBph4kb79tN+cQiVs1A9UZcL2DHyk3PNfd
	r+p9xdYJJmN0qz5RnGIjM5gB7+EcH3ecrfx7jPY785CpYLLhnm/zcynnC19iKUJ75dOAZ0nG6H4
	uuiitCnqFpLPmC0FpX5nup3NnVEQ1aTvNzpXTzh4tSEEnYVZxmZu6UXcX1tAjt6X0QHyMjSvpVq
	DzLuI+uM
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr10791348eec.31.1797307512351;
        Mon, 14 Dec 2026 20:05:12 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:11 -0800 (PST)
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
Subject: [PATCH net v7 07/10] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Mon, 14 Dec 2026 20:04:52 -0800
Message-ID: <20261215040455.33732-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

