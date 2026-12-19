Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693013;
	b=wGtSzDqHIHJLgyNQofDIdm/H1k05gnc3tRjXG+F829SZErs39nidPD0Wi9MISAMGLAlw
	 gVLCiUb7KpGGqZ56psIaxe95YDKFz4RfAH+QMp5qEiyAhah+im7Vv4sL9nkUO8BLeLrPt
	 0SxrirLGh3np4PWFZbdEev2vO61at3GDy/ZMHSY9hX5vfdB1G/WUD50qqKeu/F4BXXs+3
	 XXXlLoqX1Y5itDFsECxByLgqEf98qhRkbNx/7pK5o5nHCqze/A0ykQBGPfg+skUhtUplX
	 N2w23MRbpwqEys6xrIIjf17I5nYQ1t8pumKm18NsFePVdxhbSrqR5GNRVBqtU72v71g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NKO1MTOX4JpMmuj/e3KMjlW6Ea9zncOsHFi9PULDvEc=;
	b=v2wgZXmBBM/AY6Qzqk1C6rqcGC9T+6+Ecqu6QGGlKI4/AJLFP10V9B1HJ1V2FlEZ0cAh
	 RMR4MPkF3mCa9Uu3M9g+/0gz12iRGFB3AGZFYYtkrfBXY6MwFJ7SscANYhm49A60Ep/3B
	 XN3OIgYu6rGZG+CO02cjWBrJ7IEGCS1t/zzl8Zoe+LA3Z6IMrNx//1UUOW8rNJAXSYv3D
	 i5Z3bXFqnhY+MzkV2fvEFiOvdm0ApCSjBOSG6T3TRVzuL0jgVApTDRSIbZLBrffqKzmCY
	 2+MENgNWI82BZ52CqSngD0WOByuwsAfh8WwfTyG9DZtNfR3fcZpLE8M9H7Ix++4r4Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Soc3nspg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE9F606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Soc3nspg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75531F000D9;
	Sat, 19 Dec 2026 15:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693012;
	bh=NKO1MTOX4JpMmuj/e3KMjlW6Ea9zncOsHFi9PULDvEc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Soc3nspgOrZ5yEfUysEMuUL38lf2S99uNr510sWZh6qT8othMcNCtOLvYX95ROT3+
	 oYcONCwFemSX6/rikNa6GF2Wsk89vRvW2UmcOJ5icQrPNtTuCeYHbii1sxIQ/Ibe5B
	 rTYEHxqSKafpZDuUb3Gx4FeGq1A/qXQju39gKKgV+gGreNcZZwZ8D4Q+rsoVJN0W8c
	 jakOgPBfo0wpHwQYzA3eqozHKCnui3gyymbySCJtE1NEI3LQikm3MbPxQ27BT0gGpc
	 u0EYNUteFuTn+jWEtgKI/mS6F3hfkkAIvKqyI963RjaRmulSp2WGez7VQp5OIZYM/T
	 tRCQe3YrSD+jQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACDB339358FA;
	Sat, 19 Dec 2026 15:10:12 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: limit tcp_min_snd_mss to 65495
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769301147.2357254.11887983642758216999.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 15:10:11 +0000
References: <20261216095929.98273-1-edumazet@kernel.org>
In-Reply-To: <20261216095929.98273-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org, manas@hacktron.ai

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 10:59:29 +0100 you wrote:
> tcp_min_snd_mss can be set up to 65535. __tcp_mtu_to_mss() uses it as
> a floor for the MSS, regardless of the path MTU.
> 
> When TCP timestamps are disabled, a value of 65535 gives an MSS of
> 65535, and TSO packets are sent with gso_size == GSO_BY_FRAGS (0xFFFF),
> a value reserved for SCTP. skb_segment() then expects a frag_list that
> a TCP skb does not have, and dereferences a NULL list_skb:
> 
> [...]

Here is the summary with links:
  - [net] tcp: limit tcp_min_snd_mss to 65495
    https://git.kernel.org/netdev/net/c/d8c41f8aceb7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


