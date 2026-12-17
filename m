Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502507;
	b=L0ZA3FnHS0q2RoMQ8iO+/Ny+RbrlWfAwGwm4FzRQbKwWBLwb/hTd18G3+sXujr0GSzyu
	 D1ZR4cmxUUaA6zYPv/X8DrT+upbJ3gqP9H3eF2PJsGUGZCsv0UFC1/rsyBC0f1XiFTJYv
	 dRP62bK3u8Dfw62s5GzQMp5I1/uSjDyhD6EwAPtWuAe+TXDU+8OrlanHLFRYZIUXYCyzV
	 75+LBoaFgc9yGQYIGGPxTdaUuruNETbdTvfWTnSLZf1c4W9j9g4uIHCCKBI9Iizxr8D6O
	 0ZtBWjG9nP0zVyH+7IAbm0Rdwffp073dctNsan8O3XH+ZzrHEZvq7v3yO+5yNjwj6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502507;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=T4YKg6VyKV5JMYkFUAMARqkQsrErDzV3lozH+9m0A70=;
	b=YAJNCyAIqiRBa6sTzaqdOAIUWs5HFLFNwN30HuN8KOLdeDq7J0UKHXOnbAVqMZkoJmYq
	 rq2wustb/MX778hBx86IwcA4t3hvT281IK02Qw0rg7+T1gmm2rHMNDiGfj3zoruAQrnAI
	 5OMgWSSwv7kSdnVChvmD98f7ofLBpDga+dXUYv3bg5BzyIzruAgsTTrSWuWOoY50frz5p
	 j020t9+X1SntNs5Mo5GmhRfQ+zf+vB48SCcaxGDaH66AhZ6sssbdoVYHnX44doW4F+NnA
	 AaI7y4qDxT8sR2DGYwutqn70c2XN8uv3ZiBOa9yll83WYwGOXnB5mREK/8u2Y+CwaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fM+ieMtE;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD9D606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD9D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fM+ieMtE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9FF3E1A19EE;
	Thu, 17 Dec 2026 10:15:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 73D66604ED;
	Thu, 17 Dec 2026 10:15:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3DE7C103C1F92;
	Thu, 17 Dec 2026 11:15:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797502504; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=T4YKg6VyKV5JMYkFUAMARqkQsrErDzV3lozH+9m0A70=;
	b=fM+ieMtEqwGDvmy/l6L/BAelx+BQQz5ScQqEApGgXF0iIxtd1QvROwkCYa3s3oJWwEPkAr
	cX2gJ3s6h2gJjzAJvnOcrkOD7YvZVdAXxMWh0cL4y2Jc5x9jC2b8Jw7M7VAi//LejFX1Ul
	YT+Nd/8ssMn6j1ogh7kqJdqe9wLFMcsPIOGzM5Fr+RLDYlwQ7DvB6duow4rjukZTCeYwWw
	rqR1o1oaKHrpO7MCUAnv0XqjRB97810F9LdBSMiFqgUtMJpRN9EVteqLDBwQuhaj4XaNVX
	lFcMLEyodRGDGqACyGDjTt8qwd30nJa3uZcBis2jHpYbRrx64u0VE4kudmftcg==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 11:15:01 +0100
Message-Id: <DNMXGHDSKDX3.16GV9XMZXAPUG@bootlin.com>
Cc: "radhey.shyam.pandey@amd.com" <radhey.shyam.pandey@amd.com>,
 "nb@tipi-net.de" <nb@tipi-net.de>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
To: "chan luna" <NicoleBarnes6102@outlook.com>, "conor.dooley@microchip.com"
 <conor.dooley@microchip.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH net v3] net: macb: check pdev->dev for wakeup around PHY
 PM
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DM5PR20MB2134C50276AD43E743322607D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To: <DM5PR20MB2134C50276AD43E743322607D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello chan luna,

On Wed Dec 16, 2026 at 2:17 PM CET, chan luna wrote:
> From: luna chan <nicolebarnes6102@outlook.com>
>
> macb_probe() and macb_set_wol() keep Wake-on-LAN state on &bp->pdev->dev,
> but the phy_exit() and phy_init() guards in macb_suspend() and
> macb_resume() check &bp->netdev->dev, which is never wakeup-capable.

Agreed.

> Because device_may_wakeup(&bp->netdev->dev) always returns false, both
> guards always evaluate to true and a WoL suspend calls phy_exit() while
> the MAC is armed for wakeup. On ZynqMP SGMII this drops the PS-GTR lane
> refclk, and on resume phy_init() logs "phy_power_on was called before
> phy_init" and reprograms the lane PLL.

I dislike this paragraph for its assertions about what happens on a
given platform. It makes it sound as if you tested, especially the
quoted log line.

Also why talk only about ZynqMP? The code you are changing is used by
all platforms with a MACB/GEM IP.

> Check device_may_wakeup(dev), like the other PM checks in these
> functions. Keep running phy_exit() and phy_init() when !netif_running()
> since macb_suspend() returns early without arming WoL when the interface
> is down.

OK so for now we talked about going from:

   device_may_wakeup(&bp->netdev->dev)

To:

   device_may_wakeup(&bp->pdev->dev)

That I understand.

But why change the phy_exit/init() when the interface is down?
That change isn't justified.

I don't say it is wrong, but it sounds unrelated and needs to be heavily
justified. Most importantly, it must be done with hardware to test with.

> Found by code inspection; compile-tested for 64-bit RISC-V with W=3D1,
> not tested on ZynqMP hardware.
>
> Fixes: 6c461e394d11 ("net: macb: In ZynqMP resume always configure PS GTR=
 for non-wakeup source")
> Fixes: f22bd29ba19a ("net: macb: Fix ZynqMP SGMII non-wakeup source resum=
e failure")
> Signed-off-by: luna chan <nicolebarnes6102@outlook.com>
> ---
> Changes in v3:
> - Keep calling phy_exit() and phy_init() when !netif_running(netdev), as
>   macb_suspend() does not arm WoL for a down interface.
> - Update author and Signed-off-by name and note discovery method.
>
> Changes in v2:
> - Fix inverted condition wording in the commit description.
> - Request hardware WoL testing on ZynqMP / Microchip platforms.
>
> Radhey, Conor, Theo: if you have access to ZynqMP or Microchip hardware
> with WoL, a Tested-by on WoL suspend/resume would be appreciated.

Just to clarify: I have somewhat of a feeling of aversion when reviewing
this patch. It probably read through with my review above, sorry about
that.

I'd be happy to help someone working through some suspend issues trying
to fix their hardware; but here what we are doing are guesses on the
right approach.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

