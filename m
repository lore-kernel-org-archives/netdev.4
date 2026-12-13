Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141141;
	b=pjwlQPB3tLVX6hwSjTKp6fLzRnulkqjsvDiTaU4u34EBBZoPvhnfeBBNibqfehwSPO7e
	 SRBijTiS7o5G46e4J4bM9A7IV3V8mfiONX3WL+RO8jA/BSq2jTdbxGbnCn3Lj6EnIO5Eu
	 dRWhfp/90+cXnTsnTEbWFnDS0TNXf3e54pgmStKxn94CX0Aqiyj2z97+dlWxiVeW51jLX
	 stYNkoF3Iyiy+NTtgBWp2ukVpZrGpsd5Cp0Ik5aOgs5ToLN2dDiYS7Bt5FGBxS83tFhfW
	 +UAQv6qfcc7TwboQfyE0BMsHdGhGNssIeRfaLaHsbHpPtdMvg4kMwjohLv0jGa+5tAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141141;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=264L2Su+vx8hGi1eU+TS0l9vzqgztcOBDXJiJ8IRww0=;
	b=RYNXen27tc+WnwIhm9EUKPFnrKdubu3jDIbGO0/pmBTM393Dd7Q2x/mENcBsPV/pJtxe
	 AX4MDISVFO4jVMYJSaVeXW5z8VgqAPsJD8H2Yo3bnYwW0edZ0lIj15rX/zkU6wruB9Ear
	 FwjIBKdQfrw/M3g8fwPQvrv/d7KAgH1+f8ZUoN5C3Ut96vDv+0kXrmmGAMSJvcoHYwZZG
	 Isev3jZ1FJXpPW64g4plaxXXwsSvaICU0hH9ISi5AP+s/oaPqhbslBm8lTLEHOVigV/NO
	 xUvnfiKJnapvHaGZ27t3MXk49RtaVqrb2W5clIlrIdRKJewm/UZQmxQRO1KbYugVQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kB5R3pYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EE8606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kB5R3pYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BE61F00936;
	Sun, 13 Dec 2026 05:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141140;
	bh=264L2Su+vx8hGi1eU+TS0l9vzqgztcOBDXJiJ8IRww0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kB5R3pYCDOpkU5U7EIXymuFpwaVs80owr3EyINjBMnGSEXr5iaRSpTLgjzKnQsysR
	 GMXdQe+bla/yYzxC7pPzAj0o9l71F1N0wl1kHL/vwNn/KdvpDB8KY7qV2nSO46SiIg
	 ZhxxtgWTsOHmyjMKKTHK+WBwo6tFYtdeSJ7zKHe5u2O/hALxiNNZ33QfCJ1QKDTdwp
	 2yuebkDjzpRYWtanlodxuq12/pkQ2AnIcAzGWEMVee/YYTs/4Lc6tVz1guHn5Fo9SX
	 ZBfNte0fKISVIRVjA9WhjqUPt+JvaNRjY0tyjKRm5BPRBugQSXr2+F11e7q8ZqCqK2
	 vY6yhFLudMqDQ==
Subject: Re: [PATCH net v2 01/11] net: phy: as21xxx: handle stale link status
 during autoneg
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 05:52:19 +0000
Message-ID: <179714113956.3136.6525027950093183775@kernel.org>
In-Reply-To: <20261209-as21xxx-fixes-v2-1-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-1-a867366a7806@collabora.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] net: phy: as21xxx: commit message cites nonexistent
  MDIO_STAT1_ANEGCOMPLETE

--

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c
> @@ -657,6 +657,13 @@ static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
>  		return status;
>  
>  	phydev->link = !!(status & MDIO_STAT1_LSTATUS);
> +	phydev->autoneg_complete = !!(status & MDIO_AN_STAT1_COMPLETE);
> +
> +	/* Consider the case that autoneg was started and "aneg complete"
> +	 * bit has been reset, but "link up" bit not yet.
> +	 */
> +	if (phydev->autoneg == AUTONEG_ENABLE && !phydev->autoneg_complete)
> +		phydev->link = 0;
>  
>  	return 0;
>  }
>

[Severity: Low]
The commit message says MDIO_STAT1_ANEGCOMPLETE may be cleared before
MDIO_STAT1_LSTATUS, but no MDIO_STAT1_ANEGCOMPLETE macro exists in
the tree. The bit this hunk actually tests in as21xxx_read_link() is
MDIO_AN_STAT1_COMPLETE from include/uapi/linux/mdio.h, which is
defined as BMSR_ANEGCOMPLETE.

There is no functional impact, since the code uses the correct macro.
Could you fix the name in the changelog when you respin? That way
anyone grepping the history for the symbol later finds the right one.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-as21xxx-fixes-v2-0-a867366a7806%40collabora.com
