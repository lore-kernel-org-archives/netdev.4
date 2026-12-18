Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637809;
	b=TXIMmfrOko2mzbYsfsJPMPxSKhykWPWq5FAu7eJrPNse+yTcRMNSlNTItIP7e8ODGzs9
	 7I/T2VHvtSW6mu1t4SOgG6YpzAu9y31IA6efa0SKcytCA7DtUXelkn9WNpHft/LoYa6sc
	 V1ytYlswDQC9T0QzvWRg0dUdTZzHYwT8mYS2JBIPjS5y3XX2PI2Ia1ONVPXQZycro+kg5
	 zAt8tiO9DajUVCbT8h9gV0dRSpfbSFPJO667308IXd6w0WaF5S6RznvKpS9GVBRvLgIWz
	 CW0MxccirRL6DqRrAe16fO7/jQpjnR47gWWt+cGqcr3ltOFkHPxMFDwR7wL47WXJE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=abo+oZ4RmYlYDY1Xt2p/OEmq6Jh6kZoFWMF0SBENb28=;
	b=AzwtyBCTr3kKwW8rokh8eXEJCknS1M16rgmk+wvgJHxVbEY3fA58GXN0yOiAZboKE6sN
	 vYR/nQrgJ3kTsSIqEG3fzHB2G13uDyZDi5+bmfAG1fa0Ab3ffBZ6oLvZk7vQf+4WxlByz
	 OJZH9hi/CCXVGIXu/KtoZeUlBM8A6KdW7V3oTSJVVj/eyzhVdaqGnUFC6ugeHoT1F011i
	 09RgiM6PExJAIKCwkXsVng6CXzoimGkpL0DzSPBTYfpBv/yDBHWyXDJxIKchqkHIe4PEX
	 yj/ldzjhLNqLTBkFshD1ycD45FDKUQM2n5LO/s/kdiEq7QKCmZgXOqURDTcqKZT8Rsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6AA4J1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A18B606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6AA4J1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68BB1F000DC;
	Fri, 18 Dec 2026 23:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637808;
	bh=abo+oZ4RmYlYDY1Xt2p/OEmq6Jh6kZoFWMF0SBENb28=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=E6AA4J1OEpj7G/9bNFpOdAblSr7N7hrQEqOUGMgGAUXwU68U2FvgcpgqDY8JrsL3a
	 An2mMNmBcIZxgAbGf30TDQsezr6dLa4eykmh82CjKrN2OSGGWMXENLBLKRjb0lQSeO
	 uCbz4rfWyiVfiU9BX5/ITH6Lms2Qf/YIQUyTNazisKmvVBrzz9VFH5J/QiRj628MWt
	 oON0zO83NkVAgrKV0JRtGNGgsif7t/lhpIy9DgH7wz6nLMpL6276guWf4DWrFLYSX6
	 XYkx/8DWXt1RB+vheZIAG55e9bMLZppfERIG3x4wH4IVOgzow0HF+dSMA7gdZMOFI/
	 DB+Cly28iWiNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACA9939301A8;
	Fri, 18 Dec 2026 23:50:08 +0000 (UTC)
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
Subject: Re: [PATCH v2 net] tcp: make tcp_tso_segs() honor sk_gso_max_size
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763780724.2040960.15807279546502993568.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:50:07 +0000
References: <20261216200128.604488-1-edumazet@kernel.org>
In-Reply-To: <20261216200128.604488-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org, manas@hacktron.ai

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 21:01:28 +0100 you wrote:
> TCP_SKB_CB(skb)->tcp_gso_segs is a 16bit field. This is fine as long
> as skbs in the write queue are not bigger than GSO_MAX_SIZE, which is
> 65535 * TCP_MIN_GSO_SIZE: Even if MSS shrinks to its minimal value
> after the skb was built, tcp_set_skb_tso_segs() can not compute
> more than 65535 segments.
> 
> tcp_sendmsg() honors this through tcp_xmit_size_goal(), and
> tcp_skb_shift() has an explicit check.
> 
> [...]

Here is the summary with links:
  - [v2,net] tcp: make tcp_tso_segs() honor sk_gso_max_size
    https://git.kernel.org/netdev/net/c/954533734323

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


