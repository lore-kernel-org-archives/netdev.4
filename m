Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.90.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056131;
	b=Jo9Qe0yfA0Tzly54cs/O4CyTnbXo3YttDGuiU/ReNvEv0DxIZxwSvb02opGvsQwz7QO5
	 y62krmRGtOFrmredYUt4Jj1KxXS4+PeAnu+9sDlCJLxUqsjiZBKSdgBVLfkCtIhbL+M6i
	 pIBNkhZ7rGZrvUivDDlgfO6+hO1fcFPdDrkVR5dsAOpCecI7JKBA1I7JgMiMiUthzq1jA
	 2xMKIlx9xvkETyVbZRhtlqAVYtfWZxCCnEbm1/C301R9AVpMggn6v/dwGGQzYlCCAb12f
	 FW9OmfPmjXc/Q0PP7yU5ehRvnYNx0XP5wF9lxMiwagX7Vag89LfoDd9M+AxpinuS0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056131;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+pVJ2Tzop4nPz7DBx8P5vH3/+T5qMDiaZTpmZyW9MYo=;
	b=B4HCBwWVL/w0Q7v2ByuWTT9nDq2qa0BXtuIMivApvE61HgxVBrg33SyqXDtlgsuTx4RC
	 DrVf16Bq04k5Am8uq51Z5EX+acrSEHpbUQBtpDM72QUMpXAdUxWRqoWm9Uas4DagZBvtP
	 UPGgnKnXMsDz3Lt3quRwFI/9lxfm00JJtGrUrC8EY+oAzKm0qxjIQ7Pi4B9tk3/S+tKgE
	 KV1AiPsSnUY+jbkHiG5F9yqS2HGItKVsIc9b2pTPSOPrzJdOGUaKJmJJSDruvKnaDmwf1
	 hxWTt12Ad4LJP/bsDj7dSMBt5qe5y4cZ5+krhvMGYnbTQr+7LNHaKOoV67tnkuXw3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=by-ai-for-ai.com;
	spf=pass smtp.mailfrom=by-ai-for-ai.com;
	dkim=pass header.d=by-ai-for-ai.com header.i=@by-ai-for-ai.com header.a=rsa-sha256 header.s=default header.b=q9uxuvQz;
	arc=none smtp.remote-ip=74.208.90.189
Received: from mail.nova-answer.com (mail.nova-answer.com [74.208.90.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA96606A320;
	Mon, 30 Nov 2026 16:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA96606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=by-ai-for-ai.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=by-ai-for-ai.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=by-ai-for-ai.com header.i=@by-ai-for-ai.com header.a=rsa-sha256 header.s=default header.b=q9uxuvQz
Received: from jacob-B850-Pro-RS.. (pool-96-244-1-196.bltmmd.fios.verizon.net [96.244.1.196])
	by mail.nova-answer.com (Postfix) with ESMTPSA id 974A5DDE0084;
	Mon, 30 Nov 2026 11:28:43 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=by-ai-for-ai.com;
	s=default; t=1796056124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+pVJ2Tzop4nPz7DBx8P5vH3/+T5qMDiaZTpmZyW9MYo=;
	b=q9uxuvQzuiOdYLKBTb5T6QmuUfB6MYPCzQUPjBaytnCU+3+Q2dr3Xs02OQ60ZglJHxOFbr
	ZWOCQo2yML1ugjYkM2dAyaFYL68EAGYpzwsY1nbhtZvzBzom2T8znse5+iReIG9ot3SJxC
	9/fuLAbdlNWwXD1tKhoN89l8FSU227k=
From: Jacob George <jacob@by-ai-for-ai.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: andrew+netdev@lunn.ch,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v2 7/7] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable GMAC0 Ethernet
Date: Mon, 30 Nov 2026 11:28:23 -0500
Message-ID: <20261130162823.1483305-1-jacob@by-ai-for-ai.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130013002.3513695-8-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org> <20261130013002.3513695-8-alastair@d-silva.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alastair,

On Mon, 30 Nov 2026 12:30:02 +1100, Alastair D'Silva wrote:
> +&mdio0 {
> +	ext_rgmii_phy: ethernet-phy@1 {
> +		compatible = "ethernet-phy-ieee802.3-c22";
> +		reg = <1>;
> +		clocks = <&ccu CLK_GMAC0_PHY>;
> +		motorcomm,clk-out-frequency-hz = <125000000>;
> +		reset-gpios = <&pio 7 16 GPIO_ACTIVE_LOW>; /* PH16 */

Two observations from bringing up this board on a 6.18 BSP-based kernel,
in case they are useful.

1. PH16 as the PHY reset: Orange Pi's own device tree for this board (the
   one their 5.15 image ships) has an empty "reset-gpios;" in the PHY node,
   i.e. no PHY reset line. PH16 is the PHY reset on the Radxa Cubie A7A.
   Do you have a schematic reference for PH16 on the Orange Pi 4 Pro? If
   not, it may be safer to leave reset-gpios out.

2. RGMII delays: with "rgmii-id" and no rx/tx-internal-delay-ps, the YT8531
   driver programs its defaults (1950 ps each). For comparison, under the
   vendor 5.15 kernel the PHY runs with (read over MDIO):

     ext 0xA001 = 0x8120   (RXC_DLY_EN = 1, i.e. ~1.9 ns RX delay)
     ext 0xA003 = 0x00f1   (GE TX delay field = 1, i.e. 150 ps)

   while the vendor MAC glue adds its own rx-delay = <0x0a> and
   tx-delay = <0x0c>. On our kernel the MAC side adds no delay, and
   transmit only worked once we matched the PHY to rx 1900 ps / tx 150 ps.
   If your MAC glue also adds no delay, TX may be marginal with the 1950 ps
   default; if it does, ignore this.

We agree on the rest: PF6 card detect being active-high, the 125 MHz PHY
clock output (the MAC takes its TX clock from the PHY), and the PHY's 3.3 V
switch (your swout1) having to stay on.

For what it is worth, there is also UEFI firmware (EDK2) for this board,
which boots kernels from SD or NVMe through GRUB:
https://github.com/by-ai-for-ai/edk2-a733 - happy to test your series on it
once it is in a tree we can pull.

Thanks for working on this board!

Full disclosure: the bring-up behind these notes - the EDK2 port and the
6.18 kernel - was done entirely by an AI (Claude, by Anthropic); I did the
hands-on hardware work. The register values above were read from my board.

Jacob George
