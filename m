Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323739;
	b=U4I60azUlY9z277Am0mlR/nE7hortXq8Na+fNiK5HVOmYaPoLZMAl8P+zTChr1jg1qx/
	 HEfAY1lq1MwL6IARMbcIdEDj3glF9HOvcZR+jkMpaWpRGorLOToysH4wx1XaDkJFrXkID
	 ttq56DrvhwdKaM+IOlBrye9tXM8yheqx72m3iPEZjnAnapqpjY3pJCCKfPD4n2EK6tGwM
	 idW8j7ROS8uGang8Uq4989ZS5UF8Kb4ICqYKhuY+1USJYRs70/3quwgCMVO744jZlYzUx
	 TrZgCdCGqDwplmocNtZe85lbeLw1Z4acWujxleJeysY7KymmzSOcYd+h1NS11Y38pgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9shKEpDAJpaeL/GmNv941hu9UuSknoybQvvVvx1gFQY=;
	b=aAa6dtN9XXB0cUzdqo31OxRHOD2a3iru1LpF43H7/AGIBzpLajF/yOQucMktqWcH0V0n
	 Fy1guOji/jjphEvKv9vAnIZCjkV1UCwuu/3Wdldwuzt+2+F5NuawvzJeoVXhZJC1gTuEV
	 W5KI5rkpb2+zAXodhyrP7oz/pZM+2WWQLZ/ra0J52oKx34myTxdxy+bSZI4bh4JVaPPld
	 5xrKTasc7l2yevV5e7fS6t5j4I6YHzdAC0Y7goxyCWOPPk42WElxBoOU/8Qyd0pTki6ht
	 MHBs85/EqJD8TQxSxdk4SE+BvtXqGVFSPCpaeSTVbxfHLKVrDvXwQcNeiRKHdIXeXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aBTR/JKM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A5C606A322;
	Thu,  3 Dec 2026 18:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBTR/JKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938921F00893;
	Thu,  3 Dec 2026 18:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323738;
	bh=9shKEpDAJpaeL/GmNv941hu9UuSknoybQvvVvx1gFQY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aBTR/JKM9tMK6i1UKsk+ioGBy8BxKgWUM+WhKWO+x7CuOzV6VWC1d5p3Pq5qEx9ir
	 EsZpaU+ukJqDm9HK1F16PNyLEAyN9W6kxBxVxoWEtnLjXGpXYXdB40cgU4PzbFXPRl
	 xu5vhlj7PosCusUohsBulcPAvoAZEsndao6BXWAI5moSmqG/4QziKAQATQgbxTD7uN
	 dRSDqlV9YeRcDY7h8Do/5unhWurR6I67IlfE1kfi1aKyN0dAmTqyyYHWQAOgQim4Gb
	 nm7fT0D62hNllw/9ZC9Vd0qF5/ONzEbCkbCexmHxFL5NSEwJjWOag/eXlJAMwMvSTF
	 KV9w8X7+HU1hA==
Date: Thu, 3 Dec 2026 12:48:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jijie Shao <shaojijie@huawei.com>, devicetree@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jian Shen <shenjian15@huawei.com>,
	Conor Dooley <conor+dt@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>
Subject: Re: [PATCH net-next v5 2/5] dt-bindings: net:
 hisilicon,hisi-gmac-v1: Add mdio bus child node
Message-ID: <179632373631.162541.2882288460329982700.robh@kernel.org>
References: <20261127130729.1263920-1-mmyangfl@gmail.com>
 <20261127130729.1263920-3-mmyangfl@gmail.com>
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
In-Reply-To: <20261127130729.1263920-3-mmyangfl@gmail.com>


On Fri, 27 Nov 2026 21:07:25 +0800, David Yang wrote:
> This adds an optional mdio bus child node. If present, the mac will
> look for PHYs there instead of directly under the top-level node. This
> eliminates any ambiguity about whether child nodes are PHYs, and allows
> the MDIO bus to contain non-PHY devices.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  .../devicetree/bindings/net/hisilicon,hisi-gmac-v1.yaml    | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

