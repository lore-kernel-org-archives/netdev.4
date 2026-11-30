Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006426;
	b=kAiLF6rJKfoT+LF5yZZq7Kt4ZxiiQH1AJNtX4YOge92hHHvZnq6t5dmAiv+BTaRFMF3T
	 d2b4qVIcooHIyFJL0PaCsnNoT1R2YBYxGScI7Aw2dDFS1mme9131fofJpA+Zm7TX0Bl/D
	 P4E6BErdvi9ZXBwocm7P8fLnGCwlDfevytqdBOIDITz7DNzKJ3+txvo1nYmvuGG6iWxht
	 EjSZlDr5yk5DP27GzjvLtM1zXiru0+fH7KMu8f/1Ho2KHGsR2C51H5hVJijC7d67LsyUM
	 sxBNPbBm3JrL846uU4S5tYqASvaVNhyDLdIXMFzZgKLlmccH9kW4SVAsckGfaJl2guA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006426;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9V+oVFfxD40a/ZBWtw4ZwrTmqEbvFygGm4sxCIsvuJk=;
	b=3oLgDT7Qt8nKARiHzbE/noNEuvXFPxuu6ljzRb1cTsBACZEpzMkEKVlznODnX47EuuO8
	 bPoHedvRTlfLYeHTDY5EVS96hvKNZvM9WPWNK0zQLNARiDKi6bAAIwT9WCbef/T760Tz/
	 k8Lv2S0wTYfokAtImev3nRcVIHfQx20thIOhsk87sSE94SbD0cRI3LipmOrm/S05J/txX
	 ofYI6SgDq4Nry13tN8o3ZpEwVvlp2oU6rW/o+DCNIwDGhyPHuYNmD05c6hzRvCYVEIBjv
	 lom78oGaxuQ4AwlLZMrNOd7ZdJYL1u8P4DUuCyZB3Jt66sbGKrUJj8HbGf20IsPPz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4SCLIW8J;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57361606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57361606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4SCLIW8J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=9V+oVFfxD40a/ZBWtw4ZwrTmqEbvFygGm4sxCIsvuJk=; b=4SCLIW8J5ix8Yh7JCw9jTjktTk
	eSTGXiEoSAE/gP+o2aEanOWF5Dx7gf2AoQXek/MQe12UHqKGXiyK6Nh1roHkKV4Ri/tLk5N4WqxeF
	3EtAr6cuWgYIlN5nGZcf+M1a1M/50stL/PIxrm9+dft0/k660gB7zJAf9WDJ6x1O8J+w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXrJQ-002GDb-Bo; Mon, 30 Nov 2026 03:40:16 +0100
Date: Mon, 30 Nov 2026 03:40:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 05/14] net: phy: as21xxx: Correct the 10M speed
 status value
Message-ID: <d1311898-48ba-4960-87f7-666d4c0ae600@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-5-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-5-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:12AM +0200, Cristian Ciocaltea wrote:
> The speed status register reports 0x40 for a 10M link, not 0x0 as
> VEND1_SPEED_10 describes.
> 
> Attempting to force a 10M link would therefore match no case of the
> switch in aeon_read_status() and make it fail with -EINVAL, generating
> the following splat:
> 
> [  740.903011] _phy_start_aneg+0x0/0x98: returned: -22
> [  740.907932] WARNING: CPU: 0 PID: 6774 at _phy_state_machine+0x60/0x2dc
> [...]
> [  741.192990] Call trace:
> [  741.195429]  _phy_state_machine+0x60/0x2dc
> [  741.199526]  phy_state_machine+0x28/0x80
> [  741.203449]  process_one_work+0x174/0x300
> [...]
> 
> The bug was hidden because the status was masked with VEND1_SPEED_STATUS
> (the register address) instead of VEND1_SPEED_MASK.  0x40 & 0x4002
> evaluates to 0, which happened to match the wrong VEND1_SPEED_10 value,
> so 10M links were still reported correctly.  Fixing the mask exposes the
> bad definition.
> 
> Describe the value the PHY actually reports.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
