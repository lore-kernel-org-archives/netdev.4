Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280743;
	b=UvrxbRT/TpPDxZSIK3+4AIxF+rxYZLTu46GEA0O6bxQXzyYLiV46e/raJ/VIWRuE+Im4
	 qD5GvN/2qljQUzupwEs4u30+1Htj8kszMNyV5cf8YRETtJngpoHmPUL1zxpB875dwqLiH
	 5lUXc2NFHqtZc/xv1rVeyhqZ9lv4wOhyE+y5+Z0XyQmYLq9hDLQJEyeYXbIsjwmGLFAtx
	 Odc1dCviUKFwqWm1uM6Y9Rl4Fz6rF822xgfyThh3TWWEkH2GbHTd14HOaXEN/6dMkRuVF
	 LaS1DFCtbczksMnyYhlaNavWSxgjAJ5bQ4vvWUah9e0iWjSCoy86wkPJlNzDi6NP7IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280743;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=PFybAZzx6wGr8xyTWe+IWRGGjpQPYC40d18s4CB8TLQ=;
	b=xsVuXhq7izximT0X6XdbaBbDa5Djqor8dSuyjSXiXo5wD7YyB1xDju03jtFq3leYN8Zn
	 C87YI4i3fKbUCzpurlEJ1FOG1Cx88jJieDKKTCQLPYPmusXDlHdsmfGj3yZeY3WSGWYrx
	 27Ud5zAiNa+COfB2flqukBa0K5hwr0voeNU1QEjaqnmft2GFOScNTzMHQuI2QBPihpTz1
	 RXq0C3visRsrFyrJDpfMUE8cjEpxCjurDaa9HirLoOWOVQBPpW4cCtA9St/iLm6kQR+X/
	 mrCYm5hudZSIzfaZm7plJhwMw+dlv/vpfx+865evQT+kvVEhP4FXvm5IVdqRu7PoMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4GuhsUI+;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859D3606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 10:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4GuhsUI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=PFybAZzx6wGr8xyTWe+IWRGGjpQPYC40d18s4CB8TLQ=; b=4GuhsUI+WQqx0MKCvhwfKRmiE4
	BhjlfoP16YL7ZROt4e2JmjeNk1n9rlUKNRKVIosow4Rcb1op10i0LjwBVihL2vOEJCEyGGivQy5aL
	bj1EefM2ag6ejAff2kC6ENFVXRDGMUsRARJFhLRpyx/3gzYe1MfBDzUFW3jrzmXiZVhk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xhOxr-0077Sg-19; Sat, 26 Dec 2026 11:25:27 +0100
Date: Sat, 26 Dec 2026 11:25:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, biao.huang@mediatek.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: mediatek: unwind bulk clocks on
 RMII clock failure
Message-ID: <de4529fc-c94f-47ef-b90a-fcb796bfd126@lunn.ch>
References: <20261226065342.379750-1-xqjun0315@gmail.com>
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
In-Reply-To: <20261226065342.379750-1-xqjun0315@gmail.com>

On Sat, Dec 26, 2026 at 06:53:42AM +0000, Qijun Xie wrote:
> mediatek_dwmac_clks_config() enables the bulk clocks before enabling
> the optional internal RMII clock. If the latter fails, probe returns
> the error directly and the runtime resume path only unwinds stmmac_clk
> and pclk. The bulk clocks remain prepared and enabled in either case.
> 
> Disable and unprepare the bulk clocks before returning the RMII clock
> error.
> 
> An AI coding assistant found this during code review. A local x86-64
> QEMU kernel harness ran both versions of the callback with four or
> five bulk clocks and a mock RMII clock registered with the common
> clock framework. After injecting -EIO in RMII prepare or enable, a
> successful retry and disable left each bulk clock with an enable
> count of one before the fix and zero afterwards.
> 
> Build-tested the driver with W=1 on arm64. No MediaTek hardware tests
> or kernel selftests were run.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Fixes: 4fe3075fa699 ("stmmac: dwmac-mediatek: re-arrange clock setting")
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html#development-cycle

merge window.

    Andrew

---
pw-bot: cr
