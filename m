Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189075;
	b=oeC3cDvkO24mfQ3gyWw157ExGASOgfpO/etwf6XMkAv2Ct30erpSHqsq+sHUJKxVuJXD
	 trf55nJyoyGUSy+3LM0jqYCyLwvsSMKxYRUiFxDsreyQo4SMcrC8pGiQJ+1kLJwbXjooT
	 4HFV+m6oQCaZVbufXiMpCYn8jDCXFkbtpJfuATlAeJeHe+YvH/62946vdR6EOLFHTrFGh
	 RwgHm08kz1bX9vH0q/3ye7Pcj6jTg42YMl+zu2PqR38/3dY5jkAG2tM71u650whNIVoHh
	 /iIkSse1U/5Cqn5aWTiBXcuwmVcKNKvTTIrcWzpHebCB+opsBjxa9xAhxZGbIzUt5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189075;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bJbhz5jQb7yFe5UAakwpKeztwlljkuig0DnC7oIzVNk=;
	b=QdB1PQGpecV5sh4Vf9oE1+BHTpp81K10mb+hUKdej1jvhx7ICX8z6PXPrxkfVBjp9L0a
	 m5AeIBQ6DEUI1S8IGAeJHshBqaFn76MRHAv9foL3q81GyWZFeLniLcAXrOmU36OfBjzXY
	 z5GwI5lb1wcWVE/s3s+jb5Fw2FfC87DEYheohCZ6m2KLMgo8xGyU/b+rR+L1QAIGPYYoW
	 B0P8IlrdilPKwjB/fCRuU0Fr3EZr6SrUaVB65cEYAJiEYaHjSsmBF3CRQpnrghmj+H7j9
	 VuDCIdMc/Iqwvbk3WQ8e5UHhOUBvEobJSRkQ79ktsG5HDnHsEUvjv1X+qfkSpeDPTAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cS47SFNB;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5813606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5813606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cS47SFNB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=bJbhz5jQb7yFe5UAakwpKeztwlljkuig0DnC7oIzVNk=; b=cS47SFNB4IUJjE0cmE3wytM4JF
	t3d5I4Cijtm+VL8NXI6N8yfVuVoCbSnLDeJjrnxhrZwiaxb7yl0AaBgcCz1IDvrDL4tvRbQTag2Fj
	EVrhO06ScFRoCeNYnWe5k5SznvXXWYGm/Zj+4W4No18eMkN8oD7e0IQCkLB/yw8bYsA4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xh17C-0071iz-0E; Fri, 25 Dec 2026 09:57:30 +0100
Date: Fri, 25 Dec 2026 09:57:29 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [RFC net-next 1/4] net: phy: separate C45 register space from
 C45 bus access
Message-ID: <c662f946-821e-4c76-a833-2c25f1b43c49@lunn.ch>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-2-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261225035510.1254120-2-shengchao.guo@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 11:55:07AM +0800, Shawn Guo wrote:
> phydev->is_c45 says two things: that MMD accesses use Clause 45 bus
> transactions, and that the PHY has Clause 45 registers which the core
> should use.

It is a while since i looked at this code, but i also think it is
involved in choosing between C45 over C22 or C45. And this is a PHY
property. An MDIO device such as an Ethernet switch might implement
C45 over C22, but that would be proprietary, where as C45 over C22 is
part of 802.3 for PHYs.

A Clause 45 PHY found via Clause 22, e.g. one described in
> DT without "ethernet-phy-ieee802.3-c45",

There is also more to it than that. Look at mdiobus_register(), which
none DT systems use. It scans the bus, first looking in the C22
address space, and then the C45 address space.

Even "ethernet-phy-ieee802.3-c45" is a bit ambiguous. The binding
says:

      - const: ethernet-phy-ieee802.3-c45
        description: PHYs that implement IEEE802.3 clause 45

Clause 45 documents both the bus transactions, and the address
space. So what exactly does this compatible mean? Use C45 bus
transactions? Or that the device has the C45 address space, and maybe
using C45 over C22 is O.K?

>                                          has the registers but needs its
> MMDs accessed indirectly through registers 13 and 14. The core only sees
> is_c45 = false and treats it as a Clause 22 PHY.
 
> Add has_c45_regs for the register space, and use it where the core picks
> between the Clause 22 and Clause 45 helpers: reading the abilities in
> phy_probe(), and restarting, configuring and checking autonegotiation.
> is_c45 keeps selecting the bus transactions, and still decides driver
> matching, module loading and the c45_phy_ids sysfs group, which rely on
> the IDs read at discovery.

This is a good start. But i would also like is_c45 to be renamed to
make it clear what it actually means. We are in this mess because
there is a general lack of knowledge about the logical separation
between bus transactions and address spaces. Whatever is_c45 becomes
should make it clear it is about bus transactions. And maybe it should
not be a bool, but a ternary?

    Andrew
