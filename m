Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644929;
	b=P30idzZ2pstBS5tdJy3KnXMkuS4WAAiAQIibd3jKmpEpTpdEP9PI6dZ/roTNb0J9oT9z
	 jBWv0AOs2lkLQelUT59m8+tg+vz2LY21cVnJu7NNx71MGFYWXp31d+kCEFbNha15FT4KL
	 fH0qAV9hyrxqP2DCKq19+bZM/+2nQED2covFImTQzxA337Rg5KhPIzyOeStcHWFlzjAC0
	 qgq8rdoG4l3zX+yG+HbXfzamVR4hJSr+n1xvoNkTXLI82ew/dI43y/LDgTK42S3Akho3D
	 5xBfhKJ35bUo+PqE0ohS2oZVgwH7R0Qbz74rzwvoS2NDa1BNtxNuM9xR3N0VT7Jow3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644929;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=vcHTyspSfQhHgVBKqpygik+GUDjR9+oklQBNdTQH9yQ=;
	b=X97CsM6+v+Ww8paAcUGPDy8crb2TxO3XNbYoFsULaYIastPJRpGrp1NBwOWL9dKmI6XB
	 0ByTw1iH6wbHcbh3bC/GK3YP7jdfyBkqCN6G+lpSqQsTAPhdnvv7m6dxmgSe4dSSwl84h
	 Vx4EnP377zCHbdm3NkAgPtqHJ13g4hYMZk+AcHILrqopyz+47K65IDZ6QS3QtyEZ9Llpi
	 kW7WknNfa7J67Xv7m2fi8Mc5LjAi3+HJTMtCnuMK3Zew3PAv/nWgLj4wJvzb2gpS9eUiG
	 8kA5c92E669k9RkhYs/N9uBlWUH0F/mLIn3bTmJwvoLfsWETwXB4hQB8AYaDINvl3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=HaqUe9YJ;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E58606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E58606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=HaqUe9YJ
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 5641280D24;
	Wed, 30 Dec 2026 16:35:26 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1YmCqX0qQsQB; Wed, 30 Dec 2026 16:35:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1798644925; bh=Z3xyY7OJTbBchlTUOdNTsADK+ghrSs80iKAS0yFe2cA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HaqUe9YJzhjZTQSLVZGSYTvtJDC2P8qN2o0QnUun+HF3hc387HEBF/iLbHrzRpGx9
	 F3Q/xBK9bUH/sZ9Jtpb5eqwMn5IQvOx5C8uT6NSlAsDtprKtCS1/4fK2pmXX2td6JD
	 DlzGWg/vN2Kbwx21qmnaRSc/L/FVOvrhHbGDZzvkyw5HXNWxD9c8uLdoqKQ6zlt4/z
	 ofwz1KKZ3Ckn/rZoreDujXVNrD+MNLF0XavWla/8B0MjMSssK/B6Iffi4cxT+pV7HZ
	 gKt/oEXiv6zRbgMcWXTBZh8/Hqvv1Yz6Ni/a3wOG7+1F8AQ8/tgNT+U55mtiKGmJq2
	 C722E8uQIQ0Ww==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:35:25 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
 <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8365mb: decode jam table
 magic values
In-Reply-To: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
References: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
Message-ID: <ea50ac3f4b040c2af6b229c2bbae99a3@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hey Luiz,

On 2026-12-29 13:45, Luiz Angelo Daros de Luca wrote:
> The current RTL8365MB jam table is composed mostly of raw
> register/value pairs lifted from the vendor driver, using magic
> constants with no semantic description.
> 
> Replace the hardcoded values with properly named register definitions
> and bitfield masks to encode fields explicitly.

Always good to see magic values go away.

> +/* Bypass Ability Lock. Vendor code does not document this */
> +#define RTL8365MB_BYPASS_ABLTY_LOCK_REG				0x1349
> +#define  RTL8365MB_BYPASS_ABLTY_LOCK_MASK			GENMASK(7, 0)
> +

Coming from RTL9607C switch, it does also have this register and i managed to
get a documentation from the register file doc in [1] Page 36.
What the "1: dont latch the ability from GPHY" means is another question but
i think it applies to RTL8365MB too.

> +/* Vendor code does not document this but it is set to 1 at init */
> +#define RTL8365MB_ACL_ACCESS_MODE_REG			0x06EB
> +#define  RTL8365MB_ACL_ACCESS_MODE_MASK			BIT(0)

Could be identical to MODE bit field from ACL_CFG register from the [1]
register file doc?

> +/* Vendor code does not document this and only _H is set to MAX */
> +#define RTL8365MB_LINE_RATE_HSG_H_REG			0x03FA
> +#define  RTL8365MB_LINE_RATE_HSG_H_MASK			GENMASK(2, 0)
> +#define RTL8365MB_LINE_RATE_HSG_L_REG			0x03FB

That seems to be identical to RTL9607C's LINE_RATE_2500M register [2] but
split into high 3 bits and low 16 bits. Together they form a 18:0 mask so
yeah, i think it is just a RATE bit field. HSG is maybe a HiSGMII?

> +/* RMA Control Registers */
> +#define RTL8365MB_RMA_CTRL00_REG			0x0800
> +#define RTL8365MB_RMA_CTRL02_REG			0x0802

Maybe denote its bits as well even if they are set to 0?

> +/* Schedule WFQ Burst Size
> + * Vendor documentation does not provide semantics for 0x0301.
> + */
> +#define RTL8365MB_SCHEDULE_WFQ_BURST_SIZE_REG			0x0301

Looks very similar to WFQ_BURSTSIZE bit field of WFQ_CTRL register of [1]?

Hope that helps demystify things even further :)

[1] https://github.com/jameywine/realtek-doc/blob/main/datasheets/APOLLOMP_RegisterFile.pdf
[2] https://jameywine.github.io/realtek-registers/RTL9607C/register/LINE_RATE_2500M_0/
