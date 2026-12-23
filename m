Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017011;
	b=lzb6xlMdL8U3OclDPJQyYpijTiUHWkW0DYMjN9kEKATSuXb9itSccaeDF/wZIg99Koqp
	 cLS5kfEfoH/k78T0lvIabKnxyPAYCu8fYrRgiwUeoTHSDcAIlQQdpcaG0zYztDyBo1AtY
	 DsjjCKjfxqLV08tcyhl77hY+IjG5sIzKdy6+jnzC2GxL9sgHiAVGVtkYRhAJF0kcWDlxS
	 ADhqV/k/ndhUFR3ciPBUpag7WFKRcP7soLV9S3XCqfEsC5yglAoZE+JYcK1YFwXAhvysd
	 JdD3ZxlJIDKQv6GUIvqlzVtC2V/DhfT0mzm8Som0esEPO4aeFhkECbr0Jx9/Pmt6Xeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ytCsYbxwBvfgcCps4K0wMNMiiiTn7+SlBVWjd5055a0=;
	b=VvbPjGgE3dEA0DhE1ey5BlzjsbRndOwgGlUyjAdMbG9PVQELJw5SzMgsDzB7sHYo0kP5
	 u8AUW/WzUiiHyzcyshyzCmroGK015QfrICB47WK6jJxxjsVd81kV1jDjfqCl1CRnjWMc4
	 wBgJyG1vfAbk7JUiW+AduyVqT7zTYKnhHwMAMbpRNQTFgXCjczMy452v9Ah1bOw+ETEEW
	 4QBVMkRPKzOZo/78bqCihALJ4mnY8nVBL28TT8RmhtuSBVE7blkHeyUX6SZmE8Qnz3OgX
	 85MTL+jTne1JXLf5gZiPBeAUzYgsp9Mt/1TLNvrHxiqZ+u5EhpJz1iQEfiGQrSQEiEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIjUYi4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB75606A31A;
	Wed, 23 Dec 2026 09:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIjUYi4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74071F000DC;
	Wed, 23 Dec 2026 09:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017010;
	bh=ytCsYbxwBvfgcCps4K0wMNMiiiTn7+SlBVWjd5055a0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lIjUYi4unrzKb9vg0cHKN48w47L1+4AMNos17K6/tqybTt3hAVYeySuWx6zKjPd3F
	 PFj/oGsaKeeI7vWsTShaR1wzVBB4AUIIkdbGcR+WWP3vR5RTOyrJxTM8agR/NlBfZM
	 Fl2id8LYcOh2C59vXf+VJKJNV+YXIcCUbI1KQK3jeyVhfioVrt1ZHA1/Sc5Vl6MSgd
	 hQAGFN8Rz7WPHPvh5dsmLJGn/HNwjtPt+THJLOY/e34MGiLa+g3miRpLElMD+4wmjV
	 3MCS5OgFOnmrMTJR/rlGqVu1/ZzAb1qDsg1xC9IaAjIYEtO3JKAoouuKi98jrVTiIu
	 2l3ZgfropOH0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACF1C3808236;
	Wed, 23 Dec 2026 09:10:10 +0000 (UTC)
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
Subject: Re: [PATCH ipsec v3] xfrm: iptfs: keep the sequence number's upper
 half
 for the mode input
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179801700924.1594347.12745861950715232502.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 09:10:09 +0000
References: <20261215232516.3878841-1-da@citrus-it.co.uk>
In-Reply-To: <20261215232516.3878841-1-da@citrus-it.co.uk>
To: Duncan Austin <da@citrus-it.co.uk>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev

Hello:

This patch was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Tue, 15 Dec 2026 23:25:16 +0000 you wrote:
> __esp_seq() builds the 64-bit ESP sequence number that IP-TFS's
> reorder window works with from XFRM_SKB_CB(skb)->seq.input.low and
> ->seq.input.hi. By the time IP-TFS's input runs, ->seq.input.hi no
> longer holds what xfrm_input() stored there: in skb->cb it overlaps
> XFRM_MODE_SKB_CB()'s ihl, tos, ttl and protocol, and xfrm_input() sets
> ->protocol to the ESP next header just before calling the mode input.
> 
> [...]

Here is the summary with links:
  - [v3] xfrm: iptfs: keep the sequence number's upper half for the mode input
    https://git.kernel.org/klassert/ipsec/c/40f7f1195869

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


