Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192769;
	b=iyb9ADGJlKf09eS3ZRheBYSMQ6jHClQStVIpc4thGFtAnl5ADyqWNOabXkMHJNIzl9bK
	 92hbttEoqEV1YCxbai4DScH87F30+jHogmictfReHUMOsYDYiyzE4nkkBrlRKgg5klUHl
	 4SnGxRQlyzE9jSvS4glSWdHzlME0CtB8X6KYf5InMVdW3tdxXnyZzOXI5DL5k/k6zaCl8
	 Y5dYetnFzsQ49iO/PEPk5WLk8Xj+SytfS5Jpn6Ajx2TxF4FT/prG7qhFwtAq7XZClbJQ7
	 uJntDYWPEaTMue/W3/gyH8I4s3z3JeA+rYF+Jvtuxi06+wbLo1CTSgZa/J1QIwEwcAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
	b=hHuwSFClqRhCEsiEHHxrLVMNIwgKeTrW6CjHOPquxisqS+fUIr/9kIYRo7NQn70tP9J4
	 AOb3n0ehVRbWIZjuDBHIJdaBwZU1yogGGlIrXh2nifZlHT3TU9YxMSSXg/ajRECyGr/9l
	 hZrl06I0NZZQHaYTHnNum7gkpvG7NiW1ini+KWZlTZarcjvt/whELHY3popDYCIeEihxr
	 fWNsr1IAj853j7KAA1DwiltPvosNZA6qw+9ZlKzqj+3z0bbxyheaoUBXw2qhOAi+Ko6kw
	 20JzCxhIJho7A9Qx2wx3GOnpP7RsU0MoD2c3w3Tvrdz0UrXzle4uRFYaMu/dpiCyEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IJVBHH/p";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7C7606A334
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7C7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJVBHH/p
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-475920b9ca2so4129901fac.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192768; x=1796797568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
        b=IJVBHH/pKrxgIHxd1skmT5WkDkN33PcS+4/XfWLfoAVhyvHcUI1kx8/Ge9cxk4ky2C
         YkPxKhNwgjFPqZzQkNL0/n5LSCBvxIl/gSE+biqP0rwWAxp4Q7x9VoTFJUcTJ8AD+aTy
         SWkqJSqxNtByEU3TrmZb73tJ9rJpM+kFyp/2a1kTVq2YzSzVC5USr03DSg2su0jmpW/O
         0yHWIjNsXzqj5mq9IOCRRsa90p3kHfq2Cy8DIa/HLSVBvC+Bium7yVOHfDw1yxQyhiRG
         NKw3OS7lvA91hHyAx7rHw7w/NQfcs8Q3WNJW6rH6cwu0+MYhNYYzjNQAmhvVc8RB2qjV
         IaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192768; x=1796797568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
        b=oP4KbWrbSMvAW8yFtu1jwgUmLganon/M11s0zAnRi9zZbswrrs5zQfDpYv5MXPNkSe
         qE8E6FGjA5HIkTR1SRj9Dxc+P7SShVbeomnXMbvFl6kk9QKzvGrGL2wTPpBsOZR1D8KF
         zsBYqyCm/rtEdJQCYDmizsJj7h8cfcWI67Prqcg27exo5HSUrdoKutbprXeV3PWzLGbK
         btms0VMbdQFNt1zuQZljcXEpbR1xashQWd7ySlgvMt2igWZNMzItkIxz7JDqfc03JRdV
         +wLfyZEfeeiRD7LFnsI8TQS7tRXVgdni/To8ApZKi+qf/uHkNM6iznzT9cuUENZOh+aQ
         cm1Q==
X-Gm-Message-State: APuU4Z8BqYhpqtKp/I62P1/0ZmnaBfPYKeGL73el+wxd90BG3FzwVAZ1
	0dB05PC+pd4/OJRPuhBARb2a1EC+88QYN4wE1wVd9Z8jiU04pG+FPYk+
X-Gm-Gg: AZFdTZfMfyIl1/tfpRh0SHkJgBxOJ/IAHIVzKj6R5+ROZj5PNMZthYV//0JzZYVjqy3
	O+78lg2QyK+HhXlEEN9iSIEhzjcfDfNseGzgf/qAt5qqitWm7ntTO8oGMIUx4SykOR8lIs9ZBjX
	EpgrRNQgGD6qJ+DTZPOR4nqlbNZ5/mTgEsW6AJq6uFZYEheQJEuh/q+VtJpgy7vfvv8mE4vnUJh
	+xdgqmDz3uf7LdYM52i7KQEqEL6Gtl02fj/f1cV1Iub+dfaWmI8iQ5alX849OSAqeeayfGWzjB8
	7KdP/cTyIrW7sXDuYBvl/Rsx4cF3iTgz5d+xu0Z+oXxi/YhXdaR15nIXUw7H0k+s3HGjMZ0P+hl
	79Fnn2ezoEyY9mvH5JzGVoijtYr91E8eAhwZGFJuAWlEkKQZmPWZ1qNwQ79EesmwVq/vMvKUa3b
	RQI15OWu7yuy3PTZwoMEkUihKx2UojUKcwlFRwcPcl6+2H5RvIv78ShTJ9IDGfabpbiN/X1tJ2w
	BhtcZvSJ53MKpBfM74DxAbGgFB19/djhN/8LU0xeKjixfNQi3B+C2wS+BId6whCnddGYirXgG/U
	eIz3gcxfwjG7mRF/5pyHhIedgeRdhzLrUBUtI64XI6AkUhroiZbK5dhL8jY934BL8F9w71+b8AI
	/AgVfFvm0CUpXu1eLqJysW6hvuW4Xdg9GomdhySX6uMAavZzEDFHGKmk99Pxzikpxgu3JdLhwlR
	5bLt6rjbuIPj3kkYnQbKOwG+HKEg09voQY6xK1/ZIo3X8i/CEtyZ22RaOIG6JVTAcIATVlTxfRt
	WA=
X-Received: by 2002:a05:6870:611f:b0:4d3:8682:77da with SMTP id 586e51a60fabf-4d38682785emr11745925fac.26.1796192768023;
        Tue, 01 Dec 2026 22:26:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:45 -0700
Subject: [PATCH net-next v3 4/4] net: stmmac: dwmac-sun8i: support ethtool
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
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-4-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization and
update that bit when the setting changes on a running interface.
RX_CTL1 also controls DMA, but RTNL serializes the ethtool update with
open, close and reset. System suspend freezes userspace before stopping
DMA, and the sun8i interrupt handler does not change the RX threshold.
The setter can therefore update the register directly. Keep error
forwarding enabled in both modes for RX checksum handling.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 8377dc798537..c1c5ab38022a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -198,6 +198,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -655,7 +656,21 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct stmmac_priv *priv, bool enable)
+{
+	u32 v = readl(priv->ioaddr + EMAC_RX_CTL1);
+
+	if (enable)
+		v |= EMAC_RX_RUNT_FRM;
+	else
+		v &= ~EMAC_RX_RUNT_FRM;
+	writel(v, priv->ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -1072,6 +1087,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1145,7 +1161,7 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		return rx_error_frame | csum_none;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0

