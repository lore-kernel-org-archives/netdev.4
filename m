Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598463;
	b=OxWZOzqZDRfmhMXeh4iMg0WuqryjaLVbczjSSEgOWQEFRkHIZBsn+dATL8hUgWN389t4
	 0ZGu+Di+WQIL7jz6CMPvf8ZqfiUlU44nMPPBll0tNFqouViB78Ke8b0t7BrN7EN15I7Yd
	 1CZmLuKsGNjBO+E6xJ5dBWpAh0Y3muvaKdffkKDqzkAnCBrMlh+5rZ9xhlPrtXEJ+wI5T
	 P6QREy4HLOMxx1u4UkieHmhOdTtKIqx9+aUXJYSI+OUlLxeT2pm8snSgSLmM3PpialJzz
	 IXnB37/YW0QSwap+tLFjTWs8nZtZcR09USvNe8QKgHkWzs9ywkYsyxwzZ6gk+wGSZ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598463;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CXRLRTmYChWjPiCq1EaX8IgODpqEwwMAMUTw2VAJisQ=;
	b=4hQWVWDGcVBjrcqB7D3g4xq6o6WvHQprsCN0ToYI+sr3HYyM290VtrQ2Ns/+lLBdo64N
	 r5gDYXFZWVnSoPHquOCWza1sB4Fqa2hrA7chBwbGV6K0ryLH/bNnJJViBg/BAXdRSyY5Y
	 btiKN8hF5QLyta8YIMdjCHUWQ60vEZ/4Sbb3cYfLgdaxOuzOcmTbXYkN7JbVeNBZAG2A1
	 OCny3SIxgzSP9deJNszOG/hk+s05Pv+FAnm82zrndKFjkoNR+sSGHOf4ivCPogkQMo6ng
	 yKDlXhWtp568Xp3CLZKobJRqkT9asV9MEK1T7VPn9VP38d+pba8lf5pP+FBeCDbOgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJAS4gvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D00606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJAS4gvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488411F000D9;
	Wed, 30 Dec 2026 02:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598463;
	bh=CXRLRTmYChWjPiCq1EaX8IgODpqEwwMAMUTw2VAJisQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VJAS4gvK7MyqT6/Zz/CAfNJanVKM+TnYdgUabGPC10Snaap7WKu/gdL2SKntK4l6z
	 0rpaL3aE2ZeLdd+po1LBxDTdjjCax77+ZllpFmgdSSHbP4Bbt78FqVYt9b79tSN3LG
	 OA6HyuazVmbhaBtFli4tYFFZkVPdsrauwPjc2NuDNCkpxM5X4PD2TcB+13iXQDQE8D
	 WQr2WRyATDwngmvy5zs2q5Vy/xKGN4zmODYT8O+oSCn3DanSqro/4ZxryIBHFWMtXu
	 WVhCxtbiKrqGsJhOt/VXtQ/1xbw1E4ve4JT5i7mbnK76ebtr3uTk9KhWhJeaBl4Q92
	 TQJi3fvZHf41Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D2B4380820F;
	Wed, 30 Dec 2026 02:41:03 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit for
 DWXLGMAC
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859846180.3146947.12128403194144426058.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:01 +0000
References: 
 <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
In-Reply-To: 
 <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 he.peilin@zte.com.cn, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 14:18:46 +0100 you wrote:
> Commit 5fdf704fbde9 ("net: stmmac: remove software VLAN tag stripping")
> made stmmac_has_ip_ethertype() trust the RX checksum engine for a single
> in-payload C-tag (VLAN_ETH_HLEN) on every core without RX VLAN offload,
> as reported by stmmac_rx_8021q_offload(). The intent was to keep the
> previous behaviour, where only MAC100/GMAC, which used to strip the
> C-tag in software before this check, accepted such frames.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: restore xmac RX checksum depth limit for DWXLGMAC
    https://git.kernel.org/netdev/net/c/c5728cd172c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


