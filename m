Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642347;
	b=uiW25QPVZcB+O5axP0hcEG2SMBRiUEY0M2wyyp1msW8U6BaEyOnAc8VXQgLYu/KYrM9o
	 Gg1Zu75X47Eq7XRXZTRMBEALW9fGOaiiYYDmShp91+JP0efSDXp0Vtuln7/BcYDMsFRXh
	 NWCfXwTWzi+BFr0L7w5J0iWe3pdgXkBwPCYMIyQocRLZyvlZim3BBNtpIoEJf7kTeCi5S
	 yNaYWyN+ONeGpmZY5iNj/YtT3ypkyXiQPhU2kdgnugeVHnKjIpxNFjkjPZyrs9Fg5tfZh
	 OePWGv4HL+3qs1pLObgm4so7hu41yDw6GVnas+jD2mvNKIbOZirHVCW4NtY/q+bsREg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642347;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dSWD5DBrcIQ0BBwb9d7PwmF8jE13wGAr3shn0txT3Os=;
	b=QVR0yUCqBced9+t2pGCKitgFDkyubnhBa/U1VRRMR378coKDGNcpil/KD63sPD1VFvhg
	 pO9wG39iAiaiOgLivfmo8unF30BFMpQwJ00VCmzvCAcmmCL8v/KdMVdqqkaVzBcPOi2Nn
	 1i6iA7Q5c1N7TbQXEfnO8H3ASKNki2h68VEzf/jv1MFSCLzwPAoBJXI5bcne+mdAFc2Jt
	 hdwZUing6bgxolEX81w/A2liNMOmMnnw9WmbvKnCJNykAK4dPcyfm7V3bHJzPC5MC+Lz6
	 EYochxEdxp5+AREg2PfcHHWVZEO7Zne0dVNioCfmweX3cnlBuiuzcQ5U5N3+AVvdVMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvTE6I5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A96606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvTE6I5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE7D1F000D9;
	Sat, 19 Dec 2026 01:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642347;
	bh=dSWD5DBrcIQ0BBwb9d7PwmF8jE13wGAr3shn0txT3Os=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dvTE6I5DDYcBPpSdakeCC2ooOERuNWEigrY3BM9cBF1b593HQpFAg/Q2VFXsA6fJN
	 WfqkowAfP2VYr7Z9hsR94l91G/SALiHzyZ2vl40b4ZHmFgcFDxnbYgSQtBPuCI6iFd
	 LikjN+B0WJ6PixHndhYzBYhqEF7Rq0Xb6kshU5OZg2OdwUgmcrulorHlNN6TNgtVqA
	 r1YNMH9/bQiCXFEATvUudrr6anOQYHZ+UzbpkHuNBh8yNn5/welRtsInzMcM3AtPaf
	 1Gf375u6vx4GIuGJjfLDjbBS6pw1HibGCoMUekqrq+R4oz12syCliXAb9GPBnw1oDi
	 Yc/g6q/V8rDGA==
Date: Fri, 18 Dec 2026 17:05:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Arthur Kiyanovski <akiyano@amazon.com>
Cc: <netdev@vger.kernel.org>, Eric Dumazet <edumazet@google.com>, Paolo
 Abeni <pabeni@redhat.com>, David Woodhouse <dwmw@amazon.com>, Zorik
 Machulsky <zorik@amazon.com>, Alexander Matushevsky <matua@amazon.com>,
 Saeed Bshara <saeedb@amazon.com>, Matt Wilson <msw@amazon.com>, Anthony
 Liguori <aliguori@amazon.com>, Nafea Bshara <nafea@amazon.com>, Evgeny
 Schmeilin <evgenys@amazon.com>, Netanel Belgazal <netanel@amazon.com>, Ali
 Saidi <alisaidi@amazon.com>, Benjamin Herrenschmidt <benh@amazon.com>,
 David Arinzon <darinzon@amazon.com>, Evgeny Ostrovsky
 <evostrov@amazon.com>, Ofir Tabachnik <ofirt@amazon.com>, Gilad Ben Yakov
 <giladben@amazon.com>, Yuval Sarna <ysarna@amazon.com>, Shai Brandes
 <shaibran@amazon.com>, <ena-linux-upstream-maintainers@amazon.com>
Subject: Re: [PATCH v1 net-next] MAINTAINERS: Add ENA maintainers mailing
 list and drop David Arinzon
Message-ID: <20261218170545.76489e22@kernel.org>
In-Reply-To: <20261211010400.9335-1-akiyano@amazon.com>
References: <20261211010400.9335-1-akiyano@amazon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 01:03:58 +0000 Arthur Kiyanovski wrote:
> Add an ENA driver maintainers mailing list alias so patches reach the
> current Amazon ENA Linux developers, not only the named maintainers.
> 
> Drop David Arinzon, who no longer maintains the driver.
> 
> Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>
> ---
>  MAINTAINERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 70be821a1bb3..b477ac33aea0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1038,7 +1038,7 @@ F:	drivers/thermal/thermal_mmio.c
>  
>  AMAZON ETHERNET DRIVERS
>  M:	Arthur Kiyanovski <akiyano@amazon.com>
> -M:	David Arinzon <darinzon@amazon.com>
> +M:	ena-linux-upstream-maintainers@amazon.com
>  L:	netdev@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/networking/device_drivers/ethernet/amazon/ena.rst

not sure what the official rules are but could you make it an R:
entry? Or even L: ? Our scripts which try to find inactive
maintainers / approvers get confused by these M: <list> entries. 
