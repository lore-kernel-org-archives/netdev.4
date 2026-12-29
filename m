Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579812;
	b=EmDJuvtGtrUUTLBHcgQgXC5RJPIqqtFD33yKzDzlPb9X16EvyXm/IqDCL+y3BDDpe63/
	 z7eYfBRnQp68F91OnGx96ADJajU/QH1NYrMBeNl7/i+KVA87RSQKTy0LJyZUvq2cnbXAE
	 0obJV3Um8UARKdP5L3+vCjQDqxwWFmYNiLvGHmdD8frBRRnxKWzYz64rcGVHM6Aeciece
	 9pFZolxqA93S5H4rUaceocx6TAtZixTUVP1q0gTXT84j/rFINZtKDrzPxFq09nbY3/mEt
	 ZUiGvwpANIBIa21wCP7SExwGLlLSQjvR/OisoP7Dl4o3xSloB9xJWhs72AleAcliMXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aJI7qxul5QSO0Dv32LCDdjFzqGe0xSF3d+CQwhLJ0rs=;
	b=TxQr6rY8HlX0/4z8LvCEInQmlxHEoePEB5+aqs2+dGj5extRs+H/RrfS0fdvXL2Z/i3c
	 wz8XQoPJBDnpvKwBeATb4Pyn0F21t4kSGmMhn8bSxre1JSIBLRvXWlROqGo9UK1FgYcR/
	 KOrL6OcV6QNSRqJHoESdcPJa2WQZdG6jcTnsNGuF3K57wJDObvQyEWpJQ/fmU4TjKYlYn
	 r6gzlBmW9mKsXaAKfwReYftJWh1EO1a4VTU6viVMzsD2lpW3LOX1VM6PsuxwQxpxh4Yio
	 koa3cRfVo/nI7LjMeMv1iuNgWL4QS/WjH+83XTAEbXR1gRkrhEhNG/m5czeRe6yyEUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nasrlLl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A3F606A68D
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nasrlLl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 479731F000DA;
	Tue, 29 Dec 2026 21:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579812;
	bh=aJI7qxul5QSO0Dv32LCDdjFzqGe0xSF3d+CQwhLJ0rs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nasrlLl7ru7GzFxCLPpr1XTMkyuwdD1Qo7ThfYmOd4UhwZ3d+cXPgmLgq0IXa6haH
	 WCNctoNizNOstnWLPPHJTrbnF/ZTgrEZudk3oEyd4Jovy0338E1qVyMFHQ6VLHyXJf
	 wd1m+HZG8lNC6ex974JdkDFUvStxpaouDEN2ho9awpjS9Wu6GtFZoDhT/wUjdoAMFn
	 vIL+oPIRghhqmzaEQjl9am1vmyBOTjYT3J7IuF0wfp7IcpneWp0G5CcuzrXfyYh6YL
	 UPR/1YZdn27b3ntN+5T15H1HxHMf9XoOmUwZsCdadH913nXdP1SmCYz1P+ZxOh4j3g
	 503yvmnpxRshA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CD96380820F;
	Tue, 29 Dec 2026 21:30:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mctp: unshare shared skbs in packet type handler
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857981078.3068366.7640864206307581776.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 21:30:10 +0000
References: <20261218194159.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261218194159.45-1-ndokutovich@gmail.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 22:41:59 +0300 you wrote:
> mctp_pkttype_receive() walks the skb and passes it to mctp_dst_input(),
> which pulls the MCTP header and may queue the skb to an AF_MCTP socket.
> When another packet type handler is registered for the same frame, for
> example an AF_PACKET socket bound to the device for ETH_P_MCTP,
> __netif_receive_skb_core() calls the MCTP handler with a shared skb.
> 
> mctp_dst_input() then queues that skb and __sock_queue_rcv_skb() sets
> skb->dev = NULL. When control returns to __netif_receive_skb_core(), the
> skb->dev != orig_dev branch dereferences skb->dev->ptype_specific and
> crashes:
> 
> [...]

Here is the summary with links:
  - [net] net: mctp: unshare shared skbs in packet type handler
    https://git.kernel.org/netdev/net/c/a3c61c741c6a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


