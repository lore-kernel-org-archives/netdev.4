Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.16.113.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585189;
	b=b3LX1Fx2cuaY69nPp0UV25gQAqid7Od160f3L+8F1D6LoLus6r/jAwf01XtZWz/3RbKV
	 DZvOr+8kf8JvX3gceEQeygUU8UOn98paxxWpD+3vkHuMEV51bhz0P1bd8N1LrOKshej0I
	 da/nlzT28YtSzhVE5otauFivx5ncrzKn6A0DJPAjPMPTYlqQ1KfLWTcBP1B1L+pPZQVhq
	 cdB9taAeWHoZBq1kLCiN1/U4d+HNigbYjFoPJjePQjq5V1Fu5fZuXgxjYUPH/oCywkXou
	 1lVEZk5u6xF5vsaYkEwezIUwum1Qq4linvE/sQzZutqV0aT0r6/Q5NOotw5SRJv3THQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585189;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OacEPaav8FtKE6mzBOM8zVJIPRyWABShSJR/KHNmCSM=;
	b=nezMaqyUBM7o2+VGTXXxsl69l4JTvRtZbtb+L1Hev4Oks8vylPMGH8oCOdo6pzW6ScjP
	 ZcO52uWlEj0JcnqcQMu81kn7Z22FngTXf2GolzbPyrT9lk0a14blzMgvXCk3KAJOL5MDz
	 k55KrXotGxSZbeMhqc7Dl73fttseLTns/BvPUK7kzd28gNnsh+NkZevbZRc3HNEXGh8yI
	 QcYxrsjODKklCFbQ2DcM+S3hKuqljzNck6UTXpnCjwoQKJCTC/Lna3RFu7JFztA+1LMBv
	 WBldJmSQ9wet4u1YS6ySQqD3x+jYfKboVcxe/laLKniUUOSb+7myoQtiWtENS69VmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=3e8.eu;
	spf=pass smtp.mailfrom=3e8.eu;
	dkim=pass header.d=3e8.eu header.i=@3e8.eu header.a=rsa-sha256 header.s=mail20211217 header.b=q+MOX2E2;
	arc=none smtp.remote-ip=94.16.113.219
Received: from srv5.3e8.eu (srv5.3e8.eu [94.16.113.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X448 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D007D606A69B
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 19:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D007D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=3e8.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3e8.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3e8.eu header.i=@3e8.eu header.a=rsa-sha256 header.s=mail20211217 header.b=q+MOX2E2
Received: from [IPV6:2003:ed:4701:bca0:1083:b363:2e96:6af3] (p200300ed4701bca01083b3632e966af3.dip0.t-ipconnect.de [IPv6:2003:ed:4701:bca0:1083:b363:2e96:6af3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by srv5.3e8.eu (Postfix) with ESMTPSA id 569D6120166;
	Sun,  6 Dec 2026 20:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=3e8.eu; s=mail20211217;
	t=1796585118;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=OacEPaav8FtKE6mzBOM8zVJIPRyWABShSJR/KHNmCSM=;
	b=q+MOX2E2FP52wZ5qF9SxVJb0Vh0h//DMDs0/opuR3cBcOA+qL/sv5eZrGRB0NMWtdnigyT
	UsEyuzGVv2bPFFEZyhH2bY5U1pF8dB2FWs4wZd38ab2aYX+elm86jorGDxPVfDVY+ZBqHm
	n7Sx2IpL7s/fTQvWXdtKhJq1Vj4BoifapUGH96uMRghEpt8/VU6vt7DNZY3eq1yNDpn0YG
	C+MH+ibYcr9OKZI11THpUBEeSdr6BBb+FK/hNJdSsZxJK4QSqYLwIBl5I4J9t0tIgQoGdO
	uWrsf/eaPX8T4hMUn8Oyao2A8i+7S0SUGLOykU+9UapRvm7ixwj9xszzPfLJBg==
Message-ID: <9f39471b-8225-4baa-9916-102b9980eaa2@3e8.eu>
Date: Sun, 6 Dec 2026 20:25:11 +0100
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
Subject: Re: [PATCH net-next v7] net: sfp: probe RollBall bridge with one MDIO
 read before the PHY probe
To: Daniel Pawlik <pawlik.dan@gmail.com>, kabel@kernel.org, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk
Cc: netdev@vger.kernel.org, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, petr.wozniak@gmail.com,
 maxime.chevallier@bootlin.com, olek2@wp.pl, szymon.datko@gmail.com
References: <20261206140711.2753350-1-pawlik.dan@gmail.com>
Content-Language: en-US
From: Jan Hoffmann <jan@3e8.eu>
Autocrypt: addr=jan@3e8.eu; keydata=
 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
 AqNjQxfojjo=
In-Reply-To: <20261206140711.2753350-1-pawlik.dan@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daniel,
> - Treat -EIO and -ENODEV from the read like 0xffff and retry, as
>    get_phy_c45_devs_in_pkg() does since commit f333eb1ccd33 ("net: phy:
>    Map C45 probe read errors to -ENODEV during bus scan"); fail only on
>    other errors. Returning -EIO for every error, as v6 did, would move
>    the module to SFP_S_FAIL on a transient error (Sashiko AI review).

With get_phy_c45_devs_in_pkg passing through -ENODEV, shouldn't it be 
possible to fix this issue by simply changing i2c_mii_read_rollball to 
return -EIO or -ENODEV on timeout instead of 0xffff?

> ---
>   drivers/net/phy/sfp.c | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
> 
> diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
> index 915156743701..0018e92d0663 100644
> --- a/drivers/net/phy/sfp.c
> +++ b/drivers/net/phy/sfp.c
> @@ -2249,6 +2249,7 @@ static int sfp_sm_add_mdio_bus(struct sfp *sfp)
>   static int sfp_sm_probe_for_phy(struct sfp *sfp)
>   {
>   	int err = 0;
> +	int ret;
>   
>   	switch (sfp->mdio_protocol) {
>   	case MDIO_I2C_NONE:
> @@ -2263,6 +2264,23 @@ static int sfp_sm_probe_for_phy(struct sfp *sfp)
>   		break;
>   
>   	case MDIO_I2C_ROLLBALL:
> +		/* mdio-i2c reports a RollBall command timeout as 0xffff, both
> +		 * for a bridge that is still booting and for a module without
> +		 * a bridge. Retry after one cheap read instead of a full PHY
> +		 * probe, which times out on every register under rtnl_lock.
> +		 * Like get_phy_c45_devs_in_pkg(), treat -EIO and -ENODEV as
> +		 * nothing answering.
> +		 */
> +		ret = mdiobus_c45_read(sfp->i2c_mii, SFP_PHY_ADDR_ROLLBALL,
> +				       MDIO_MMD_PMAPMD, MII_PHYSID1);
> +		if (ret == 0xffff || ret == -EIO || ret == -ENODEV)
> +			return -ENODEV;
> +		if (ret < 0) {
> +			dev_err(sfp->dev, "mdiobus read returned %pe\n",
> +				ERR_PTR(ret));
> +			return -EIO;
> +		}
> +
>   		err = sfp_sm_probe_phy(sfp, SFP_PHY_ADDR_ROLLBALL, true);
>   		break;

As far as I can see, that would make this call to sfp_sm_probe_phy 
return -ENODEV immediately on Rollball timeout, without having to add 
the extra check above.

>   	}
> -- 2.56.1
> 

Thanks,
Jan
