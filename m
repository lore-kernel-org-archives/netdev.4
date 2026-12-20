Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801284;
	b=reKPdjfdTSWmBWa1R/Lpa4aGqMHSeRSdWB4A2j2ydLYLNZoklSNnn+ubXucEAZ4uiv5D
	 N8ky0vndnl5Uq956VZulo9MXn03OFIBoINR0PEu6dWA71RK059KdI+jqow68/dxoojYvl
	 gF7anx3BuGqNdBoDcMePrm2rnDXF06HaKUJmEpGXFpjkZKQfIcEnDR5jkqvP7b7lW/1/K
	 Ic9RBk7/CFjk0snbvu/CON6kSgNysOObVdrv5kiyI0coxPAcurn6GFY7qK/cG8QQTtuBi
	 V06CMkS0j0V/cPgqS1mpXx3bVlTk1S/6HQ6vnYCdWophLjC1bm8oAeXUqPK1XqbDOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
	b=JpC5IlAjDi/DDtfJRSgSqObGr/pKK7+PCIs523nBU7VG5X8pJ8ZM9+sSZGafYwnU2EWi
	 ackF9C35MF+X6y1SsmLEY4fs9uNnUiv/ZReKt9s2zoJ9rp3S4ieeTL+TPrBonvDe9Eq24
	 zsgxLExSt6zh9ePfV7cOgRA2MMETCYKaF/MyKcMMrHOfKcfeTzCkvAtAkWf28OIOwci+k
	 IWHmjx0FO9y2qT2G0HqQhiBc7EwWB8VcJMbhJNPX2UC4yhAYYaLfwqZd29y6hkV2EYqpb
	 ATJdDfF9PHg4matKoB689LzR1JTa8knUoVoSjDJ47rP0/ikPZ0JB0otFd+CMVx4x4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=awT5NZ7A;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11514606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11514606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=awT5NZ7A
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f53bb01f69so20546325ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797801282; x=1798406082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
        b=awT5NZ7AJ7R4xVwLEb+sccL1uy7ogmss0996IUKM6vT9Hvk5fafH3+doxk7+QxzPJX
         mt0Z/iU5YrghHKH2Tz1Rty21GTVS9zPwk8B+lFXsPoRD3okNrc6RU+5/EqEBi1lkydWw
         gP9JNU4ybWjFo7X45gEf00QGKWget0+Ge9hec0xJZPQ02q64UGCHh20nhPCBMdvoEIyT
         +TGF8CGuevKHdqDG/Vl9c5cnjNt0Lu4vYtxG/sBC6r0H4PCag/c5OPTkEMeq38ZHCO1B
         Be/lEWWLxw5myMtGE+0Ld0z76OtcXVYHLOKnVbERgKgZF3aHE8ucfYLLKpMne3Y8O3Ry
         pNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801282; x=1798406082;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
        b=RuOhKz/+F0rT5R+hHtS3U04kMXatUOtrgA+Ufs5XAbmkaUgOK5JJbflqgZ9WIZsAIz
         jYa9c0jg1speKNGDRo/nTF7+lv/L1Jl6S9W1Z5EMTvgj8n432HvUcCYhDPnUtir5t7Mt
         iZwYVKhh6ok0A1xFPYAs3Bd/Z/2D6Net38hNOYUU1t0KNxxsQ+CpXG0SAA0I+Ki8nX3s
         9luqB/CIVi/zfvqEzeTi8tbC56q9s54Tncq+3FLqfcIwGTBD452ZnfD4n6gD+dwEhvIf
         jGAExHygCMG338XRgtE/noMi5/oX42TmC/x6+DuYE9U1cOSoZGm1OV41wgVXdvAZEX4S
         uhEw==
X-Forwarded-Encrypted: i=1; AL+hErG+kVyoHkyPeY1eINl+teGoy/m4dMlKWyBtIpkX45aE+u+aZ7iDBzRvCoEIMmv+Vgp/q4GlP5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKUfmnaxyzcNo3lhkHCGxJapTeb53ZwAFPL22FSl2C5LnwIumo
	P+/9DxA/HiPjpIO/kB68QuUCdqFih7tTThC5ndGK+FdMTi2Uda25zEFHP+gdes3qcB0=
X-Gm-Gg: AZFdTZfqdOUDDyUWh2PFwU9lDhZOxa3dDb/g9yYfAYfE2GSoZxkd0U8krDWlTbRHz/8
	K5/C4+rl+Q0gHKOYSG7Uu3KcGU11wChN0IWmA/XqpwUMa1617ZLO6fUmBF+E+TgnBFNe546864+
	60z6PrH3kU+cdn6w4fAOqTf8BU1GvDdIj84fkdOvOWbtOBgUVhhyO9KEnhLHiu+v1WAx0fOq+2X
	c1vW7s2N1FpbEM/+qbu+nQA7UdeVy+dgFEWHXMcWh87u0hnQxbQ7q+pLBUrxSQal54PlF53yx54
	Bt4GN4pq4WEO4AbdBOgDJ/XG74cpwpgKRd+vnv3CtpjrONT8vk77WzbnxPb5m3FAf0aU9teL+AX
	2CsSsyC+HwCrwPrq7Bz0fcAH19oRSRS8eIgoX4T88GwSHNfKJqS0GNmdb1KqAn9viQevwsOAV6B
	dsLpuC6aIp2BD5mx5TWpY/xXzoYQSLVMJoTbdltdHZiQm84x5qNAWc3gIPhSuh4k7JUoqDuL4gz
	QNFXlX6oooXp3dP8RQp84nIWI0zA43AsObEB1Z9XSIsCBXdm7nB4AqkQg6q2FMJbJcaAtP0jsck
	00gK3Tvqlwb76w/barbbX180IXc7EKCZ5KuUh8EUEvFwk/eciayUV7d5OGkZrizA8k70D7zE3yQ
	Qk0wpehvp9haYRE84InxkaX+Uh4GYSAKtKr0=
X-Received: by 2002:a17:90b:1b11:b0:3b9:61b6:f4a9 with SMTP id 98e67ed59e1d1-3b9b69413e6mr4082572a91.38.1797801282333;
        Sun, 20 Dec 2026 13:14:42 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm8618077a91.9.2026.12.20.13.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:14:42 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
Date: Sun, 20 Dec 2026 21:14:40 +0000
Message-ID: <20261220211440.2427036-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com> <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 03:53:06PM +0100, Andrew Lunn wrote:
> Reviewed-by: Andrew Lunn <andrew@lunn.ch>
>
> However, i think there is another bug in ftgmac100_set_pauseparam():
>
> 	if (netif_running(netdev)) {
> 		if (!(phydev && priv->aneg_pause))
> 			ftgmac100_config_pause(priv);
> 	}
>
> phydev should not make a difference here. If pause autoneg is off, you
> always configure the MAC with the forced setting.

When pause autoneg is off it always calls ftgmac100_config_pause(priv)
regardless of phydev. The phydev check is only there so the
!phydev && aneg_pause case still configures the MAC directly (since
there is no PHY to negotiate or call adjust_link), though !phydev should
really reject autoneg=1 with -EINVAL instead (which the phylink
conversion below does for the no-PHY/NC-SI path).

> Everybody gets pause wrong, which is why phylink made it much
> simpler. If you are having fun hacking on this driver, you could
> convert it to phylink.

One step ahead of you :) I posted an RFC conversion to phylink (along
with locking, page_pool, and 64-bit stats) for net-next here:
https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/

That eliminates ftgmac100_adjust_link() and delegates PHY/fixed-link
pause negotiation to phylink (leaving only direct MAC FCR control for
use-ncsi). I also have a v2 of that RFC lined up to add
ETHTOOL_LINK_MODE_Asym_Pause_BIT on use-ncsi and rebase cleanly on top
of this patch once net-next reopens.
