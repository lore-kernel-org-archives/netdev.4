Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342421;
	b=fxPs+fyE0AKp+zE/Q2CvUe190Av9U5hDMD2XrOdU9VpBg50Fwl6Tv7iXLudzH3JPhDny
	 lqOP8JbLWofuDaRMrbIa0cio7yeXCXQDlGZmOAMjaRRkgunHQ1DWHom/1TRJbLuybo61Y
	 r4+EGrkYYpwYyjHq3FuuqMneptRHsTkNFOv1s+fiB8lhWHtRU+4eslOaO2Ceeml9nFAqe
	 zhyudbScAgIsjIXnZRTI79Qz2F2/CeUvTdlEJW5athR4WnWa5f5e8fTL+fo2PLboV1pnk
	 sPe+5BuGtU91YUZw4b7sbAegVYWc+j8VB+XQBRbEsJ+6SGiEk1UBHHHMdaHBazSt3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KX7CaBEinAUA2M10Uz1tHWq3Ii2s8+Df8hHq94ZXGxs=;
	b=rZze/K3RSzZrBW03JicYpiDOAoAk0NMPUIhceiwLSvheFMbjF4SBO8aA6/H2jSX90nxS
	 lCd+2KtvfGNyElSh+W83gHHa3VWT3LLNvVaWZ8XSkZyhNmx9P/m9UNPjx4fTTUTK0y89O
	 NEZ1OgthXzmKYOcM9A+MflUf7JTkJaDSpt1aT6ua4bSznNj5FLnnx6RAsBbXHNJzv+E8q
	 hSixmMXoBW0kN3tkM0TG4w2LR35qfyHkWuWaajcFMn7hY6FvEyBEPLudgSFy2vU/i+5mA
	 ZvIQBB05nQ1D4EWDhHCELCIIqT94HDjojtjTpcemN1jDHRlCqHLdtQjwSIaLAS3ySig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9oZlb17;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00458606A32C;
	Fri,  4 Dec 2026 00:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9oZlb17
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950A91F000CE;
	Fri,  4 Dec 2026 00:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342420;
	bh=KX7CaBEinAUA2M10Uz1tHWq3Ii2s8+Df8hHq94ZXGxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z9oZlb17n12ptmQDok0e1OdHaTAqvNBzh75au88DD1NXoprtJMGx7iCEfbBukTu4b
	 rpK2uEyPBwUB+8C4GZqj+LNfZMzg2DkhEKuAXHBWCv1FjOFEqOGK+pC1+LIEza84tP
	 2T2lJJT0TC1Lg5Rvs9hMYIvovK2WM2BcbLlab8CrEsokLkhkuANkGxihozJnfkLMQo
	 mgi0gyzPKLQHTXg1fX5S4J15nl/lnv4zn13CS3uqZBG1rdY/e4cDhGUM9BcCm7nBMe
	 mU3RYlvYMf/tWooHg9GkrCWCi1CETbfepMT126rmbeShn7O+5M2bfWm1UreSN0UBtQ
	 RTT/mwUYO/8wg==
Date: Thu, 3 Dec 2026 18:00:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Jijie Shao <shaojijie@huawei.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jian Shen <shenjian15@huawei.com>, devicetree@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, netdev@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v5 4/5] dt-bindings: net:
 hisilicon,hisi-gmac-v1: Allow fixed-link
Message-ID: <179632919204.910467.2314554650410334632.robh@kernel.org>
References: <20261127130729.1263920-1-mmyangfl@gmail.com>
 <20261127130729.1263920-5-mmyangfl@gmail.com>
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
In-Reply-To: <20261127130729.1263920-5-mmyangfl@gmail.com>


On Fri, 27 Nov 2026 21:07:27 +0800, David Yang wrote:
> With fixed-link there is no phy-handle, make phy-handle required only
> when no fixed-link is declared.
> 
> A fixed link gets no MDIO bus by default. In such case, MDIO devices
> must be placed under the mdio node, and PHY nodes directly under the
> ethernet node are rejected.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  .../bindings/net/hisilicon,hisi-gmac-v1.yaml  | 20 +++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

