Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321673;
	b=hes46NaHox5fV4YnhtL9IpYrWXM0MdARXc6nraqeX/f4NzGsnrOLb+BKa8RglQAf/3kc
	 rEAvI9j3T5hMo0jtfnffuFITjPxJuiMHHO6Y5C/TD/5HXxFc/4p7IzZuo9aKvZr0FF8f/
	 ZawYSaHN06/pELUMcP9Gz757y2w1xZVE9ZxGLgG1cy7O83ba2LUv6ZdylyF8dFZ8zSEeE
	 +ynfo3s599Oixoheb+8kgf5f0kl2qyvDE67T+WPc0hRStlXdjyATXSyI9nVtDxDGpmieR
	 24JbMJ0XpRQS2ev3V47xNjzl2j+WF6cBvLdgmc46tOympvs5zwCP0EGkWQs2BjQQaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321673;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=O+OZoj6BMvekF2sMRKW3+UkIzIwC+mOW1GthNPtlveE=;
	b=B9pf4rcus65bzL/YeH9ViEFWk6kJGSlzDhT6nq5ujF6/PvR7vCE0D7Kdl5XENVZDnLH6
	 Grj3y0Fwql3dFPlKvAgwymD2WAWdOvpY1RPvFn65axWV8HAXI2mOp0MUjshXFzFXSkEpc
	 B3nqw9+C0nwnldFMOQGmn0v/UaKgc27XsVQwFaO7ff7Lf+D8IOJvQjWhZbCE6kYEELvVS
	 9TPRSnrLMmwUZOna5aXOlX9KNHCS/8WBlujKWm8cWckZovjNKNxL9MilKezU/B24OfhOa
	 Lt8Wp1Zlvdru1rhNLKRhJwiz2lVARmwjmR6z8A1xIWyW8U3q9HxmC6N5c7+FD4/Gp4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=JB8W2Gkd;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA067606A690
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA067606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=JB8W2Gkd
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 36977A023C;
	Tue, 15 Dec 2026 09:00:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797321662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=O+OZoj6BMvekF2sMRKW3+UkIzIwC+mOW1GthNPtlveE=;
	b=JB8W2GkdvyOxn6UOlLJe4k33oVRZjiZs5pfjrLDErf661Ya3d09a4yre4OLpRp4haZIaXZ
	x3ucQf42FREL+amo7YIx7uz0TokXCwnCG+MxllScCj+kKZMiHw5BnIbrsYNyLjy9u7jQ7H
	E0YewTTGnIGaoZMuZxdCQf8EMnnMwY82l3rZMa/WDQy4YKB5gdmYm5pYrCC5YlA/cTeU1Z
	dq4vwBpZSOg1bUHpQvFml3W8qrZZ0h6ovu3gV62VxKQUlj94eTVxqAQXmriGCKGg2htzm+
	Xp3P8BKX6uXZeIhXlCmRVNeMIy3w9ac6oioA+NjqPaAyDl+2gH49Bgnv4Blk7g==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:00:59 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli
 <florian.fainelli@broadcom.com>, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2] net: phy: bcm7xxx: add BCM47622 GPHY support
In-Reply-To: <20261215071917.2814663-1-hjf3108@gmail.com>
References: <20261215071917.2814663-1-hjf3108@gmail.com>
Message-ID: <c83fa097a1ad6a7e3b07af27e0f3fabd@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 15.12.2026 08:19, Ho Jie Feng wrote:
> Support internal Gigabit PHY of the BCM47622 / BCM6755.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>

> [...]

> +static int bcm7xxx_28nm_bca_gphy_resume(struct phy_device *phydev)
> +{
> +	int ret;
> +
> +	ret = genphy_resume(phydev);
> +	if (ret)
> +		return ret;
> +
> +	/* Re-apply the AFE setup coming out of suspend/resume */
> +	return phydev->drv->config_init(phydev);

The SDK seems to only write the AFE values after a BMCR reset. Does this 
also work without?

> [...]

Regards
Nicolai
