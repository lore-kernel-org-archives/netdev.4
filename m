Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361486;
	b=4LK7//uh3GQRuCdGBOd/UQAXQfZOgdMZWh/0g0cn0brQ0VJIj9iumA1YgaBoK/wEfPHt
	 6kp1LTIkl4tH2I2K5iyR9uJJGPoJagWLQ7/oFr8pbchmctro6Esao2MbG3jT2J+IYY67B
	 e5E2g0q+Jq0z+oQ6xrK01CP9f7n5RUElJWc67TYotg7rFw56gWtuGRbVZ4fetdjANRiuq
	 ZwoIdukMIL4gJ9Qbv76OMtNJzTOXANypwMbcbF28Hk18w9Jq/Y+4lCfp8pt358Tp/waGT
	 NmHEElLxIUAPz3A8JrINT+/MEBL0j9eEmZzgxM0czMsrGMsGySHEH7YPR+lI0AogPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
	b=hrSTdpswSPlNX2GdNP5fYu4fAqdAgNcCyyUdMdcRMf9ifobgnUiwRpCRvApdstYawtpx
	 cnCSZYNr0MibByLFXXQsYnsuvTfV82+HFv6/Ub1qYv92JQ3gZRiagyeP27Q0wCgfhnVLI
	 12IvQfcLa2SFTQxL+rELLlOwyd1tQDDP0qc+LFKCwARqxit7NP8vKoUaszKODXsyRd/k+
	 /qM73IQAHXB7UBDOtI3AnBbm77zUp2z/uZnGwaPGpBfjKSf5zA3SRbW7VXYfipf8Hq/5q
	 mY4nwJcLUUOdjo2fQ55yrTSi58UvhhqWCL6+7kQHb72BjGaMk+k+U46EPrqRAZA/RNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owKrCIdo;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C4C606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C4C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owKrCIdo
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86288992de5so678101a34.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361485; x=1797966285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
        b=owKrCIdotdS5sAcr+3+0JXEvwDLyRztXfjOekCg41ZRiunLtYcQu7dGC8HVhUWLzxm
         krYZmM3B/ezUG87ew41T1IBgnZqjy6Sz5qyQUwFCtvo5SXNAjX61EBOKFHemqaijrvi1
         ZzkbtmsV2t5bt/Qbd6ivDqYDuZDaYZTLtpDtmwnJDyrvEHHaMuBEszUqTOxviIWpNt+G
         AN9Pg5OsrPR54wqM+2Pl8SK0tXarlp5YyHEVLCcitt7FJHdEriuMfEgUBNR5BghVXw14
         He5fvQ36oR9/5uOjO1zis7oq2dNWXUSFyJLCIh81XFqT8FQWfoGtDMVx7wCUuVq7qy9L
         OzaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361485; x=1797966285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
        b=EF57IWsuQEyds30gc+CunJgNUTjUoeAbQaZMaGDMtJ2d6ULFcWdSmuhphaqo46OJ7f
         hl0EFMZb6HNicd40Jr6PvZbvLwn9gO0IL02sVD9C5abyWA3z7cQZVVPYfPGix6nQowYh
         87qje40+eaBcN5IA9mI1DPnN6eNXVPrkC91EoDCyAh3h1DdBdr/VLLLmrtGvZmRLaD+9
         yQy6Hf/dsL2WaGVnAkf6tJhUVYYv+oDzBfpVtZrc0NDy+Z3YpbJrntk4M4PeDpTXmSmP
         d0YPIv+szg7go2IEKsd0Uq8Wv7Kd135naAmYpFltN7Nw9JL1BHPQMiPyBwJLe0gB2nqC
         N8/w==
X-Gm-Message-State: AB4q+uHZ5VSMEvqPvk5pMbR9jsntFRMGVYMH/cLJEdetQngPSgLTeVsY
	RFeni3JpwLaPkqdwL8fbWFti0whENzE63kEuZfDGhoHOJiaf0/N+I1di
X-Gm-Gg: AZFdTZe4HC0wuayFWmgAGd78B1+XT9ww96q9ahcPtX8Zz4R3KSp6kquDKVGtGbsnkuX
	tE3PLrPUgXvEX47zrTAdu75gD2boMEqO7urKZg/AHNaTctuP0DaDyiZ+vhFi8ZCFQVucjJQQx2v
	NsYP1tO48Auq45Jjz3SP0aF2PIqJehZmc7XgBJDZkROV39jAw2spZqexKNPObO1xGMrbuehQY33
	puwOM0V2/VB2zo2JWKpaBD87E8AdfUCcDN5/c0WOsvEiXgC5kacoxce9matAimIFq+6c77kmVuV
	r/kowbfwrbGtk8Zy3jj+aalAwc3G7jETumqiiE09u//pQC1WIF4Bj+7upKiXD3ortABcblGDyis
	J7Mt16r9N6lsbq9iaVkW+aycekSxOgOV/EBoofWE5SJayh9xMxgGVBP9Zr8P7YHPVtdMVxRWY1R
	BlL++yyr1W975KjO3alS3utc5XU/DeP3IWxuus87LpCXuJmbv1vZqLlTWLgJ1P0zXrqOsxcmOeO
	XhYDmit89PM9pgaObh1VKO9Cs2c51CGGgFyY8O6Ks2Ik8qR6f3z+gYLB6qLj2BeHCPGTeRtch6w
	4f3wJ3Z59HR6JNb0doa2noyZE7d2SxCXxetbqRJS/J39J5lSN8tpCBLMpYpwKZuOh29s28Rpo5d
	6rDqN6/Q1yoXzGH5Khtma1j2TBMxAk8VvH6gbK0OGeZ+oiJNFeVEPuLiut1wLAVfk1L17Jy3fKG
	q173C6NxW1KS3XR0oZ9qNc12DSgPX7vc9Ocq3s9Wkps9azanZpjl8gYXqRHuQKYu4g9ShNeKq9x
	Q9imCLq+1cW0oER9J/omU0orQ==
X-Received: by 2002:a05:6830:2695:b0:862:eaac:1738 with SMTP id 46e09a7af769-8654befb16cmr2160218a34.10.1797361485233;
        Tue, 15 Dec 2026 11:04:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:35 -0700
Subject: [PATCH net-next v6 7/7] net: stmmac: dwmac-sun8i: support ethtool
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-7-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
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
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 26 +++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index deb83bc0fff6..8c55e5e8765d 100644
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
@@ -1080,6 +1098,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1153,7 +1172,10 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0

