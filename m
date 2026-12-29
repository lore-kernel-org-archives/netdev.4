Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563316;
	b=CENfrBzWN7zbPaFRzYWcD8ZRHYH19Tbup5DGQwcQiASaX5fny+Dh592j2Gd+c5Hcp3bF
	 CVrR2MDSIDjjEK//qniF7c2OaIYEvA0towO9nBIDPUYIpGjXJZTAE/A3h4V3GXigCKhZB
	 nJ4OORcVbR6vu2hh7VJJPnm6RZQ9WiGMAEyC2vKpi4JmI82Rrfqn8MCxqpHpSm7ydo3aH
	 AuMI8DEoHPHBtORFn0NesHGRtIGYk0m5d3SR1VTK7QqP8sKx1d72UXqkPYwNG+w7dKwQ/
	 oyDmmXfiCFniahv+tAqPHlz76VIi8V0Z9cQcZYrwIpOTRS+ret7/UZU49VWYZ3DnrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563316;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=P7upgrAE58kQZKuq+AgC9InPJMfAvsKxklSoGVlV93U=;
	b=EmupWXofQ7G2avKLhOIayt9RtMfQo8HDbjp69p8IeiDPUPZp9VhJWxECrOxHHLK71qZx
	 XW5XI1zGP5T3N0qrV5zBhDHW0b1BMzOxy0Xb3Cf6GmzUL+3PZ3BsYfBhlSxLv3SUfTikP
	 2AZ+dMfqN4TZiO0DCg3LrJuzOATPP00NBrBc80SmZ+G9KIbzV7YJE1fRV6VhTB71xSHnV
	 CF8Uzg5PuyabbSkVysvGH3hzHhhJP4RDx+z516f8Pm+OaQZ5dEjYPSGPXYhkvTjKLR0vg
	 7jR4akd1X0yTVjox3ByTCLtYBIHzOJByvKZ1/okIMATEBbkOT8CxRliydgbvVAJi4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zOYA0QKb;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66252606A69D
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66252606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zOYA0QKb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=P7upgrAE58kQZKuq+AgC9InPJMfAvsKxklSoGVlV93U=; b=zOYA0QKbxHz6wdIzEv5KDkjuna
	Q5lIdHN9EOzWssYgDfwhdCnRkDjdBGMKXJ/IILW5YZW5RRG3ZlfY2fRuNW69Fa7t5IK5+MWAZ0DZs
	m2wcXCuJIqeKLsslBi/IaDgYR325YQp10UOvkySxUpVra4SFAyyu7op6bpjwRLfphI98=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiaTc-007U9t-NM; Tue, 29 Dec 2026 17:55:08 +0100
Date: Tue, 29 Dec 2026 17:55:08 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Aleksander Jan Bajkowski <olek2@wp.pl>
Cc: ansuelsmth@gmail.com, olteanv@gmail.com, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	xiaofeis@codeaurora.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: qca8k: check for NULL phy in port_enable
Message-ID: <07c6da64-1085-4391-b6d7-97e86f4e210b@lunn.ch>
References: <20261229124436.1389523-1-olek2@wp.pl>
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
In-Reply-To: <20261229124436.1389523-1-olek2@wp.pl>

On Tue, Dec 29, 2026 at 01:44:29PM +0100, Aleksander Jan Bajkowski wrote:
> When a user port has no attached PHY (for example an SFP cage), dev->phydev
> is NULL when dsa_user_open() calls dsa_port_enable_rt(). Calling
> phy_support_asym_pause(NULL) unconditionally in qca8k_port_enable() causes
> a NULL pointer dereference in phy_copy_pause_bits().

There is a general architecture problem here. If you have an SFP, you
should be using phylink. MAC drivers using phylink should not be
violating layering and calling phylib functions.

Please look at MAC_SYM_PAUSE and MAC_ASYM_PAUSE.

    Andrew

---
pw-bot: cr
