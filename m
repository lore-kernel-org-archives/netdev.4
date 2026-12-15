Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307503;
	b=ZSFNEeY11VmCFcpF95ZVyXSkAYQXhr0NTbfpfz7WTMppAhNRtICoY4JdHK8loVBNr+Ze
	 az8TUAAV5jsxKQ57cIQjhcOAlFu+HjryHlLqkRrXkbq8kHUv/dcDq1U1ddGSi8IEp/+oB
	 cZAGC30bWM8DpXIvRQh5k7kHHYxGStQWVtYtkUi+eD0VYywyqzSAJ1mbbqLwmQrcw5D+Z
	 VPK1NHj+pBoWYotTzkkaf+f80tLiUij3/xhOezQU/DmSUOUoguKNwSH+7jiCPHn+CifFH
	 Fmqz2wotFTFD4eZg715jjLWl39pW0L73nIYTeMJGvXdsTncDSBXvXnUtfFoWp2s99aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=G0VyuFeACMqEeZJGCm7G8715D39LNIFT1ZI6RDUbn7885WZtTB+zJmwF5E27oq/lQLjr
	 VbJWs+TY3yPqAl/IebGMcpVHAxvmDVPOsmFGW52WTSDqbhPh86FE2sgJ/7L8oJVS2n7OL
	 2xYAfa1mTAFNDNHSJiBZTojKICaEdi+j+PDHMaaNW+ad0IYxGIeE1QeCW6z4dL+UE/tBi
	 Fw64f0sYQ4DAycE4oC+gEhViMotBEf9IB2rD3Z1dZlCSwUX18uBqFAikHSZokbPdLy6I/
	 5KcXRle3BwD8jkAtlwmbnUlwSpiBiiISLcRkh7HLcFszp89apdTO3EjDSpOxYFaz6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWEBGmTW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A5D606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A5D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWEBGmTW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so345564eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307502; x=1797912302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=kWEBGmTWxhBbvvf6VFqsK2J/0x5SIl/drmJlkKRl+xVyRQeq3AgQSxjegSOWyqs3PF
         bDqPIrpy6I7tuXw5MNTTKMebXvpD1CDwU3BsF6aKp1O0PpzZPiTx9X8PGXeUPm3W5N+T
         D6gjbVm9HziUX007Mklctx9ubAK91pdKrnnRfyW9v73pz++SsB3SYhv4PEu0tXsary9D
         uvcKhZgE4CLj0sVXhD8gb7tEaSULmn1Hqhu9RJYhnjEjrHJdwqwA+E8RbQSzbw9qRggt
         0NWhv3WXJ2HlCYq52mI6DRolJeuEZaa9h0cbMH9nANcQY66hLbn0ILAXfezMf9NCpjTn
         jRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307502; x=1797912302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=f5qiOsgfSRooeSIG/FJtklaoMJtEi1nWkfPBkuD3DbFyS7H/H2ZUYB9qKkOgNrKW/4
         1hfhBCTmroIVMCruSajKl4NS5XVeOJruviz/R8Zurb0hvxAq8sGS78cqLeLB79tI7elp
         5/LuLbxIuHBMaC6o/fsmQ84kijJ/YBqZM3i7GhpQW4i+RhuU4S9aV0j0u5RzYwjj0hfS
         NpjL24+VGDUnT4cVz5ftxZIELr8UMWcgQcZLljVYXcK5DRg7tGVtmlAdfPJedCKDEBwZ
         +71GQpDsNfNFAcW5G0C9kl2K9W4qbonUJJTDVqJONvK26Kkvl+to4sFkVW9Q1Hp/kzNz
         P1LA==
X-Gm-Message-State: AB4q+uGTT6Lv1M8gUbcWQ+w8QrIsxzwpNISB0EQgHXnv93BHW8aCdBpP
	zj8e/+jOYbeait/vQKoY09xvLHWU08iQnRwTBq48SHBXanx6TOt5kpAYAd0S0Q==
X-Gm-Gg: AZFdTZeedxkcL1MNDt0cdIgafevcPL6pE6lsRfLYBgvQvtU45ImrTqXao0C68mC+N+E
	mHUmZKhtnY/vcfoDJ5raIVrMr0HMVqZY5DRD5FXXrNnu/FlM8pWzbSPbGkK2B8dcS6p0GuG8Xjy
	+rTdhWeSHhWCd1h4ePKybQEnr+VtKSGmDwcNZY0vkUNg8IHArND9eYjvptNymYxiRZZ72MO8bMU
	CpVioaJNYA4NTwiJGDINvMaLDRuXBJ3tH8Ey1QP1fhet1yT/0Cmcl6uZDj/c0H05VWoI1elJtNY
	TmNgkb4yHVIsJQpZfH05lxbxWHLhA3X92o7S1iwrhz72ygXuPsJrQkTv2zy1CeRn9sY/MdqDZS2
	N735yCyZgP8eEU7y2JtNaHmJlUXF9D19mpdq3Twh4LDVpQnUywRHGCgPglH/cw6J7ruJuC90bth
	P1w21eqibE1WXkPiXopFwsZRngC4Hzh8TOypLGZ+zwF20l4fuzrWa+I2D1qg43pZ+YPjLV0ZXEA
	U1jumTTyfRorVgLwGUyz9Zon9PFzr6WsqFa/yJxOk63TxR0VjvtQjMPGcInM20Xkotzdv79kVVA
	Re5wJVRZ
X-Received: by 2002:a05:693c:23c6:b0:389:f691:d3f4 with SMTP id 5a478bee46e88-38a40ab3c79mr1237658eec.15.1797307502273;
        Mon, 14 Dec 2026 20:05:02 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:01 -0800 (PST)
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
Subject: [PATCH net v7 01/10] net: au1000: recycle RX descriptors on allocation failure
Date: Mon, 14 Dec 2026 20:04:46 -0800
Message-ID: <20261215040455.33732-2-f.fainelli@gmail.com>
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

