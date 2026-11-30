Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045871;
	b=IAGbS29lrXNfcw+bWeBu97k6h27xBL3S6m2mHFtRTm4B4Roh9bgOMwPkPgqdg5int6QV
	 fet1jhAAL8Uz1Vv3D4e2jTlx3qHLebN728Q0HTGhzAHKa+Pevb18Jt+4TzfN/cysUmQga
	 PmKCpx/pbLFS6otetDC5lXmNXxyL1rPzQYllijTKOoD9G62EjPF3ufChhKLixZiGk90wl
	 Hpkebu9g3VXgEW+ghR/yWx0hb6DzBbzpw91nawfjkAz7ehh6DgH53l9St1qmz9GESxCt0
	 0KLvO84mHb+Ov1JMDV3m7c784v3CKW01/f3WG5lfVk/Mw0YEpVQ+l0yA3vK8ESQiDVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045871;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7bWVOsEJF04FDT4Y2fnMhHLQ3pUdip+0a9D5lTUOwZ4=;
	b=gTL02UtvNqmJBfAnepjc7CkJ2oNaCyEHRaumEESWdjFVcHDrbz1vfkNTBtCFrv8YZ9Uz
	 wJzrSSmehlVY2ZQKHWO3zH+fySmAwMV0kossbAI12/KrD4rBq5ozMjLznXiZ4wkmFR7er
	 uOjfDPSwuPdDJSxae1b60pZk+HFaSuUP29atQQ2Pvd7nTHrH9rZZV5r844UbxBlKfl1oV
	 pWlWEqd4PzjMIm9pSYLlGzBnFIMNUc7iOPNoNG3w1oLgNavcRClB2NzkCU9lzEC2flPp3
	 pUxN3RffzFpA4sue3oNUYjvPundwMPqhZ12KEy1K+xTAf8Y0+7Lj8GNSpwMg6c/UAzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="NN+/tZfQ";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDC0606A696
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 13:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDC0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=NN+/tZfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=7bWVOsEJF04FDT4Y2fnMhHLQ3pUdip+0a9D5lTUOwZ4=; b=NN+/tZfQ2Jtow9tQcNjaxkz1oV
	YSfU+bQFRDudgskB8YbKfLMzpPPN9esPRTp02rfdvDnGQucLKtLrYd9QSA4aDLuvyUt5TJSyqakCI
	GhCHppien4qe6VbTEI2r1frKBWV4sxqAa1DX7KiKjfbLX5ufk/jWVMPpo4Lqy2jAD1w0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY1Za-002NKJ-39; Mon, 30 Nov 2026 14:37:38 +0100
Date: Mon, 30 Nov 2026 14:37:38 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 10/14] net: phy: as21xxx: Fix LED hw control set for
 unsupported rules
Message-ID: <ba82c8aa-03d4-4e44-a0ee-93e71bb01685@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>
 <400a6e13-31fc-47ec-af3e-afccdf64655a@lunn.ch>
 <f827d08a-ea37-4af7-bf77-e389d0b236c7@collabora.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f827d08a-ea37-4af7-bf77-e389d0b236c7@collabora.com>

On Mon, Nov 30, 2026 at 01:29:45PM +0200, Cristian Ciocaltea wrote:
> On 11/30/26 5:01 AM, Andrew Lunn wrote:
> >> +	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))
> >> +		return -EOPNOTSUPP;
> >> +
> >>  	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> >>  			      VEND1_LED_REG(index),
> >>  			      VEND1_LED_REG_A_EVENT,
> > 
> > This works, but maybe:
> > 
> > 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
> > 		if (rules == as21xxx_led_supported_pattern[i].pattern) {
> > 			val = as21xxx_led_supported_pattern[i].val;
> > 			return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> > 			       		      VEND1_LED_REG(index),
> > 					      VEND1_LED_REG_A_EVENT,
> > 					      FIELD_PREP(VEND1_LED_REG_A_EVENT,
> > 					                 val));
> > 
> > 		}
> > 
> > 	return -EOPNOTSUPP
> > }
> 
> On upcoming Gen2 PHY the LEDs are meant to be driven by the firmware via IPC
> rather than by writing the vendor LED registers directly.

Why would a vendor implement an IPC, when MDIO is already an IPC?

It seems to me the quality of design of PHYs has gone down in recent
years.

Anyway...

> 	info = aeon_led_find_pattern(phydev, rules);
> 	if (!info)
> 		return -EOPNOTSUPP;
> 
> 	return data->led_ops->set_event(phydev, index, info->val);

This is fine. I just did not like the:

	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))

but that seems to be going away.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
