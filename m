Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607574;
	b=Rs0hmAtfzh361cnTdfGU1XErs5O2QVbXagWsrZNOJzQqlIb6hzqLQy087eKRO08U2Bg8
	 KnREb+jQmFsUxurr8f52A9exFXSu5iLFAB5nB073ppVvnESiz4UGSlwMfk+7bTAcPn3QS
	 Ux4aeUzJybMHTmYOW6paAR/LFe56O627Kgju8XSFfyd+DrwAoAq7dzGqSERIzyll7N+Yx
	 Nb7mrOIZbJ7JFRb8Djdx7IonOYvKbeSKUK4hT2CvCDTRX3g3T//0qT1aWcFHPGrI0zMY/
	 JYpWmAWqzubywfu+2anVpqD8VBjKj0bfKyM9yfKo+Lz2BjHtwHhDzy5vlurW5C9xWlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cedHYjYqiSegmUAc70bzgL+n3Qo7LhKXU5HZERk9HLM=;
	b=T8S5h7sPfLuN8rpdFg3k+DaH7UlgbM0v9dY05XZUxN4tzDHllO9JtHXBmjim5gIE6aZ9
	 8Gu0yY9CADHPI3pRzn2glBoNw6WESZXk5tah10jo1HE7DThn1JU5FXUehSnhIfD3vaO1J
	 8POzaeKbrXxebynSAnKFLxB4OL401/TuKCKu9TMSNLBmDOWhyWY6SxRu1cLQElaMXkd54
	 agk4PGFKxd4EfJ+HULUnconkgjDfXd0roM9rbraqP0kxnmuNQdIYlOEIbQ9HBHFPSl+su
	 uhozcK5YIxxtlFBOIcv82naikmzNPUkMppceiAa7xFPzfFtpuq2hs3scrx45mBmoZuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHR2RBVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD65606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHR2RBVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868F61F000DD;
	Fri, 18 Dec 2026 15:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607573;
	bh=cedHYjYqiSegmUAc70bzgL+n3Qo7LhKXU5HZERk9HLM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BHR2RBVU6jSjngIrpvlEgaOlwPEqEp6YTvuxeY+W7ietd0kacDWZF17LhfCWdoOXR
	 wpgHI69Of9y5gQ1IrYyKwGocPJ5nOYyAakw380ywpex4avMm4wBDHYapxTG73L9e2k
	 hGtZ7qY8z+IdtVNe0OIoxi8Ox7epVQ4arw2IajM48QhF3854BmXGguivP5vpKlZVdC
	 GP0dYqvrLiZswtyiHSpkkgIcIGQyWFUufw94YBwYWRKmVIr/ls6r5iXcj8H8yC+VG4
	 VkY9eUgjU8gcsiZcQt8y8Z/hSiukUL7HpupdqMwt+/eoSBH46R6scI5+GASBGjQD/I
	 0V5gxCYCsQ5cA==
Date: Fri, 18 Dec 2026 07:26:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "David Westen" <davidlwesten@gmail.com>
Cc: "Loic Poulain" <loic.poulain@oss.qualcomm.com>,
 <mail@maciej.szmigiero.name>, "Sergey Ryazanov" <ryazanov.s.a@gmail.com>,
 "Johannes Berg" <johannes@sipsolutions.net>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Abdun Nihaal" <nihaal@cse.iitm.ac.in>, "M
 Chetan Kumar" <m.chetan.kumar@intel.com>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net v2 0/3] net: wwan: iosm: send the host sleep message
 on every suspend
Message-ID: <20261218072612.3ca69d7d@kernel.org>
In-Reply-To: <DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
References: <20261124172627.41847-1-davidlwesten@gmail.com>
	<8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com>
	<DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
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

On Fri, 18 Dec 2026 06:39:18 -0800 David Westen wrote:
> Gentle ping on v2

FWIW this series is now very old, AFAIU patchwork will keep
auto-archiving it. A repost will be needed whatever the resolution of
the discussion is.
