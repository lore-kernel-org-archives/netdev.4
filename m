Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868009;
	b=woQDiXTlmd9XM4IRAeaI57FN/KWvF4E2uoSaQpd94awNGpvh5vSCiEPRcu6jygh+iM4U
	 qMGyOg8iiB6FPGmlFajQRWaaGciszpSdeAmLNbmBEGCfVdKAcHceqlBGskxVBQRBxRzNB
	 RwLP0LiwD39qXe21fdxfMW18COaVCL8zMzOL3DVxoLidDUa7MCXhbgOe0dd1Oyltl+DmC
	 sCrl7Wtzi40Mo19JB1IAgtVomVJZMmIFiQKuFN0WvDwLyInSNSkfQWF3PCkl4i8WS6Zuq
	 Ulqb8u/00weI91cgdDOf38fvtv6Semov7DwBc+iGxqF5l+xVbjYLzjFBVdU8jrWgP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pP4Je//AV4OK+s0GbiQr3Z7jxaRUL4EWKs1eL1VaWbk=;
	b=BVielgYVZ513BN/1u15VnlmaLqSCiTIwg7/fiwwqPmw8tx7iV7VeLTq48xVzY3+a6KsP
	 jbVK+aRKYQPh8r1X5OtOopArwkX/I0bcEpa4b9eQV3rQzzDcTVCWrIgfIAxjS94c3t2rx
	 s2dPXrWm2rEmoVVdZtcHOWQtk0UDmt2MV9K0qDQ4EQQNr3/bIsBY7broAqLYb0CMacWn8
	 cBLdbH5EAuwnBGBc00KF5AMSn2TFOpQ5vck8TlSUjTjLv8kSI9E5tv45eoiTBrhRGwV3x
	 tR17YGN9WDJzZWCZlYDNbEt7KjkwoMfQ78fVNvJ1RLT3iAH8hmjCle2xg3K86TKc6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eaq2kXhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3723606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eaq2kXhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6403B1F00936;
	Thu, 10 Dec 2026 02:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868009;
	bh=pP4Je//AV4OK+s0GbiQr3Z7jxaRUL4EWKs1eL1VaWbk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Eaq2kXhnCOHfq6nuvd+Y1VsTIRsQ5iWmPmCc1Xs5tZh4lbLHAUGy/NAibb8SaAwHC
	 BfYz2oTQw+CwREK3Qsff38KEynbjZHgYoykZlLn62aLzFhEx1GMDCV4NVWZuKRRGRe
	 WciSr+5wwtk80dowMqmO18Abf668KSCtadOK1lu+wR6Hw++nnYQp+NdXdpjZM14Zk9
	 BL7O9NVaLvsg3dEspN9vXufjv8vP9QYwPmcKpsL0gSdnW4beYXF2338/gSpQeTqbKh
	 uyCE5GKdRvS3SMWdTyBHqW3PzhfCEkG9LVqoq2+uYnxj60Zaja7k+q6hHDd2kRM3Z3
	 iIutAdLhvgc8w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AB9380AA52;
	Thu, 10 Dec 2026 02:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tipc: fix memory leak on error path in
 tipc_mcast_xmit()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686800790.2759726.8405249024489167071.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:07 +0000
References: <20261207031024.18775-1-tung.quang.nguyen@est.tech>
In-Reply-To: <20261207031024.18775-1-tung.quang.nguyen@est.tech>
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com,
 haoxiang_li2024@163.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 10:10:16 +0700 you wrote:
> If tipc_mcast_send_sync() fails to send a SYN message,
> tipc_mcast_xmit() returns without freeing the SKBs in the
> local queue.
> 
> This issue was found through code inspection.
> 
> Fix this by freeing the local queue before returning from
> tipc_mcast_xmit().
> 
> [...]

Here is the summary with links:
  - [net,v2] tipc: fix memory leak on error path in tipc_mcast_xmit()
    https://git.kernel.org/netdev/net/c/79356be1f0a4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


