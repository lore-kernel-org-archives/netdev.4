Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094014;
	b=ZpGZtA7bdw6AyPLYXIKh83akrwLuyPNAoaWav6du3otwskYjQug3QGgQe/4zxbJXr8R2
	 JU17+D1wP7sH409xoHGBYlbUvCfEWZruLwrFlNRjC8zXTYdWIeTErSb64yoK9rEBeWraQ
	 TZo65n5/ftYlpJwRKe+cDIS1bFwaQ2F86Iq/dP7yaopyCkZyiZ0G67g8np/ndqNFGwLKG
	 rpwI5rtrX1WHn8WS5wI6BfvDWVrO+yKRI+HhnoUa2DPdLgrFCjPmxTwEOVah0e5Rc3+WH
	 dCXZVqA6co7nfxZlSCahBpVTcuz+pzSGwAsiFyHIEZXCSJHnik2mJD430YlOIaeN5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hlP2JrfaSJP/a4x7dXqVrXAlwVEkiaG0kXJT2WmtuCo=;
	b=1rHGz+1dAwcPeHsLzMRtCdCf/np1im1jm8dwLoqq0NjyQhv7rujIduOPnxBJFyRw1jiJ
	 Rjz8SacPDfMB3V8zuqbiBLB1aiUQl/gwawprlpqguusHuKrBG6ETecFaMGs5e0IeMDAVc
	 94XVGAMnIYuc2EnBddEQjLwaQ8uxoVXhCzdTrr5PsHd791Yzho6jut0GscR1+0DFVHTtX
	 8wniaJczs8m6aoZu50w2Q6FE9iUyliS5Vv6yE7beFf64WGifCSyRD5YbM3sUmGFnk1jVy
	 zJdgNnTDaxU+UYVYNzA9SlsedXVVj7ODwGIl3hNf8ewPA1psiW0fJCr1/CZJPMBePeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PI8WoGsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AA8606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PI8WoGsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E54F1F000C1;
	Tue,  1 Dec 2026 03:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094014;
	bh=hlP2JrfaSJP/a4x7dXqVrXAlwVEkiaG0kXJT2WmtuCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PI8WoGsYVWxRATghK97MUEdAS8Ss3BaRkFKiHu1p8rXLrucmqTrrSkeIR6y34L5Vd
	 60ey5VtuvPxrSGrlC1JRyG+lNXV6LScCwv2kbK+60WtsBoXDJq6E1A5XXEU4UgI2be
	 gTKsQXJlQ0npwvn1HLeztSQFQdf21JAd6iuv2f4/stg0XVJYL1oRbSUIH8rFGbZhe/
	 3GvV1FbnWimnEPSQmYoive28vk4MOg2y9GlxiQR8ggMtejwlTKPTckKwjsgPbttyDk
	 dws5Y17Gqkg1KEtis9YCLXUlGr2pCHz912JEFj3cZ3d5yrYo126ssYU7yQNqzblDOS
	 zOk0zTKhRkEkw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3472138068C0;
	Tue,  1 Dec 2026 03:00:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/8] ibmveth: prepare the RX path for
 multi-queue
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609401274.4152033.13146714419047911908.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:12 +0000
References: <20261123075136.3278-1-mmc@linux.ibm.com>
In-Reply-To: <20261123075136.3278-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linuxppc-dev@lists.ozlabs.org, horms@kernel.org, davemarq@linux.ibm.com,
 haren@linux.ibm.com, ricklind@linux.ibm.com, bjking1@linux.ibm.com,
 shaik.abdulla1@ibm.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 23:51:28 -0800 you wrote:
> ibmveth receives on a single RX queue with one interrupt, so all of a
> virtual ethernet adapter's receive processing runs on one CPU. Power11
> firmware can give the adapter several RX queues, each with its own
> interrupt and buffers.
> 
> This series only reshapes the existing RX path: open/close, buffer
> pools, interrupts, replenish and poll now take a queue index.
> IBMVETH_MAX_RX_QUEUES stays 1, so every loop runs once. Same
> hypercalls, same ethtool behaviour, no new ABI. Multi-queue enable
> is a later series.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/8] ibmveth: Prepare MQ RX adapter data structures
    https://git.kernel.org/netdev/net-next/c/09a20f1c4a7d
  - [net-next,v2,2/8] ibmveth: Refactor RX resource allocation for MQ RX bring-up
    https://git.kernel.org/netdev/net-next/c/dc027baa849b
  - [net-next,v2,3/8] ibmveth: Refactor buffer pool management for per-queue MQ RX
    https://git.kernel.org/netdev/net-next/c/bd218d43efae
  - [net-next,v2,4/8] ibmveth: Refactor RX interrupt control for MQ RX queues
    https://git.kernel.org/netdev/net-next/c/f34a001a50d3
  - [net-next,v2,5/8] ibmveth: Refactor TX resource allocation in open/close paths
    https://git.kernel.org/netdev/net-next/c/ac67fa2a4408
  - [net-next,v2,6/8] ibmveth: Add RX queue register helpers for MQ
    https://git.kernel.org/netdev/net-next/c/010e77862814
  - [net-next,v2,7/8] ibmveth: Pass the RX queue index through replenish and poll
    https://git.kernel.org/netdev/net-next/c/a127b2b4bd38
  - [net-next,v2,8/8] ibmveth: Split RX poll into per-slot helpers for MQ
    https://git.kernel.org/netdev/net-next/c/ea25991402e7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


