Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189607;
	b=MOX3mOH815lO6KBqzmqJK7zCnakvxSDvzeNfv2G88HhDzg6DJskfnWvnsxaYOguYf8Jo
	 xlAdQt3MZilMPqTPgMfv/mI9eR5C14xkTQs0WZOrq94DjVK8pmM3gCxAcnaMaOsnZsS2+
	 XEguyNLe8nDmiJOmXTMLqr9EC5twlvfeVI4TCbuqd/cDdlmfD+RJiWtWUDkiBH8V/ocjA
	 HNsYCQY3goJJa+pScdUv5zNE1noyrCpq05rDeewtLHSkXOTWdH6nVFe55KKQgVqJGvWWV
	 qwjsVF+kIXtJL2d8Tz7wqjheqU6gE2ieGSLZz7MpEnt3sXdW+iAJEvKkUfRbO8CtTfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189607;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jIutjaGQSt23gibIB0e7k4xHKGAUXWwpHxqSpjnhE/U=;
	b=5ipQq/s5iYjXWryoy0NG+b7Ql9Nd3IYoWEWQmQlVz8eLALleB7HX0a0mTeUAvNrXb4aV
	 c0OIUAiY9M2JynJpQh2jg41hEKR3t15NSAgavv5pdZBkrELxzR2pBR1D8N/supkbiXrU+
	 n8M3k10K97IQdylpamWwSNVCXy6Lek3AdD+J0Yr0Rv4AraX4Y6y6T4ynXVyOwfT8Y/9bp
	 PX/xZ5ZPhSUyeXtwZb87TPNXaWoBi6kTc1ZIhiW1QUB/RCtCxktV/yn8wF0lnrE6UHBr+
	 xp9WiXy9Ml2OFc9alfe7bGa8blNBmgq8sZtOlK/WKiGrNPZv/LKjfIguLpkBjap1W4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=dE6+ydmW;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89E7606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=dE6+ydmW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=jIutjaGQSt23gibIB0e7k4xHKGAUXWwpHxqSpjnhE/U=; b=dE6+ydmWPainLhRYffmlYch6Cb
	wPYjlSL69ZHs7TuthhNnlBTfYpqWlbY0NMX3r/D3Yrq1cJU+7UDIuXqlu6eK/6dYrAc8QCmJGYyA2
	jNlJF3RJ3qUNB2lWgYJmV7EkRsD0v0Z1LXDSKbfrMN6G71fIHW+LtoG5rKdgaWHn6XzA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xh1G3-0071nb-IJ; Fri, 25 Dec 2026 10:06:39 +0100
Date: Fri, 25 Dec 2026 10:06:39 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [RFC net-next 2/4] net: phy: let drivers declare Clause 45
 registers
Message-ID: <7b563975-771f-4ce8-8c48-c204ae833488@lunn.ch>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>

> +/**
> + * phy_probe_c45_regs - find the MMDs of a PHY found via Clause 22

The name is also not great. This does not actually do any probing.

    Andrew
