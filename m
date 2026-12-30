Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660806;
	b=hKoJYPIPb2bh8fdwEIPAfmJGZQWMZk3fKQymiGebuTKo2rbmm4BK5SuQuFB7fxBRM0jn
	 8+hZMUO/hvfWL2pjgo7ixmLSWqN8mvsd8onR7+Jzo7QiSLwF3aH6XfM3u514TTF3PUziS
	 XfzvXJ2JtUtrft3QaEqm6kXorD2YfxYJrzvZqsp8VYN5PjEsZehyUsxFoOqZrO+6qxl8r
	 w+mAOTmiSUX35LwMR+NqQaH60YAAHcmWSm4GSmR51YcQaLtMzCgtrty4WTFqs2Jyu+iGq
	 BYovReXlOwtwhkuVcgFucN9Vc+ant1mEOZ+4tBF72c6eiX4yvUHH9onGVpyqQ34gRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=z4NOrLxMwWrFNAw1ucVbvNii8apII23Lt6UP4O4CwII=;
	b=BYB9A3uwa27opyXe9oEN8hIpS5LSHvH43SzhCFaBAzYJJdrub6h/ryfhZlqHU/+IuqVx
	 hQEgFV27tXaksbaCJIcW5YM7BHwVREXnd85kb0i6mnSXA1D3Dnyps4gTTnssCHnVZXqnN
	 nUqY+dHiF9fZg4n67Ofk2EC2L5uPd0PhvI910oEZnPMp8oiS/y56A3XCjoMforUGeMq82
	 eWGYGVyshTwTXl9MDFcxuwMD/w7nIbedHSQDx3aiN4BhSmP0Q0MQKviy2GXag1sjUtMgu
	 8Nchzv1DTjVczdV5iCsXrVqrl90YbXIDyZsJEC8K423A87gRklKt8rjKbSgkjjora+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhQ4YJtO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A88606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhQ4YJtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6BD1F000DD;
	Wed, 30 Dec 2026 20:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660805;
	bh=z4NOrLxMwWrFNAw1ucVbvNii8apII23Lt6UP4O4CwII=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IhQ4YJtOkcsC9fk7VXIF81DS2g63//7lZm/7VhP3dUxUwujH97aqRYY0NnAAMujbP
	 95USTUtbRtX9ftizX5VeuJ92vEPMOMsClOhQXzOGs5BY1N3FabF7pl88E7duOEIOUS
	 JHdc5bhdMHdfjLhejvt0vhdTJ8A+sncSAk0nhYlC3/DQjR9kYettJH+amIGKPsveUU
	 BCIovkO/nIcMo2JxRHbe1e2sUOvU26pD165jmcUUz+pJLvWkt+UBt8bNqBhqtKFd0N
	 5A7mVtt+sPKtrjXM07/gE2xpV4rDpPxggJFGqoLjY5WjQZ1E2Le9nUiq4yIljwiqku
	 krm4kSTEranHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C53380820F;
	Wed, 30 Dec 2026 20:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: dst: keep old metrics alive after
 copy-on-write
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179866080428.3663152.1370650110400857007.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 20:00:04 +0000
References: <azGkU00Axj6qyexM@v4bel>
In-Reply-To: <azGkU00Axj6qyexM@v4bel>
To: Hyunwoo Kim <imv4bel@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, ralf@mandelbit.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 28 Dec 2026 08:50:43 +0900 you wrote:
> An IPv6 redirect exception can share metrics with its parent FIB route.
> A TCP send can load the metrics pointer before a Router Advertisement
> updates the exception's MTU. On this shared exception, the MTU update
> triggers copy-on-write, which drops the exception's reference to the old
> metrics. A subsequent Router Advertisement with a zero router lifetime
> removes the FIB route and purges the exception. The purge drops the
> exception's reference to the FIB route even if a socket still holds the
> dst. Once the last reference to the old metrics is dropped, the TCP send
> reads the MTU from freed memory.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: dst: keep old metrics alive after copy-on-write
    https://git.kernel.org/netdev/net/c/14fad56fae19

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


