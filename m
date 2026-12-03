Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293212;
	b=jdUYHOWMHWZvmnMHJ0aAcqV2cSUMCG3Ikcmhut54DDqehWIlPTEFFN1WCyeDiP+kvRmt
	 QBpNSUOnNinCg3kNOYec6htTo0j55VzpRQ1TF2BalZSRt2/OHD+3zvvca4jFOzpCBZpE2
	 +cVrQJu34wIXsVRP/OK50Ioz62ul1XHul6f1Md7Tcja9+nGI8mHWF67bS90yWbglRLEEE
	 C0mFYCG51XSY4mNBZoL+XgaSGHLdcK+g5wnq6wPifeviItDKAIdGRO9DVBpUYoXEDb6gH
	 g8jbGmlLUfKW2LLkR1KhVR6Nk3IIHpf6HlYc5IOuK37Bw3LxfN2KUnVvppZlDszglFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293212;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RaJa723r9WAI9KPN2IPR1/D42Jp2ePuKwQvJyyM6CXM=;
	b=CObb+TcSxOsQ7YmhvaxhWA9mgTPNvODM7bOX/b22sEF4vETKPQTFrhEt0kH3+uWJwqSY
	 PsqYzc3F+vLjhRnIiN3sRWD63J17XLZYwHrtG3rudhB3eZRRzTaVuMHyWJ1aT+/aPilQ5
	 8Pq+9iyw0iWxrM2RrWpwwE68pKpKyx/zKuAcwzeEZ3xOlCjyeCb+zhjvzwVEkn+2ycVas
	 QO8ZiurJcIFgaaZVIUIr6g9/GH4P8b2mZIzqDrCVbQnDYiIN9MkRd2VDiEPAcQNkps6LN
	 1bthyVfDPcVbmikVNOy0kWM/JvasK/+haesLxDVnpWaOHhuMFBlkwzUeV0MeZTaOXGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpkuTl3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625AE606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpkuTl3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D35E1F000C1;
	Thu,  3 Dec 2026 10:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796293212;
	bh=RaJa723r9WAI9KPN2IPR1/D42Jp2ePuKwQvJyyM6CXM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JpkuTl3U0CRbLxif05voForYI/6Z45nu8dV4/mZRrh8wyhIQNEvpPSZj0oUGfZ9Cy
	 iHhoZcEslWRloWNTxWnk2o90Xt7pz1m1xsiC90a/rGYuZ6TxMRWYoRbCWfHBvI36Cb
	 +1xpXxVnp7Dt2mpcb0P1U8rflf5nnFwPVX19Fi7DEehKvOInMCYreHwh7w2Q77aM3s
	 X5M1BwnK3rhPoBeHYoSz8IlxUMAjHiSW9OWbP8ZAOWs9tSKoR0qcdg/zRv/688XVnl
	 N+Q6KIvXCZglekF8pvF9uSt6TpyZittM/F7wRcJf5i4Ih8m8raMoHCLumF/nITKIz0
	 vdeOYpqp1aUOg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 348C33808236;
	Thu,  3 Dec 2026 10:20:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 01/22] xfrm: ipcomp: account full fragment pages in
 truesize
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629321075.2506917.2755589677301815500.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 10:20:10 +0000
References: <20261201124252.1163254-2-steffen.klassert@secunet.com>
In-Reply-To: <20261201124252.1163254-2-steffen.klassert@secunet.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: davem@davemloft.net, kuba@kernel.org, herbert@gondor.apana.org.au,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Tue, 1 Dec 2026 13:41:27 +0100 you wrote:
> From: Zhiling Zou <zhilinz@nebusec.ai>
> 
> ipcomp_post_acomp() allocates order-0 pages for decompressed skb
> fragments, but on input charges truesize by the decompressed byte count.
> When the output ends partway through a page, the unused tail of its final
> page is not accounted to the receiving socket. Repeated IPComp packets
> can therefore retain more memory than the socket receive-memory limits
> charge.
> 
> [...]

Here is the summary with links:
  - [01/22] xfrm: ipcomp: account full fragment pages in truesize
    https://git.kernel.org/netdev/net/c/66a8ea84d849
  - [02/22] xfrm: esp: reset outer TCP GSO metadata on espintcp input
    https://git.kernel.org/netdev/net/c/49d6c6c88b9d
  - [03/22] xfrm: keep the mode module pinned until destroy_state returns
    https://git.kernel.org/netdev/net/c/2f3afcc47c3c
  - [04/22] xfrm: serialize SA activation with state deletion
    https://git.kernel.org/netdev/net/c/d393ddcdd7e9
  - [05/22] xfrm: keep old state references until migration deletion completes
    https://git.kernel.org/netdev/net/c/8c031a30a93c
  - [06/22] xfrm: hold migrated states through rollback
    https://git.kernel.org/netdev/net/c/f0e68014f4ac
  - [07/22] xfrm: check inner family via skb_dst for small_ipv6 DF clearing
    https://git.kernel.org/netdev/net/c/fdec80191ba2
  - [08/22] xfrm: account XFRMA_MARK in xfrm_sa_len()
    https://git.kernel.org/netdev/net/c/c5236b0f7521
  - [09/22] xfrm: replay: Fix late packet handling with ESN crypto offload
    https://git.kernel.org/netdev/net/c/923cfbb140b6
  - [10/22] xfrm: fix IPv6 first-fragment protocol decode
    https://git.kernel.org/netdev/net/c/a1fcc50e87dc
  - [11/22] xfrm: fix selector matching for IPv6 atomic fragments
    https://git.kernel.org/netdev/net/c/f0c21f107b22
  - [12/22] xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
    https://git.kernel.org/netdev/net/c/d60bd31718cd
  - [13/22] xfrm: iptfs: force a dst reference before queueing an skb
    https://git.kernel.org/netdev/net/c/b88c75488ecc
  - [14/22] xfrm: espintcp: select receive path by skb protocol
    https://git.kernel.org/netdev/net/c/2803867cf3de
  - [15/22] net: xfrm: interface: restore dst_orig on every xfrm interface
    https://git.kernel.org/netdev/net/c/552253ba07f6
  - [16/22] xfrm: iptfs: make room before copying a continuation in reassembly
    https://git.kernel.org/netdev/net/c/a914eda8aad7
  - [17/22] xfrm/compat: pass on the translated length of a socket policy
    https://git.kernel.org/netdev/net/c/1213df0bc599
  - [18/22] xfrm: Give GC list nodes their own storage
    https://git.kernel.org/netdev/net/c/ae12bd0175b2
  - [19/22] xfrm: Serialize device state teardown
    https://git.kernel.org/netdev/net/c/fee0b300b693
  - [20/22] xfrm: Wait for an RCU grace period before freeing device state
    https://git.kernel.org/netdev/net/c/d4a171f1bcd6
  - [21/22] Revert "xfrm: serialize state GC with device state flush"
    https://git.kernel.org/netdev/net/c/38c7f3b1f51b
  - [22/22] xfrm: Serialize offload stats updates with x->lock
    https://git.kernel.org/netdev/net/c/bb65a0da99bf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


