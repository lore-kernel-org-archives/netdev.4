Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967675;
	b=C4vej79NMKXyT+kaJ3ywskQmMiOfx2/g7jwsXScxMu0IwYyiYVX5/ismrpCO1Wq/Pq6b
	 v6KuXjMrlNkGZuAOcYStTtRGOPd9HamgYtrt9zhaN1ND48NkOqWZ8m6+4OAp9OzmRRg7l
	 7LLc2HB0DaHD0bfpkdhzYJ6SK8RtnbAqhOtqC8iqKxcN7JagzExHvm8A/Y1bEYzJWK2fA
	 mOfotDMZyb3Ul0+cIZJj5vgziSDuBRrpVB60Y30GAKqJuguLJdY7yO8aU9zKwKTLTqIRC
	 OjIr4tN05j0JgGphqfSsmZzghaIGmtgy+m0zw82mjaPHnndRHXmPRoQHwO/oncoDDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967675;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=0UzmfgDOoFnWBxFeepwdXty4wXbsDLO3WmUn49P8t8o=;
	b=18TtRgqQf0/huwcneaDsGXTwvzuYAKh4DWwN0AZQAxZToRbaVWuS7UHp157BQ5h4VPE/
	 9U1eAcHrWg5IYmN5oRAjge5NzituE8Q9LHHWQMHJglsUEgKhlfn1IAxhUb1VIUrYu/36t
	 Yh9KZhnIrQNboA7tPXwbi8e5CwnhCUT/YdcLsdz0ADdAsFsempBihciw0O0rs/R57po2O
	 ZgpOYqNNsPq11o6bNcRLWJArtUx5vAWLTvL99vLuVcIu890Cf1O/AOq2r7sxR9U2DOkYX
	 Rz1dv7T4jFHISOoNplWc3Vcrdw/iqjLqBGjFDtMb0zzGPFStNvQ3w1/8UsxMIYzZvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=dQztAG23;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55253606A323;
	Sun, 29 Nov 2026 15:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55253606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=dQztAG23
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=0UzmfgDOoFnWBxFeepwdXty4wXbsDLO3WmUn49P8t8o=; b=dQztAG23jobdxtiRBbZ/HXsbWE
	WaspNckUlEj42tq/BgFH0q+aaRJZIqOEdIyn/TshqnuLPdEkCJ73t2psb+Nz2hDC1ZtFIy+ETeOMJ
	xgi8KxrN3phMY7XqrSmtaRImJsxhWbXryExHqrnVJsu9wSL32KkzNTpLJt84FEWEb7Yg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXhEP-002AKK-RR; Sun, 29 Nov 2026 16:54:25 +0100
Date: Sun, 29 Nov 2026 16:54:25 +0100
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
Subject: Re: [PATCH net-next v4 3/5] net: hix5hd2_gmac: Use mdio child node
 for MDIO bus if it exists
Message-ID: <74dea773-6534-4269-9c3c-02f1dc5e487d@lunn.ch>
References: <20261126005524.4156940-1-mmyangfl@gmail.com>
 <20261126005524.4156940-4-mmyangfl@gmail.com>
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
In-Reply-To: <20261126005524.4156940-4-mmyangfl@gmail.com>

On Thu, Nov 26, 2026 at 08:55:15AM +0800, David Yang wrote:
> This allows explicitly specifying which children are present on the mdio
> bus, like commit 4d98bb0d7ec2 ("net: macb: Use mdio child node for MDIO
> bus if it exists").
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
