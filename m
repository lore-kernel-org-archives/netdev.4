Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036668;
	b=XNK7yo2VJc5BuVXUFntEkR8glkUpcXJJ5KqubKuEnPhYZfVcnXoVFH7PAlQaMrFxiiXy
	 vVxommYIfa2bfBSK6rPA1fy/t86CpHkbcXkF2hMjiwuDk6tAU5P5gKEgsb4FSoGzOX6jk
	 bofJgiwwvZtNM3ky3PPYK86CosFil68mvE49bfmSvotb5/UVVCIeUAsqkMC167B9se2Bf
	 9vqQIdaLt/xMutDxrxoPeKS5Uh5mvkwW9mTKVU1ttQQoBPfMk16TngOPokzepW2W6aj10
	 Qb6+gLVjW7iZOzf28I6kcqvg1IlbZLmpjpB7s/5+8ojvJOw0benQ/hsvBo+dhDo4jIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
	b=PY+HEaVZj4YmJOKZ195OvUKiuZPuPFhCvxWjJJ02U+yXBEQj4MO9zV9Ifbdj6/O+saoW
	 4k0G/FKk/wlTpjxufL/KQXkTFBtTco37qfvy9CliGw/m9YBqgd48qx9eQfi2jgw/9fYhl
	 vcBJW88b5R/JSc7ypp4kYCBoGtm9/uC1DsCBOg0dUMQXOH7W5tTRlxy6NKqnSn2zA+thy
	 wyurwg5ZyQc9y2H6MpwaeKODNbaX4Hr7UuIYcOuSpRNtUU1oCEOnopEJx1xWV51l4zcwY
	 Um6rrmiQlZevG8kFlrQGwzhNi0X/0qbFHJws3lCHaIPpbTet5PveuMfzV57IM9wUtVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMOdWqtr;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24EB606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMOdWqtr
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ee029fd76aso6809575e0c.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036667; x=1796641467; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
        b=tMOdWqtrG4dcV2XRSwPy3bnATHM57nVdZlPO1tTdIsrs8nN0h1BEtZFWlZoqaYSksd
         lwo6F7X1bRrjEuLdEF7iHNkiafw8qdZMvD3DgAd+5ECKSZFXO6eONG0mD+5E9VtOcrtX
         WpjRt2A2GdfdbrTllllj4USi1QhIr3ykh6GkbQKv4+n0O52E8VMNGX+a1M2c1NnQjHII
         SLPOdCxv9IhugaAGEE6+rONt2O16/wwMFFb30SlCj3ui1NGimRbaPjL4CYv5JobLCsjb
         wjox+dz7besf7HF9vKgawQHrkpGKZfNqDplG+cmymDt2/nszFxw9t0Kr5sNk8UGgG5Z+
         viZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036667; x=1796641467;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
        b=MQpqI+ocpdXANVpnXMbJGLEkzbXTCoTuQPY6ofPuAQkFSxK0Au8D6ZQmQRFFSfgZ2j
         X7je/FbKtHz+/WGPGe2RelSsAPHnqlKIKIk3dEAFjQMlpazp7pDWg0/VWnWP077lb3Lu
         FH6qGE0snRj7yMu58DflHENf+y1ZAahvjedCOC89Sc2bOxgP41X4bfjMDQ5pmECNX/n0
         5Qx+0hmuiTWsoCfkPYwQMRXZGcrGfWInTxjwVznTvTsi/QYHVtXgvPMQBYhScB0vASFS
         9ev5MhOI+bs0GbZpXgx6zmvk9X0sM4Xgg+iwP2m9gDIl8HKSIC2I6zFy11JVdtVlpj9q
         d9EA==
X-Forwarded-Encrypted: i=1; AL+hErF570ieEUv/b1upZAyFNYVnDzTLH94vV1yZQA9V3/F6x3NsKCJU+GMO7u36oKT2HXcGDD0QO/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y7KQK9jPd8iDKokPBtqkpv5vcosn+FoFFyG3oOsAdbOd8ryGQ
	aKCkPjZd9QuUlbKJdRkjoJ/LomTfLBo2bEgRmrLKuRnFTPD4MvO6+kRG
X-Gm-Gg: AZFdTZe8kAhBrWs+0H9nbmroyAAjPT56gyN1KStqSywl1PdrNwCV5j0YHexqQSfMpZL
	CGzDH+E32FaDh2umyMQr0BdU6LLq1CehJbK6DZRORUaYxkGH+QrxBe1FtXfxjHsqYj9jI7O9rbA
	Xo8BfuWTXewA2LM9VUUGplAqDNNfvX8976YWv+5AvWx0dzDFzGIOfDc9VY01ELk3A274cSBF1/u
	EEYqppoOnraa9WK1iJNK3TTg3NpUij5JzrAaMqCc50tHlJUMFYUgqNAy6Gt11CFyj0W28DbhplE
	b4ZowqsCYkszu0CXufq4F9mpGxQVIxSQ8/lqQ/sinZW+7O5W1Xbk7wue1l73o1w1JUi/9GF7Xgk
	EferS6pVzX0H1GVLrvH63B/g0qJTBpuZBeT5U+O0GvOFymEkRxKmpWYmBRpbfvIvbG1zYMsSAhT
	u8kh57po40PeFS683iY8wu927TeNNpVhOmwClUipehq/6FLizSv7GsxcNJrJTAGSM0QlYJeZ/kX
	ht2MAPUnQNlRpThy028QZXsI84HpCshlhEbxo2KzDoQUvc92eJp3FKWQK69oX3lFu9s4zN+dqR9
	k/GX4h9GNBjjgnxFSB2j6DQdcx0TapMePHqkW96tHHEbA/zgLZFAh+Rb
X-Received: by 2002:a05:6122:17a2:b0:5c9:a7af:8178 with SMTP id 71dfb90a1353d-5ee8adf15bcmr19517651e0c.2.1796036666676;
        Mon, 30 Nov 2026 03:04:26 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:26 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:45 -0300
Subject: [PATCH net-next 3/5] net: ethernet: ti: am65-cpsw: Add 10GBASE-R
 support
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
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-3-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2207;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=fUPgwxhZvByea+JHu8U7hAOU1hubeaJy9DytvV2oQKg=;
 b=QuT6RwnbnynjccSFFAT18nLK+7T2gym8FrOGnW8jmaLGOFanJC1hRRvYTzyO7XMAOHjGbHTdY
 8ECskAZtrVUAV+mI3haEhDXueVhUdnvjZSIF39bkUznPl9qeIdY4ipz
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

Accept 10GBASE-R as phy-mode on SoCs that list it in their extra modes
and add the 10G MAC capability to ports configured as 10GBASE-R.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

Running sashiko locally, it pointed out that the MR_AN_ENABLE write at
the end of am65_cpsw_nuss_mac_config(), which runs for every extra mode,
now also runs for 10GBASE-R. This enables SGMII in-band autonegotiation
in the port's CPSGMII block.

        writel(AM65_CPSW_SGMII_CONTROL_MR_AN_ENABLE,
                port->sgmii_base + AM65_CPSW_SGMII_CONTROL_REG);

We don't think this is an issue. The ports on the CPSW9G that support
10GBASE-R use the PCSR, which doesn't have in-band autonegotiation,
while this line configures the CPSGMII, used by other interfaces, so
the write is harmless.

Ports configured for USXGMII also use the PCSR instead of the CPSGMII,
so this behavior already happens in the driver, and in this patch,
10GBASE-R follows the same logical path.
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 30e054dc57985..f04ed95ba2ca8 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2072,7 +2072,8 @@ static void am65_cpsw_nuss_mac_config(struct phylink_config *config, unsigned in
 			cpsw_sl_ctl_clr(port->slave.mac_sl, CPSW_SL_CTL_EXT_EN);
 		}
 
-		if (state->interface == PHY_INTERFACE_MODE_USXGMII) {
+		if (state->interface == PHY_INTERFACE_MODE_USXGMII ||
+		    state->interface == PHY_INTERFACE_MODE_10GBASER) {
 			cpsw_sl_ctl_set(port->slave.mac_sl,
 					CPSW_SL_CTL_XGIG | CPSW_SL_CTL_XGMII_EN);
 		} else {
@@ -2827,6 +2828,9 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 			  port->slave.phylink_config.supported_interfaces);
 		break;
 
+	case PHY_INTERFACE_MODE_10GBASER:
+		port->slave.phylink_config.mac_capabilities |= MAC_10000FD;
+		fallthrough;
 	case PHY_INTERFACE_MODE_QSGMII:
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_USXGMII:

-- 
2.43.0

