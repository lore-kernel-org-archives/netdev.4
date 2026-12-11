Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=2.58.53.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009007;
	b=mwY7zHNsPLlNkVqUcfmgkIHxAzBqOH8+QTzJxW5im7TJhgKFtIh6TBwUQz+1FEcqtkAI
	 C2W7RTCA4qESmq+1czm5szCbo61xr+JA+PWHitM4h7KEqxdeM7ANzqbyLgvxasGLaXuKm
	 1tETSqFrETxdA5vEbGixseHhEVkE+nkdXN2k6ZyvZkQTTIYNg5SfVKKU77M1xhL5E3s94
	 50HksWqdSvuNLrU/m+tnLwqAsiScItziu0EKHk33e0oyuVUeoh+71KkGg0szgjDZi9z6K
	 BFLQEqItyH5qi6Sfi6JCx4n6Ds3KnzdXDLExOVIn/Ex+cp3Y6ZEi4NueyNlJO38i1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009007;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wWUxfNVKuT130grlN3TvUc7hmKCrKHlIeEVEl7+sm9o=;
	b=Ato+jhmGgfSiGWHXLJ/08DGsq1lj/WvYTvD7dx3T+TD1i7FgbzeEV7//oXz95tHfTzJs
	 1jS/MxQZGbB8HsdwPKBEMyv6a5kDvFFxKJ1NO8UEjShoaqkLoPf4QeRvuYWAIEOk68uGA
	 xJrBOfZFjyNWAlJ6/LijthqBdx/Tk57TmbqCi34xDR0XTn4VOSys46D4XmEzYrHm11W5A
	 qFd7XaFZjdxZQVMy6YXQauCNTUNVq02YpItrJd4mKfzRWHc/TP4FTAb63a98VP7AvLqDR
	 GqgHDG8miIjPPjDC5AN363EzqNeUNuwJdws65ONHtud7oRR/uH5xOXS7vmXmyorqxrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tioan.org;
	spf=pass smtp.mailfrom=tioan.org;
	dkim=pass header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=X8LylC93;
	arc=none smtp.remote-ip=2.58.53.33
Received: from sunni.dunwyn.xyz (sunni.dunwyn.xyz [2.58.53.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD07606A32F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD07606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tioan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tioan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=X8LylC93
DKIM-Signature: v=1; a=rsa-sha256; s=s202612; d=tioan.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1797008989; bh=wWUxfNVKuT130grlN3TvUc7
	hmKCrKHlIeEVEl7+sm9o=; b=X8LylC934adEsD2sDD+pX7r0T53HgvjWKkHCnOdJFgEojx7GFt
	VnMKrVZTSwRlsh87f4eRsvX9oDEnV8KKvrryFZ5coM7olKG/ca9fMY5JMAslr6Vn9fox9azhs20
	ujLyEPKk7yjCEb+80L9ogo/5t7owf/a5UI7bHq17Iw/sxZuu14WI4ZlQXKQ/Vw3xXn8ny4m81xm
	zI6fCLxpyd8m+uHY+rzIQDWgQrshNtVPGlIQm479KHEFrrKTBKzwIpsjmNEamThSmyiohg5xnh/
	toXjEPLyVFtOCe5ICck1d6swwc468YrKGE87p73StWiXOO0Y8En5unIzZ2Xm8+XMgvavOjUVGg4
	9INtj9kxXR78f3F2gzTUVVCa7634Jp9s/y80+3z/IxOsVxfMc7Fb4S0U8Wc98rrWi+5YKKgeehy
	fMNGVG9a8vt9vlNFP1Y5XGAknnkXmuikIeCSuyWfVehanVDO74bNos49Hgk5jEXn2QLFH2ksOxO
	5j5e0BhL/ItD;
From: Mattheus Happe <mail@tioan.org>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 David Yang <mmyangfl@gmail.com>, ming.xu@motor-comm.com,
 wei.zhang@gl-inet.com, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v18 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Date: Fri, 11 Dec 2026 18:08:01 +0100
Message-ID: <0b8be4512cf3413bbeb6f9df270dc89b@tioan.org>
In-Reply-To: <20261202084022.3716891-7-kyle.switch@motor-comm.com>
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-7-kyle.switch@motor-comm.com>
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
Content-Transfer-Encoding: 7bit

Hi Kyle,

the YT922x switch ops in v18 still have no .port_max_mtu, so DSA keeps
the user ports at ETH_DATA_LEN. On a GL.iNet GL-BE14000 (YT9224) this
caps lan2-lan5 and sfp at 1500, so for example PPPoE with MTU 1500
(RFC 4638, needs 1508 on the port) cannot be set up.

Going by the register layout in your yt92xx SDK posting (yt_port.c,
yt_reg_922x.h), the limit is not per port: the GMACs share
GMAC_GLOBAL1[31:18] (0x80580), each XGMAC has XGMAC_WATCHDOG_CTRL(n)
(0xd0008 + 0x800 * n), and JUMBO_CTRL (0x210228) holds a global value.
On my board all three are 9216 after reset.

I tested a small change on top of OpenWrt's copy of the driver: read the
three values at setup and report the smallest one minus ETH_HLEN,
ETH_FCS_LEN and the tag length as .port_max_mtu, with a no-op
.port_change_mtu since the limit is shared. lan2 then takes 1508 and DSA
raises the conduit on its own. The patch is here:

https://github.com/openwrt/openwrt/pull/27110

Could the next version of the series include .port_max_mtu (and
.port_change_mtu) for the YT922x? If you prefer to set the frame size
explicitly at setup instead of reading the reset values, that would work
for me as well.

Thanks,
Mattheus Happe
