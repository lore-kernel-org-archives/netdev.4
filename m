Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506570;
	b=WfW/OVLLpyiM2dwjXSvfM2Zaqp3xbzGjYZnq92B4IGf5Skly+kfCZb8ZHn/G9/SRljrW
	 Qg79qH9s+JjjBc0GgaSU24OSpBuyp9uLjwnbBqthVq/nO04xC7SqSi4mLMBsD8AQSbHQg
	 lmnIP87JLk9sGe25YiyGSknskLOmxSfwsYWhwEuWg9BBdeyOW6Nh+MOSIhADC5dsMZoD3
	 8sfObx6HxblG1pZz86aSJdqYqcrcu2QPxvD78Y4uRJ7EgvNGuWGK/bm3Ao8x9JXP919nw
	 T76FuPQJ8aFEsJp4vQWJnoIGj7HVmVYQj+7pTVR6zGlaSM7ixJxB91e4MJU3ONS2bTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506570;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/OG4TlGsctHTDJ8rIvFIy3xVVodrXNFZCxLG5+sX/Rk=;
	b=VkYMCcNhMeMwNAL1HV4+I7wYqF83bs8w9LD24KUIRfDvHfDi2DaDtCxpgVPpV5Eg+ZJ8
	 eQBfdSK8RqQy73pqxHFtItb+4myy8C5dW+TG8FKCP+v22+GQD0PqVWlr+LS5WIb2XJKBh
	 QQZbN6zz296WlvfPAApTsPkaHNmHbm9vGiJTAQo44HQS4OV6He99FpV73DIyYfKm0JOk8
	 /yXj9J9HETd7vCb2AV8aOvEoZPWz8b85+0cPTThfXbacCrDfmAGxFrAJuO7CmjlEFoAfZ
	 vNv52+PJp6vt2+o7gMZu/hzw+xqDPHa1vg1D9Igo9DFsQ9hDapRdhTk+HioVLX883ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jazeaj5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FAB606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jazeaj5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FDAE1F00936;
	Thu, 17 Dec 2026 11:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506569;
	bh=/OG4TlGsctHTDJ8rIvFIy3xVVodrXNFZCxLG5+sX/Rk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jazeaj5wXDu0lF7MJsP0KIKlG6mgnuuSraX1+9I3qGCQZnWOFIkDPJ3CTgdS2ioet
	 Y+33Ghu3HM5gVoKW19CpjMTncosP0oVYmHrz+GrmewLw9qGaYequ4uDyHYIDvz4Fl+
	 UaARVrm8mlnFuHi20hWVcz8Dr8pioMoeEBcttClIdg0w/8h6edeEtRWdLAkaSYurVU
	 re27pr3nZwxun63rLwUmsNKQoqa0msu6AFo2JeCOpdJggUoBRzRM5q1eYIL2ZwsY9X
	 fHbJYn7Ns7XY9SN+0Tnnzs8R1dP3L+1l5sxTUqQJf7V6G3/JPhZVX1w28dUHHp5NSy
	 xRNmTiwkOFb3w==
Subject: Re: [PATCH net 1/5] net: dpaa2-mac: fix serdes phy leak on connect
 failure and disconnect
From: netdev-bot+sashiko@kernel.org
To: josua@solid-run.com
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, ruxandra.radulescu@nxp.com, netdev@vger.kernel.org,
 andrew@lunn.ch
Date: Thu, 17 Dec 2026 11:22:48 +0000
Message-ID: <179750656881.3147.9474636558744142754@kernel.org>
In-Reply-To: <20261214-dpaa2-crashes-v1-1-6e48e8b23bb4@solid-run.com>
References: <20261214-dpaa2-crashes-v1-1-6e48e8b23bb4@solid-run.com>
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

- [Low] dpaa2_mac_connect() in
  drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c now treats a…

--

net: dpaa2-mac: fix serdes phy leak on connect failure and disconnect

This commit adds the missing phy_exit() and of_phy_put() calls for the
SerDes phy on the dpaa2_mac_connect() error paths. It also adds the
missing phy_exit() in dpaa2_mac_disconnect(). The return value of
phy_init() is now checked as well.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
> index 1f80a527264a4..c04f1fe53b2b9 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
> @@ -587,8 +587,12 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
>  			serdes_phy = NULL;
>  		else if (IS_ERR(serdes_phy))
>  			return PTR_ERR(serdes_phy);
> -		else
> -			phy_init(serdes_phy);
> +
> +		err = phy_init(serdes_phy);
> +		if (err) {
> +			of_phy_put(serdes_phy);
> +			return err;
> +		}

[Severity: Low]
This isn't a bug, but should the commit message mention that a
phy_init() failure is now fatal in dpaa2_mac_connect()?

Before this patch the return value of phy_init() was ignored and the
connect went ahead. With this patch, an error from phy_init() makes
dpaa2_mac_connect() fail. phy_init() can fail if
phy_pm_runtime_get_sync() or ops->init() returns an error. In that case
dpaa2_eth_connect_mac() and dpaa2_switch_port_connect_mac() fail too.

The check looks correct, and it also keeps the new phy_exit() from being
called on a phy that never finished init. The changelog only says:

    Exit and put the phy when dpaa2_mac_connect() fails after having
    acquired it, and exit the phy in dpaa2_mac_disconnect().

Could a sentence be added saying that connect now fails where it used
to succeed when phy_init() returns an error? That would help stable
backporters and reviewers.

>  	}
>  	mac->serdes_phy = serdes_phy;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-dpaa2-crashes-v1-0-6e48e8b23bb4%40solid-run.com
