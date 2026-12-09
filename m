Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826606;
	b=JI5p4gW3i25gWIveyqqSy0ASfKbOBnK37gtQ7wD8XN8b6so1tgfK0GXgZQ9WHj88NT76
	 MOzBSlbCGhC3xGG6hYg3sQXoX40YEKo4H78yicSovey+PzjJLobyDxM3nrw6474NKJL3H
	 zWJxdk/EbcHnhjmBVsB0gvuQIMFVWTt3wVSwvSP0KjNdhOCwKRQXN5vuqef8NSP6aGCK5
	 pRZqI/+i3B/xf5ggC6v5B8U/QAD8LFOL98rfUKPUB0XrGQNkg4oniTj3dMqxxuNykQR4q
	 rIAE1Yzh4pY8EAi3zqAi4RXQz3bGZGrc7RnTE7w/JH9px6vHeNsQvP8iq/TmwFwE59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/jj3PXIB3a6PIyhwkOz0gmYchO4lJzRMI/CmhJCUTmI=;
	b=y0NkbVm1q9VOzQyGc9MDs55aJjPx7BvN57GtlLuhTfEVb3IYXd21LVS+3B5+vgEMKoW7
	 eVaQdjLbg32UdpoqAV7p6cHBZqVUHun3C8WTjKH+5nNWI3X5WOyN5zcbUsoVI7o8QEkHc
	 jAlIESO5Ozvn5dd4nYQI53Q43idAoawu6y93LOBiGRoGX16whDXRtoWnIHtN8llCNw1Ir
	 9mKBFLDPUEdXx0/roTtqBB1hbo1ji34bZHf3tojrXJbjxhJYzR72TwJA2DqTXeYvKmVjf
	 ctY64lrIQ9w+SDz3hDjce3MiVR9DIIn8C4uakArb3u8IJoGgv/vDlA1t+gbf/4r3k4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDu57pSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F365606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDu57pSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31711F00A04;
	Wed,  9 Dec 2026 14:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826605;
	bh=/jj3PXIB3a6PIyhwkOz0gmYchO4lJzRMI/CmhJCUTmI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cDu57pSC5PgbBuo+ReC0sQNShdn1DfXXcx9oAB+ycbbtB8KhjJz4/luf27miVcxDy
	 p6f2pYWKeXdtBlvXFkH7A8cn/pUpJFeam0fCg2TCTD53qarBS0krbC/zXLrvAQJ3HA
	 qhULafWeaqqRLozDaJKafgJ7OcAJyigpp0e5d5V8EsIxzNVJ8oOh7TAffCBxjsDfVD
	 QJzEqlURDqzX45USW+sHrnE1tE9hdbSiqUJNSxk+n+WeKr7MUvhoyy9QRsxYfjPvsG
	 UpTufwgjWWpHT7rxlRd2QvHso8a93ij+obyzqc8rWuaZm3q97wZMdnrrXZqQafGz/x
	 ydojcB/cWVe8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BED3809A13;
	Wed,  9 Dec 2026 14:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net] octeontx2-af: Prevent double free in
 nix_setup_txvlan()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682660441.1922065.17164221121344909283.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:30:04 +0000
References: <20261204143316.649751-2-fourier.thomas@gmail.com>
In-Reply-To: <20261204143316.649751-2-fourier.thomas@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri,  4 Dec 2026 15:33:15 +0100 you wrote:
> When the entry2pfvf_map allocation fails, nix_setup_txvlan() frees
> vlan->rsrc.bmap and returns -ENOMEM without clearing the pointer. The
> error goes up through rvu_nix_block_init() and rvu_nix_init() to
> rvu_setup_hw_resources(), which jumps to nix_err and calls
> rvu_nix_freemem(). rvu_nix_block_freemem() then calls
> kfree(vlan->rsrc.bmap) a second time.
> 
> [...]

Here is the summary with links:
  - [net] octeontx2-af: Prevent double free in nix_setup_txvlan()
    https://git.kernel.org/netdev/net-next/c/61864a820038

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


