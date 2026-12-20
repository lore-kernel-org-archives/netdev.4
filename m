Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735558;
	b=G7HlxluqfYl1X7rYDwlZUjz3FhsfvXOXB4w9zC21dGZuLYfuoJoAy78oaYut0QP8Uay2
	 HPNqkaroNVgXvqbLQwm8csv5QWxwZ6xNJvK6H8Bi77TPxWz6MukK84mM/tycW+Ap+tdyq
	 eZzqqxu6lIv4UsoDQNq1qkQWlXmFDP33Jpz309Bn3Byhlb8mZF75qkEeklbdp/+u/na84
	 IyE2kBJN+kPSFf6oBLXkVdVOb/vo+Kjn5D3x0hT+Af5rSFRmuPGvSb1yL86yeXhg/lLB4
	 +kGusw/9OtuCZIMJ40jx0Ibltgc4YqhMcSbyM0BpDdiM4bsmggIZn+Q8oMfMncXxcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
	b=Ih+aoS3KPinnYQZPMxyKRYiAAZywYjecu1G9UgMjxZCkrxAA2JXOFDBsWJTC2p9fCnMX
	 V+L+kAxIc2pC5Hrf67o9pepFb3RDQ8bJLW0ONdenS9/vyf7oHfLhrXtu24cOUNo52QLji
	 PQkTdMD1/DMD4A/ZZTgrJ7EXWsvfYr/3wltI7IsUH3zg/28tpK1xbBI6088IaJmSJY5DG
	 NsEqcac4IrXZbJLwNDMXLvdcx9AmquCNk/GVJwwWWCEKTu1x6B0K5FuxPxHHf/T1XA6Ao
	 Ei0Rhz+EjgyTKcru96c3sMvnAt+U+vSfXLHilgsdpP6btOFCoDrVoD1sSnqGnCRHbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0izrKcse;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E638C606A339
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E638C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0izrKcse
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8479f46ecd8so1411061a34.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735557; x=1798340357; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
        b=0izrKcsef151PAb9NRt/ExS3zmmFmxfX8lW/p3/A6Icp9xBMCW8L5z0aFnXpuP685+
         oVV7JiLKT4PgiZnATfZudU1zxAdPHTx2tGdUCJT8c9KaB+mcEmlPLKLMa5wSwCPy5w4+
         XTikBfcZnHP7SkuHW6X13gUogrYjUts1eIaQxRDVlDPnjDXlI059i7V8NXLExpzP+xKb
         0illNnpGcsKNXN9oZ/ABosQiW0fJOXNvhFVmYd/ZgKhWDH+Cnv8uIgFBqsmSBT13+3f6
         yGbl7F5xhTCcFEelYGjg+m4NvNs+0B8g5Y8LSbw56AvMTdsJP9Y/KOSuTi4gxAh0PF/5
         +jlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735557; x=1798340357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
        b=0YuZi+DNWIlrg+hyzkbhQ0vBer+rfcMKdhhQMRe8QYRyUTi7OOdyCPT61+JJRsuSXo
         5ppLzlV4ol6WeGn4gOiCjiqZ1flaZiZp+JwKdsxduh19RfX3YNOFkoYf8VSuJVW/llqR
         Z5nXcpHD/0he+O/qtxfU3xb0obDxqHz4jrG0+Nigqof9Sr6Rxq82NKLUPhQ86gtWZEKi
         f4ua7VJV0Sz8X5L6KydRGiwiTXJQdAZXUijhAfUi2p4U/IUQ+MKrW9xEgY5+e8C35ved
         akc7ID7dv11SsxU7EXymkguLdbT8OBK/i4i5dlOz8mjyYi9qMoHNzxesQWTljl6IOiP6
         7D7A==
X-Gm-Message-State: AB4q+uEPTGE4cgfr2D8EPRtiD3j/A7THA9tZoT6Sdj0Wg9tfHFKAUlgz
	BW7njpsg89hXKuyM/FN93/W3aXkhUFiDTVBtVqmbse+FqvVhi5BMN8my
X-Gm-Gg: AZFdTZdGbbBUwRyTXosuzQwLZlTJ8QNhny3wmksRvEG5RWKe+lPTj8tsoZopgGjW2kj
	kDCk3DclPOzzhy3wmUKOAcTqaK1HWTVWozRnJFsDSjWr28Jxj9X0jo9cevPyiqjJ6PMpXuQNgJ6
	s41h8ne3+zmBGMArrLCVrYk1oNJ4J/G+Tejip8f/D+Hgr8vsHCPXDq4enrgSFvBqzDs1uv/ct2W
	+isZVH23AFwIt/tAs54FlJmFOt6OFOcUf6MFPK+CzEP71hcq3y6pA3mB2FhK7jv7FltzDteaaCj
	E2Kfo6Xvfd2ZmIA2YFvfli0QLsMahXWwm0hpjueWi9PJj5/utY51896NtHl7hetKVUBtsz272Kb
	4PH2WDa2yR1QfF13jyIDhibPGJmaFCsEZKUrbNjUsZ1Fks5X4zELo5sIja50zXsr17kRcIW32eJ
	/87QeYpP0ZkeYnY+cKfUjC4P4UWLNaAfoKyQLDKeKBxoRdMqeC/gfVSrraLxpPu3xRLpfSJ5IV7
	/FrS73cNFN1bu3by1Z8+kR+d1SWr2Q8Sn7BwPZY54dGlGtYyuwt774HACwwLwbXPHO2/i2S01Uh
	3umUFCjJyRAueChg2S+UtHVO6t9XD+ZhqIAn2J76udsFshq0XW+GId7pNSKzPu2JBrtgxsLduqp
	X+1zFJ2BFB8g8M/Y/epoPgieRQDQXhxQ4h6CaUJmjWiemqytcBHq+YgZ7eReW5LbaZXFf58g6fN
	JgKbSBNFepKH1lYiMdlH/kGOhcfIiOuVvn59sKW8TPl8eT+3ngupNXdz78fxVFZKbvQYrDdJ0r2
	EZW
X-Received: by 2002:a05:6830:6764:b0:866:5e6a:95bc with SMTP id 46e09a7af769-8665e6a9824mr103986a34.22.1797735556827;
        Sat, 19 Dec 2026 18:59:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:02 -0700
Subject: [PATCH net-next v7 7/7] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization. On a
running interface, update only the runt bit under RTNL, which also
serializes RX queue reconfiguration. Phylink changes RX pause in
RX_CTL0 and no longer writes RX_CTL1. Keep error forwarding enabled
in both modes so checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 29 ++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index f01cbf56a537..ad6ffdc5b293 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -193,6 +193,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -656,7 +657,24 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct mac_device_info *hw, bool enable)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 v;
+
+	/* RTNL serializes this with RX queue reconfiguration. */
+	v = readl(ioaddr + EMAC_RX_CTL1);
+	if (enable)
+		v |= EMAC_RX_RUNT_FRM;
+	else
+		v &= ~EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
@@ -1152,8 +1170,12 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 		x->rx_desc++;
 		return discard_frame;
 	}
-	if (unlikely(runt || (status & wire_errors)))
-		return discard_frame;
+	if (unlikely(runt || (status & wire_errors))) {
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
+	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
 	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))
@@ -1169,6 +1191,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.rx_status = sun8i_dwmac_rx_status,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,

-- 
2.53.0

