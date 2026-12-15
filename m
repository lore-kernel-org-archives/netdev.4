Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301217;
	b=g2h1Tupgu8PHkc9vNez2/XCLisb8vZj5+FblHVB3LnBRvO79z6+WN2wWYPiW2jqrwxqa
	 J8DhMhlgwrMwvU8xGQMzLhXmbH+jb6tIHmp4ZTU3YZeMNftRz50bJ6jjVANVtxpSYj1Si
	 NeuSp2K7H/4+Wy4K5iNfij9Pdv8HmFRUOHsAvOXFWrtO3b5qeX7GKoME7kw+B/zGP0vYj
	 XBU87+/Mh8iY+Lvmn7kyYHq24SlTjASVvsJ5F4CjEbcrs7R8jrN1cWNmzCFovyVQRlJ+J
	 6qp09f+NmaqBROD1+sV1S3l1OtelxuZA2C3dtygeeJ9pn1smdPF6XcicNyndDewOWMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PdC8ByW3GNMCB6D2aHNQ3vq7t0ntpNxQHzciBoUO7fs=;
	b=l6QjRGlOlAGKUcSgdERnXD+E1Za8wyd4QUPUawZ7+g3OHYogs0oJ9fR92XduUL9H5qFf
	 la6cfZT037ivmUTeArdokETjYRiQQTcD8C4XRKVqxy80FpNYlAvqZEDG8LEUeLgxH/o4m
	 QZjtzDR84EQmnDox6Tng/VIBzPvC7Dz5Vgf9a9TtyA4MsHnq6w3ztFOyklhMrRPtsAV5M
	 RJGhA4UkPJR9B+L57Hqr+0h31AWPu8f7X2GEKFwkEOT6hfFBnqOtsbnjogWbCQ2MrFwEX
	 AbUj7YUbb51R9SwLmwE0RUIla8iaFbJ9OzpncwcMtZrT9EUu7c1tU9UOj44pQ6CeoFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+c8Hin6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B95606A33E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+c8Hin6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625F91F01566;
	Tue, 15 Dec 2026 02:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301217;
	bh=PdC8ByW3GNMCB6D2aHNQ3vq7t0ntpNxQHzciBoUO7fs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y+c8Hin6qYbKhZU8Vq91aQwx7OTcf+w4/YFcmMOiORTIyQsUzHtLQ+oBMBHUHoyYC
	 hA7Mxqm9xRsV95qvnz7F0PLbr/Ewv86yYSf3R/aZg9CM17mzAOJ0NFBgenFt6BHwHK
	 ZjelSboDwl0J5v3QPLjREVdbNMSQer9ImA837rAPm913nEfzbwszuKmXznyUoKpt0S
	 V4COUvgeu8TrsLcMIR+yhbebzS8HT1391to3AnCh9nEY2OODxhw9mBI96RYdy2ZZyY
	 PGR3VDS1eyL4dG98EoOfEk/WtbZQMmDME8+paCXw5k9Esxd5CKLvpe29LqgQq+Ruo6
	 NhWSik6aiEmqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59DDF3805DAD;
	Tue, 15 Dec 2026 02:20:17 +0000 (UTC)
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
Subject: Re: [PATCH v2] bnxt_en: Re-arm the NQ after a netpoll poll
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730121590.3801267.7238794040043227554.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:15 +0000
References: <20261210014021.3601002-1-joe@dama.to>
In-Reply-To: <20261210014021.3601002-1-joe@dama.to>
To: Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 bjorn@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 17:40:19 -0800 you wrote:
> Since commit bde171e8b8ed ("bnxt_en: Acknowledge the NQ before
> completing NAPI"), a poll that consumes NQ entries writes the NQ
> doorbell without the arm bit, which disables the NQ interrupt.
> napi_complete_done() returns false under netpoll, so the NQ is not
> re-armed and nothing schedules the NAPI again, which can leave the NQ
> interrupt disabled.
> 
> [...]

Here is the summary with links:
  - [v2] bnxt_en: Re-arm the NQ after a netpoll poll
    https://git.kernel.org/netdev/net-next/c/36def00da54f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


