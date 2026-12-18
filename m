Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589195;
	b=iboNgZaNSMZ20A+2VD0SNMeKbJQE2u5QR/4QNcZPnp+LmMjd35iE+csiQesCnn2eoMmE
	 HrhH43AWUxaMOqUnTzyLHIJOd6xKvmuTwYtXX7B6otIr9U1rHFI7N48L3TWIzN3lRaOqU
	 m0KZEQ2Zqjnjj+/7PBrF8k3X3uC1k0N1u8PUHakI5v4Za3FJl3wkkeF7JjiwyGxvELQmf
	 Ubhv55BMK8BzThFxtmH6/sVuPM7dTpamOEaL6pb9om9/ZjCQdzfutDw/6H+WhsC5D76Dc
	 JJkxK6AkG6WN8bt3j/sQGtOgN0P5m7gg5T50VdKq+lDuoICAr/ZpHVCFKDI4Ma3mqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589195;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=E6KFtYF48f5pQagKeEbnfrleGJdWuvpBoX0Wjxil/Mk=;
	b=U+O1CNs+KiO5naqiehNRpCJh9V5ol/hfla1Y+8Ts7PoUX3Fp6f3sjtjnVB/C0yEdHtZG
	 rxEJ8CVlyE7PbUu4zuwdiD/V7lAogTs5qqNGzo+Sly6p4w8PKJrkWbfuZOIy/PpkIOrW2
	 DA6fjkLxqOQh+R+A4DU+emu6a5i9Jo3r+jdg3mZj3x0V3Izx/nKo2R3zkde7fdO+iYWR/
	 x6hmNDZwT2uT3z55hHTSqD4fgC7xR1aof+3Kz1p5Sp3yXxBuaFWI83KHlWrrLUU09Qg5A
	 UxF0d21+8w63zRDIQ5nJiBRnP3Rfbuj+hMVgF4LsqjrfXnpcqDA7HkUh7dTITIk6cmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=pBV50+ea;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ED8606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68ED8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=pBV50+ea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=E6KFtYF48f5pQagKeEbnfrleGJdWuvpBoX0Wjxil/Mk=; b=pBV50+eaCLnjzlX46ak96FVQsr
	vu1oXQzv5FjumvFDnlRa6R9acVQdiJuawd3i66JrFuuG6AK558ycLanYSQO+zinBdfjN+lPh2kqgk
	CDIABTweNEfUFCqnnePJJZGLkh3dGjaOaf34wJfsst3kCXvnKq2oqLLWCXQoxT1WTodo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeV3w-005rxM-SZ; Fri, 18 Dec 2026 11:19:44 +0100
Date: Fri, 18 Dec 2026 11:19:44 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: weidongw@illinois.edu
Cc: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org
Subject: Re: [PATCH net 1/3] net: xgene: Check for a NULL MDIO bus in
 xgene_enet_mdio_remove()
Message-ID: <27019682-58e3-42f5-ac7d-5d6e5fa50be9@lunn.ch>
References: <20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu>
 <20261217-kbug-l2876-v1-1-d94a49a35915@illinois.edu>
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
In-Reply-To: <20261217-kbug-l2876-v1-1-d94a49a35915@illinois.edu>

On Thu, Dec 17, 2026 at 03:29:37PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> The error path of xgene_enet_probe() calls xgene_enet_mdio_remove()
> for an RGMII port without the MDIO driver also when
> xgene_enet_init_hw() or xgene_enet_mdio_config() failed. In both
> cases pdata->mdio_bus is NULL and mdiobus_unregister() dereferences
> it.
> 
> Return from xgene_enet_mdio_remove() when there is no bus.

I would say this is the wrong fix. You should not call
xgene_enet_mdio_remove() if xgene_enet_mdio_config() was never
successfully called.

    Andrew

---
pw-bot: cr
