Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583081;
	b=KMEPZbjX8iPeQXaxmPKbaX+itQuEvXmEGQmLrw+q6LyU306dV5yzWQ16P59Yk3HvIftf
	 OfoYUI2GD+ckTlf1GFmycKF6FwwAbp5mCs1GxgYsgvBXk4vW9pBR5kKg6qVJBWIX20/bH
	 vMUxZNXhLnUxFbGs4UilBfrSOrVAPLXiKt/vX1ZOUSakz6oICCksIqYG5OgIUDNxehqVL
	 H+VmihUkvlrO4Z2JUzKP3D9TGlrbOC2W4b0CGIeXgCxFELA0SWQO4TqoUxEw8wpwXS0CS
	 Wje5nbwRMzIqCaMQbv7syZNxvDiZckzTM3PdoOtqscd0JOnHkBPBDJVoMiJSpabxOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583081;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qXCYNZrig84fz8qVOmiKFCCLUYZXn5VuoHgl3CpXCIo=;
	b=OGAaHFfJenWTvomWhXjGaFRZaZ4dXk97WfWtyYRaEF6KebVP3jC2jBMPXFgPdRtfcQ6v
	 rC8jqeH4v9goXWwARtkUUKqjJ/5w1KNWL0zVQ8F9hO6XZ1GdcbfOFMdqZEfpM2HeufHQv
	 HmJItxdmkWqPmJQWly2jVmqv+DXNST+ozg7XMDLv7UaWdwto5Kg4+b74dm0c+6c6ygBpy
	 Gfo2+HPKnXfvYQ/Wj9awUffBAq7iw0lp+Wj5zbPvOeI0RCz2P3ztisfE+9bBATDZbBelb
	 2DjMVbQn5pGV9Nak9XjvC0Cagj2k1ePbWVMqC++bqSgFxJVorhGHy2OspzLKuzJJIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sxEgQkZU;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428A0606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sxEgQkZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=qXCYNZrig84fz8qVOmiKFCCLUYZXn5VuoHgl3CpXCIo=; b=sxEgQkZUKq2MtGf5KB1ILBvmeO
	FEPcNoDK06nYQ/a4umDxQBAYZZ3Kl+q1Z00ttXc++Fom9KTM/BruheAfcKI3PZmFGJWsk5lIwv/Ld
	pQqkG/YBB2AokwMzbSRuFidTJaLY5ifRQkoSMWaQkEf+t14E2Rh/kPONL0gGO121eMzw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xifcO-007Vy7-F0; Tue, 29 Dec 2026 23:24:32 +0100
Date: Tue, 29 Dec 2026 23:24:32 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Kel Modderman <kelvmod@gmail.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
	netdev@vger.kernel.org, Javen Xu <javen_xu@realsil.com.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Stefan Lippers-Hollmann <s.l-h@gmx.de>
Subject: Re: [RFC PATCH net-next] r8169: stop phylink on shutdown
Message-ID: <13491649-5246-4e1f-a914-8158e5ebbcc9@lunn.ch>
References: <20261229211358.1123976-1-kelvmod@gmail.com>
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
In-Reply-To: <20261229211358.1123976-1-kelvmod@gmail.com>

On Wed, Dec 30, 2026 at 07:13:58AM +1000, Kel Modderman wrote:
> Since commit 8a3c76523e44 ("r8169: add support for phylink") the PHY is
> no longer stopped on shutdown, only on close.
> 
> On a Radxa Dragon Q6A (RTL8168h) the card is then missing after a warm
> reboot, until the board loses power. Call phylink_stop() in
> rtl_shutdown() too.

Did you test WoL?

Also, why is the PHY missing? What does phylink_stop() actually do
which causes it to be found?

    Andrew
