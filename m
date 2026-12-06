Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597780;
	b=TIvCovVhWEZBnni4KmIPrYsz6sDfGEMM4dbXN8NS5DRMZCSqN9XxpZlD+8kBUviDA+4E
	 BhYm2KOSKo2rVVysNBbaQtjrRZh2YwfhzBAfFqHI0QUc/f+qDQaEMX4ocbYR28jyC4bQJ
	 SNcxe7skheqRcTQ2kZy4bUWfjU+jYtHassd1cv6Ov1Ns0Pgb108aaTun8RomZYNQn9r/t
	 K4kt/F3lAkHD38pA88fi1ajCkzZUra2v+FHrjqaooTYzUT/uxE5+OU7IdEGhmLDKvA9RO
	 I/bDVKIPMJFjsTE7mp6GVKUcv0oO6TU3mePVCqOGFJ000OoOPlSgNHXCjl1RcUt75uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597780;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IvtUTpntYLEiLhyJUj0uQiXd31stolCdDUu0uRtwoYo=;
	b=G7vrePgwU0t4Q0kbvW5U5YeEvKEvwcW2HKGULHHwlXLOcHOt8SMY05FKdpK/YSjWwueU
	 rNYymOyNVxo4JIXiC9/nW6+Wx9IzUXcJ5K2b6c1WXTSkXkExXhjzC5aWRr5pPubxaJy4l
	 iTOBwmhzm1ilyEAip03vHrHSwadFTVfyCpxV6dzDg0RbmXND0JBkeXsmAzV1GO8COGV0a
	 BaHvnrn6TODPTcu1SlRGU6UEWiA8BtY6YTzJkZIFvNYxBYspAyAJ1m0kYpvwoc6BRL9/b
	 iWgqatdN9vhp9BeshHe5W1p3WISyrbMjgPqqXh20smvrNZjv5jv2VpN79s3vlpen7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YhoWJJMe;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CB2606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YhoWJJMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=IvtUTpntYLEiLhyJUj0uQiXd31stolCdDUu0uRtwoYo=; b=YhoWJJMewdZ+qRMbHEIub90T3U
	O54LsvGIE4+EWT4iI8E/hJzY6j5TfCH7V4J4oLXZyLMxF/0lPWFJ5NfLk0h90+tbyKKmgC5mTVONH
	s0LrqJPZq+s8dKG+UZxLZaHqCxXRf5DUi6H8wKDrZsu1dPrSJVEAstpTnyreUCUFpcf4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaL9U-003a4M-9s; Sun, 06 Dec 2026 23:56:16 +0100
Date: Sun, 6 Dec 2026 23:56:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Muhammed Sariyildiz <asiyee994@gmail.com>
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, nic_swsd@realtek.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net-next v2] r8169: handle PHY read errors in
 RTL8168H/RTL8117 setup
Message-ID: <3afe1ef5-e271-454d-8fbe-274b283218e4@lunn.ch>
References: <20261206140301.13740-1-asiyee994@gmail.com>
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
In-Reply-To: <20261206140301.13740-1-asiyee994@gmail.com>

> @@ -3905,11 +3905,14 @@ static void rtl_hw_start_8168h_1(struct rtl8169_private *tp)
>  
>  	rtl_pcie_state_l2l3_disable(tp);
>  
> -	rg_saw_cnt = phy_read_paged(tp->phydev, 0x0c42, 0x13) & 0x3fff;
> +	rg_saw_cnt = phy_read_paged(tp->phydev, 0x0c42, 0x13);

So you have decided an error here is actually important.

> +	if (rg_saw_cnt < 0)
> +		rg_saw_cnt = 0;

But you think the best thing to do is silently continue, using a made
up value? Do you think this is actually going to work? 

> @@ -815,13 +816,15 @@ static void rtl8168h_2_hw_phy_config(struct rtl8169_private *tp,
>  		phy_write_paged(phydev, 0x0bcf, 0x16, ioffset);
>  
>  	/* Modify rlen (TX LPF corner frequency) level */
> -	data = phy_read_paged(phydev, 0x0bcd, 0x16);
> -	data &= 0x000f;
> -	rlen = 0;
> -	if (data > 3)
> -		rlen = data - 3;
> -	data = rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
> -	phy_write_paged(phydev, 0x0bcd, 0x17, data);
> +	ret = phy_read_paged(phydev, 0x0bcd, 0x16);
> +	if (ret >= 0) {
> +		data = ret & 0x000f;
> +		rlen = 0;
> +		if (data > 3)
> +			rlen = data - 3;
> +		data = rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
> +		phy_write_paged(phydev, 0x0bcd, 0x17, data);
> +	}

This change is also dubious. If accessing the hardware has resulted in
an error, you generally assume the hardware is dead, and return the
error up the call stack. Why did you decide to keep going there?

	Andrew
