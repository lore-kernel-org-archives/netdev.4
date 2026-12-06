Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567483;
	b=CWGgvgbIJK3cvrTtoK0I/HRqm4T7l1hucgF9wMaz6mPzJPg4/jcrlbKz3DzMle80rwVP
	 pON5VjDqCbquXadc8c4O1jr8qIkmFWlPDXLUnfnrl8257fj6ZE5r37xt7AUc2d/2DXk/C
	 ZhVJbg7SFk6EIDkJc+Qs8d6oZErjCJlnUh6TBmi9Sk1njfFG9eEFAe2L8ln0U16uEybxV
	 VctSbYxdMa90Gzr52C4ydtIPKHXRBFoUaFRO/xv0rxAzPKE13N5GkZJz5marnEmMdb52L
	 CkUUliXfjNjLkRN47aqa+6ZdMTGPO+a/DG/tTPeXW7Xshd3u++68jNfrRaxxIeoThVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567483;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=YTl0xqtPtmbXH3dlBCM6djAXO4Cvm4XnRMbAYVyZzxo=;
	b=WobLHCd7tz2psTwqSLWxaqZ1QpvK3MQo0ZUU1S8h7xW0mXADi+a0XhdC7/imE2241EJ/
	 nbPwKIF9N07Wigjr2d7y+12SgaAdlzjViTFLrooa7xcOHFWzDDVbxh4RpgBp+8e5PzPAO
	 vLnVwdZbkXG09YpRypYrB/43ryaau6FjV4Wjga9/YLVGa0LtqLJNc2sPra2c28ldfc99y
	 UgWAUi7oCTIfUYMxhP9P7RGdySoFna96LuQ0ljwt88l3w1xFwcPJODVOvXj3SgSgaxRvq
	 MgVwamtdfzFA5+7EjJ/uhvaZMCwyrT1x1LSk9i4HpiXflJchyOkqG+KjJQ6nonGjFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NrKhbG+B;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18B7606A321;
	Sun,  6 Dec 2026 14:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18B7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NrKhbG+B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 98FCEC026D8;
	Sun,  6 Dec 2026 14:31:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B56C3604C0;
	Sun,  6 Dec 2026 14:31:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60D2F11EA1788;
	Sun, 06 Dec 2026 15:30:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796567477; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=YTl0xqtPtmbXH3dlBCM6djAXO4Cvm4XnRMbAYVyZzxo=;
	b=NrKhbG+BnJAtBBiLGz6p/NspnJEAsOztUy3oz26wxOXTZMXh8U+V/tlLbWHfyNGbDcMgyo
	A4Bg7FegLr7LP/W1EysCnhHjP8dWnVCEv5WTj+8FLUMWvgO9DK0NID6+zbNf5yBdeo1gBc
	W3n61bCcpM7cXQ3PAuZYN+h7Rv/mdvN8+HeLmn+/oUyuDiuuLYCIjkHJp7F1zfWsWycG8H
	mqLMr8K8QHIeJeBWxsHe++fCi6hwny6ME2j6dtsY6SN18OJyGxNlfh1xOrClUjfolgprE1
	ht5QyInR9Il5yeT5q/Dsoo36sRI+F6XDJhoyE7c51pXr+D+d8umSmeUa+ps8/A==
Message-ID: <762d81b0-6f2b-4568-b500-9ad06a9d5b04@bootlin.com>
Date: Sun, 6 Dec 2026 15:30:58 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 03/12] net: phy: Don't create the sysfs links for
 PHYs behind a mux
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, andrew+netdev@lunn.ch, kuba@kernel.org,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, kabel@kernel.org, sebastian.hesselbarth@gmail.com,
 gregory.clement@bootlin.com, hkallweit1@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 christophe.leroy@csgroup.eu, herve.codina@bootlin.com, f.fainelli@gmail.com,
 vladimir.oltean@nxp.com, kory.maincent@bootlin.com, o.rempel@pengutronix.de,
 nicveronese@gmail.com, horms@kernel.org, marcin.s.wojtas@gmail.com,
 daniel@makrotopia.org, dimitri.fedrau@liebherr.com,
 frank.wunderlich@linux.dev, p.ameruoso@live.it, f@lex.la
References: <20261204110622.1106492-4-maxime.chevallier@bootlin.com>
 <179647310509.3146.4826722371590579464@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <179647310509.3146.4826722371590579464@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/5/26 13:18, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.

[...]

> [Severity: Medium]
> Does skipping the whole helper also drop the attached_dev link for mux
> PHYs? phy_sysfs_create_links() creates two links:
> 
>     err = sysfs_create_link(&phydev->mdio.dev.kobj, &dev->dev.kobj,
>                             "attached_dev");
>     ...
>     err = sysfs_create_link_nowarn(&dev->dev.kobj,
>                                    &phydev->mdio.dev.kobj,
>                                    "phydev");
> 
> The attached_dev link is created under each PHY's own mdio device kobject.
> Several PHYs behind the same mux therefore can't collide on it. Only the
> netdev side "phydev" link can conflict.
> 
> Later in the series, phy_mux_attach() calls phy_mux_port_bind_phy(), which
> sets phydev->mux_port, and then calls phy_attach_direct():
> 
>     ret = phy_mux_port_bind_phy(port);
>     ...
>     ret = phy_attach_direct(dev, port->phydev, phy_flags,
>                             port->interface);
> 
> phy_attach_direct() still sets phydev->attached_dev = dev and adds the PHY
> to the link topology. Every mux PHY is attached to the netdev, but
> /sys/class/mdio_bus/<bus>/<device>/attached_dev is never created for any
> of them.
> 
> Documentation/ABI/testing/sysfs-class-net-phydev describes attached_dev as
> a symbolic link to the network device this PHY device is attached to. It
> makes no exception for muxes. The phydev entry in
> Documentation/ABI/testing/sysfs-class-net doesn't mention the mux case
> either.
> 
> Skipping the netdev side phydev link seems fine, because phy_mux_attach()
> sets dev->phydev = NULL anyway.
> 
> Would it make sense to keep creating attached_dev for mux PHYs and only
> skip the netdev side link? If not, could the exception be documented in
> the ABI files?

True yeah, I can adddress that, so in sysfs :

 - phydev's attached_dev stays
 - netdev's phydev disapears.

Maxime
