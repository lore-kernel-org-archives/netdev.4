Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059206;
	b=SwhiP7891O0qkCH6Jkfv4E/NGBabw8/bZvc9EfzG9gbne0yapN2j/w43f0tVlqHHO7Qt
	 ndl1+geBAj/motRoWKVBfcigjnyFGzN1oVYbyLk/ctSvzolMXPDjlCWbUXfzR4F+vvHNI
	 MS3iXc/2yPeUOnQ2/KarFJ7DB3/VIsXnx1W5MnfrrhYp7rBf1gC0Hkb3qNzW2cJO/wK0j
	 D0Eqwwokdk7gqtCFyFnSY18oa7j8Sprkuo99GFDBzGVW/pyBwJ4pGVb/jBBxip7DjwoPW
	 Sv+O03G53qBAoCfzC5zs/yGf30Mie2D6VgGwdP3DFtXICZaFzBlmgtzN/fMW1ve7P/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jp3+JHhBumhGg0SIggHfSf+ZEvHlb3UayOCn/Rg4v9M=;
	b=KYgXIn1wfmlCvsGqRWh65pIIivg2JfYNruXJNyNDytN390arVklMHxmhQYMsjultx7pS
	 cHiBl7VSB8znOB9hHfkfbPtpmXg6bHZoyAoZlH8Thsdn2ikH4Ks2a572fnABUbHE6SLQD
	 gDdeXJBRu5A1zas16RKaxPNJaCzyyj/s7wM7yqS5Sa4cWr8r54RHr6Gqme0Vtlnrkt6U5
	 5fj2jLQAvsRQAXYmnXW+W2YcFTsGfZXCQTJ8wcvd7ni82YhqE+ydoqWTTLeMH5oxqH3Ny
	 rcst03qovrjZhVR0oRCB88rYQ7i0F0W5xaVD54vqidlG8yvAf5f2IO2t8E06Dpa8W2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwfphDte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5E5606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwfphDte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C341F000C1;
	Mon, 30 Nov 2026 17:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059206;
	bh=jp3+JHhBumhGg0SIggHfSf+ZEvHlb3UayOCn/Rg4v9M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HwfphDteuGdGy5zUsgB/N1bv9t/mcAmEqL86mbzKWzgC23h6dPpPBPEn1y88xURJB
	 3oyEupC2tunO4rF8SNn+aDB2p2vYL9RrKbbBzZyZZ6EZz9tgmbqhl9HAmVlflIui/S
	 R7RczLx/gxWjsNyxJkCprFwmHh86g2iHTZRlZ36sSKsdxjgXiX9URiw//FYGx7V6E+
	 i8lt548SFpABHmRo6fwujAj7rmWowjQs1J16n8eUBw89341HI1UPq97WwIzwh5ycc2
	 zAPuKs8imled9Y11sOBVEt2rqkXQkXSdEa+x8lnhNQ6yjbHGB8/rp3U88mlo/kLDH3
	 kkcdvba23HFLw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB94039E8A45;
	Mon, 30 Nov 2026 17:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next] tcp: use order-0 page frags in tcp_collapse()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605920475.3446342.3504512120291654945.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 17:20:04 +0000
References: <20261123154708.360226-1-edumazet@kernel.org>
In-Reply-To: <20261123154708.360226-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 kuniyu@google.com, ncardwell@google.com, horms@kernel.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 23 Nov 2026 16:47:08 +0100 you wrote:
> tcp_collapse() copies payload into linear skbs of SKB_MAX_ORDER(0, 0)
> bytes (3776 bytes on x86_64), each of them with its own sk_buff and
> its own skb_shared_info.
> 
> The truesize of such an skb is 4352 bytes: 13% of the memory is
> overhead, and a collapsed range can not be denser than that.
> 
> [...]

Here is the summary with links:
  - [net-next] tcp: use order-0 page frags in tcp_collapse()
    https://git.kernel.org/netdev/net-next/c/16f67342f619

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


