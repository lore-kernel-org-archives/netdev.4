Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532012;
	b=F8xKkY9e0wAvcmxpgEWDhrjiyrFOgsz5aCRW4ysL/tmZqdM4YoRjkje6p6F0f0N8wjCv
	 Y+QFwgltKmp/hO6a2AuQaqmmi0UGIuwDR7gZtOkDLTZazKCLoNUkR7IEp5e2ASAcYJvro
	 wIP2MwCYNDFyZ8Zynjk0+ah867hs09PrrCk34NWTfGl/zbNaL7GCbzsuXNxiCedRZFDDq
	 Hj6/nrsO4UQUsLbNMpqgAvtOKeaZ0/oVmI2xjm4cMgdK44oReyQrf39pS6SRVSA/it9zX
	 u2cY582CvKxrRFuZNndim9c2+KOmxNHmja5uEM0SlNJ/gL7zCfptLsWkuIRXG1Zzm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1uF8zTvNNFHbYApcnQuVqCamSnlam0PraLyqQJHGifg=;
	b=yRB/9Kt6mQw/4zB8FWXZ9XwHZa0iBRDQTK8nn9imbyknrYbG2X03oknS9eU2gru/lTeX
	 uhg2iPl7Ug4IJCoth2K6iM9GoYHpAMpNY1t6xHT6G61ZwtoqpWpoCgCPhmd5HAdYTDYl+
	 ZYeLiNlv1UnzSc09CUiwEaSQnUFXMEv7u9XnBn4GMU3d20CX2kQapU53P2TAt4ZBpSXrT
	 d9BcHw5Wljf/V+HiQeyHL9SfX2BC5L63tAZJ8DW4hfKSQxHMyN/5mYNoSn8ksQt+tk8Nr
	 bnsbPFisj7+ioc9zYMOmskLrjBpImLuxxp7usnzOyJSpPaHzaSMMUGarQiavlNJeR9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AerRHkN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5825F606A330
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 04:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AerRHkN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA281F0093B;
	Sun,  6 Dec 2026 04:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532011;
	bh=1uF8zTvNNFHbYApcnQuVqCamSnlam0PraLyqQJHGifg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AerRHkN37LOj1/IQNLUe/INbea54XkpsuLJbUJXhtWOKt5kgBR7v4j1OIj2qAlwFA
	 QTBiTOhDYihN3Jj86m/UvIkLhSvEfTXp+kWezAFTQmFk6TnbDkXuz0jNnjK8QZvPq8
	 JtEfk8mmmrC1GREKTGcxNS/0w7R5VZ4gQgSFLd5Rdu0tVjWJsB2+KGFZkJqQMt7eFA
	 +SX0Da2d7//nl8UN/pSfQjFE1uAhWz07rHhqbAs3824Qku7u2rSoccfA0dd8Mu9+gV
	 B1JVvMt9EmluA+4FthGNacjNVC4ENFVTtPlf4LTG5I0mA/l2qf8Nc6ZBaxWzRdOA6f
	 UeVo6dzxY7itA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B0A3808236;
	Sun,  6 Dec 2026 04:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/3] net: qualcomm: rmnet: fix TX aggregation
 bugs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653201039.2482135.10779011530504963414.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:40:10 +0000
References: <20261130220200.3378310-1-antonio@mandelbit.com>
In-Reply-To: <20261130220200.3378310-1-antonio@mandelbit.com>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, dnlplm@gmail.com,
 koen.vandeputte@citymesh.com, Jeremy.Jean@oss.cyber.gouv.fr

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 23:01:57 +0100 you wrote:
> Fixes for rmnet TX aggregation bugs still present in net-next. Each
> commit message includes a reproducer; all three were reproduced in a VM
> (KASAN, kmemleak, DEBUG_OBJECTS) before the fix and are gone after it.
> Patch 2 needs a debug udelay() to widen the race window, patch 3 a
> 32-bit kernel. The bugs were found while reviewing [1] and reproduced
> with AI assistance.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] net: qualcomm: rmnet: recheck the aggregate after flushing it
    https://git.kernel.org/netdev/net-next/c/6df31bd5cbf0
  - [net-next,v3,2/3] net: qualcomm: rmnet: always arm the flush timer for a new aggregate
    https://git.kernel.org/netdev/net-next/c/42f45346e0d7
  - [net-next,v3,3/3] net: qualcomm: rmnet: fix TX aggregation timeout overflow on 32-bit
    https://git.kernel.org/netdev/net-next/c/0b53e28a8140

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


