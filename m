Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967542;
	b=ebP1iN/9XHd3KssIsKdAZuXJIPOGcC8ec0EzgSjOHlsk5EHNK4rr9SicIImeymIuhLTX
	 wtMqplcIuhnwS+rHuzbD6VmoU29iKUiOOhl9haLTw96h5acFKifn5pcpNmakCnWOzKcOQ
	 S6gyj040qhmlSUIqVDHvjHB23xrHIl3AOGVGQnh0NM9nQ/Qz3TBkqce3pMBhc267PNOYD
	 hCSZ8X+ebJ9LP4IKbEqbWJ0zWPS32kFzIVik9+MAGwA/9ZWog7iRh1ijR8tVSgQTVAF+X
	 FkiFV1jECUUZaKHZ05JkDjlmXoFCBrf9olKL6uGf4KfWI7SLADgAeKP1fCLq0B8cSIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967542;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=eWXKr2gyCJJSJwfuSypvaFC8Bxkv7Uz/C3IYVLGKd0A=;
	b=IWMcTRiN75kR8Gkiv67yYrryW7mQMVN1ei2FI4vnsbpv0OTPg+KTHOWBBlTZejIjroDv
	 SptabzH5M/UK9F1HFSVRjbAI2f8WTRNTm9oEJzFAOow6vz/9X9yaKxoFMhINbxBSBCRsE
	 rFFzFucFLNuzBTpyPwkVxk4KcjtGDyEoOVE0h3MKBKLwgWCp/dAPv2uLfwC9M+b/lm5UA
	 w3hZtgb+Y8UvTM70VtHsblg6OR0CScYybwVp6NOC5g2+oH9Y3+AoIe3w2C9k6UXGEm+dP
	 JM/rASmnfrHxncLnQ9CcKxBX94XGuvz8SGU+HgZLzDJYdbXxSzlhqVeOJHGT1H+nVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jzYk14nl;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733D4606A31C;
	Sun, 29 Nov 2026 15:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733D4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jzYk14nl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=eWXKr2gyCJJSJwfuSypvaFC8Bxkv7Uz/C3IYVLGKd0A=; b=jzYk14nlW8UVOjeFpUcR+54Ebd
	SeUA6CQKO3jpGzcrwmDgMvPnlSMk4gYDdnQnlLM+BZnJpdSKqU6IkSa9Y7FFsPWRd7WiH2ulkKP3p
	MoOF1f3PryYZhwHLEgaF+a12e5uX3S6vzDDRf7b+Y8E/J3vOdYBEqwnT/mXTG9dGYG+Y=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXhCI-002AJB-9D; Sun, 29 Nov 2026 16:52:14 +0100
Date: Sun, 29 Nov 2026 16:52:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/5] net: hix5hd2_gmac: Use devm_ managed
 netdev and MDIO bus
Message-ID: <2172f9f1-d377-4868-b912-3d20f0c19aa8@lunn.ch>
References: <20261126005524.4156940-1-mmyangfl@gmail.com>
 <20261126005524.4156940-2-mmyangfl@gmail.com>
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
In-Reply-To: <20261126005524.4156940-2-mmyangfl@gmail.com>

On Thu, Nov 26, 2026 at 08:55:13AM +0800, David Yang wrote:
> Let devres manage the netdev and the MDIO bus allocation, so that
> neither needs to be freed by hand in the error path and on remove.
> The MDIO bus itself is still registered and unregistered by hand, so
> that it is torn down before the MAC clocks are disabled on the probe
> error path.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
