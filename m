Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136809;
	b=2fU8N3oe4xeFD8iyqVfVaIbCWTf2c9N/78gj/TkiOqioOt8RLdgTildcbVnbwPGiAPQx
	 hmtzvKyZpEYFxdAo+kmv/wH9+qqE1sJ6q0nGfDlAOlH27xiGMyErhbKC77VfbQ5F109+2
	 8dnbCzbk+KLfC/3aNNuPgRtPpWthh9fpJ5oijF2duNvgg02Tm2ernHgUfZkQcJW2ZE1qa
	 KTn6VD46rtpxEaCzX08yV75p320aR9u/077BIRH6y5yh7Xdrc6Om841j/9EXgcAbbmzY5
	 eZw4F8ZBlVT88jbkmPAm6/MDv9aurzzipBXB/VYrV097+QVwAr7t75GRwt4FTYmjuuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hVJMOjWOT8LP0tcMVvC1W9Y7hEC1H2HShW0HhhjngXI=;
	b=y5lvQ5q4/BaFEuB1eE2bdUTMi7Wgg99OQANRsHcDLULCJJez7F56wKENs4iLF4oU/vf2
	 soHPBn9Lac4WocF4zUvodafCGjpQCNC5mpPiId6ucgQo+rIqF41BN3EVTMuAPDsqGYydX
	 XeQtmavcV85juio0dOUfUyg5eZdNUNs0lCJzCisA/K/zKmuTCqfaUUx3B6tXm/FSpty8A
	 EseCe4vpgn+V9JKTLk4qON0o9C7YJ2NdT3oMUip2yC/9cxkbHtm0r3qWx346Ctcdig/Uk
	 J0+w6hEg49TMr6LdMoOQ4Dz4j9aEbh31yO34+TYeQIWapHuZdJP66F3v6UHpl0yLvkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAux1Z3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ABA606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAux1Z3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07961F01562;
	Sun, 13 Dec 2026 04:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136808;
	bh=hVJMOjWOT8LP0tcMVvC1W9Y7hEC1H2HShW0HhhjngXI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aAux1Z3hnTov1gY9BwOJTq2W4CSqRsLzfZf1Sj+R9wxXGanTZfw4HyyvadNs8rh+u
	 F+WPtjmrASc38WT+OmBsCtqfmXIOAiLkRB5IbKzj3GLARzW7GYu8PPn40lnrCC1tk8
	 PaSha1FIh9cZRUFyBderJ1NUEw1zyUvQ6QQMGlNRBbD8qvenH5+EqrpDSpGpcM+p/Z
	 SFsJgsN1S0X/yldf1rol4l+zBNWR1JeJHGPHRE4rJe3RzFCrr81PnEut5my9+EpFMX
	 8LcRxb8N9Tb1kADTcwhuXj+dfJdvO9Xps0wDRnFMc6nC7Q24ypCZIwJdLwysMdyt+i
	 3HegqbaSfJA4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B7E3808236;
	Sun, 13 Dec 2026 04:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mctp: i3c: fix deadlock on device removal
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713680740.1630761.9305439403284225086.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:07 +0000
References: <20261208075450.3594767-1-samagazaryan@google.com>
In-Reply-To: <20261208075450.3594767-1-samagazaryan@google.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Leo-Yang@quantatw.com, bvanassche@acm.org, netdev@vger.kernel.org,
 linux-i3c@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 07:54:50 +0000 you wrote:
> mctp_i3c_remove_device() takes mi->lock and then disables and frees the
> device's IBI. Both wait for an IBI handler that is already running:
> i3c_device_disable_ibi() waits for pending IBIs to be handled, and
> i3c_device_free_ibi() destroys the IBI workqueue. Since commit
> 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
> IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
> while one of its IBIs is being handled deadlocks:
> 
> [...]

Here is the summary with links:
  - [net] net: mctp: i3c: fix deadlock on device removal
    https://git.kernel.org/netdev/net-next/c/9e50f59f80d8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


