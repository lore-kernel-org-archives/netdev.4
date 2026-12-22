Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975607;
	b=ucdEW1cEReWLJ0plh4sTM1uNXO9RyykcRYPaQAwu830pUrFsAdLKZsSRei3kDRDoWJte
	 z1DBea8bCIzkGw2q9wPUv02voDmHP9FiIEnaQ9zGuqKCHa01PiLwnFLGPVndaLQFfuhkS
	 UL1S9gN2RTEoi8HCNyv2VuvmrVEbLq09TdJVvABEDjMtsY0iPCDuE2qjqxmCCZ161ZIWM
	 7aslYPerPRMC3PBHojyAqARukgKducYAWwM4uwctCJkPiNxJmvBNOt40dejRcCqUwy/+Y
	 2eJX0PL7L8VV+P041hk0826nBBQqlzZm5PobBX+vZ70g1Y1Xf9E7OD7+004v8xM0+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aAUzobmkaCB/R0668DSjSQkR/FLOjuTS7HEWsUNKFmI=;
	b=tUpsxF1GNhGhBMK4pFJ7FnS1mjMfa5FSi8z50pI5pyPyMRg8xKo1PtAEeLEfor9Hb0vq
	 XtoMbqI1sD7x1hZOvA7gESI7ciz2dVjdwDFaYxbAGnoivCPApAIAaw2fkASX7KkWR+Ald
	 NfDCFBNRA2m/eR/+TRc4AwpTXL/QiKvFzcr6n7Vu6Qy1eB3N/w231MxWiLREi25SzkDlt
	 hercIUnPjSfPLr+fQXjGWsPvrhf3iVcYdCaB09fj87wNFfotjSAZm1btHRu/8Xvn9QIqy
	 iWXHhZTNAbzd8Adu7VDrIkxa+Ffw+l3Gg2gxhg2rbCXokF3ABerQnTAjlJk9b2yRF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebiF18zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A982E606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebiF18zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79D8E1F000D9;
	Tue, 22 Dec 2026 21:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975607;
	bh=aAUzobmkaCB/R0668DSjSQkR/FLOjuTS7HEWsUNKFmI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ebiF18zi23iCK3chujtS0//qqNRCcvnj+L36BWwbjNRulnQlwPYoQC0fN9qwun2ft
	 TNB/BFbitjNDi+NLKxdfG8tr9FOrMfROhdXSC2UlWa76iqH2fek9WFWgTV8IRfio59
	 1yavlrigOnm3KjJha6df9XbmWgHphDN0jLbpzOp4fFd6Z9/ZeKh8FB3P2HMFBY+EV6
	 nD8I3ITcStB1FPbQOPMCUsREkK3WLJBOTyuCC6ALeKnTbgV+Wk1M/OksmXgigWducx
	 pLvYkoKNs7tOyAF3F/eLIPFwhipOgoFAwwRUnXSNmP8lSdsIWBBHA1M8pcRJjljDlC
	 QhzD9eTJsqNTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBFC3808236;
	Tue, 22 Dec 2026 21:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2 1/2] net: ibm: emac: fix TX skb double free in
 emac_full_tx_reset()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797560625.1300017.267392022795278712.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:06 +0000
References: <20261213055259.3238452-2-rosenp@gmail.com>
In-Reply-To: <20261213055259.3238452-2-rosenp@gmail.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, jeff@garzik.org,
 david@gibson.dropbear.id.au, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 12 Dec 2026 21:52:58 -0800 you wrote:
> emac_full_tx_reset() cleans the TX ring without the TX lock.
> emac_netif_stop() only keeps MAL NAPI from polling RX for this EMAC,
> mal_poll() still calls emac_poll_tx() for it. A descriptor cleaned by
> emac_clean_tx_ring() has MAL_TX_CTRL_READY clear and looks completed,
> so emac_poll_tx() can free the same skb a second time and both race on
> tx_cnt and ack_slot.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] net: ibm: emac: fix TX skb double free in emac_full_tx_reset()
    https://git.kernel.org/netdev/net/c/7dd3ea31f081
  - [net,v2,2/2] net: ibm: emac: mal: fix poll list races with NAPI
    https://git.kernel.org/netdev/net/c/3539beb96619

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


