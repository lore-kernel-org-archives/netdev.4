Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793631;
	b=NpeH9Zf5ICrXIjXrXSjjAr4udMWOsuQ1+j58VqiFWotDISq//RlxKyZl9YV4LKDPXl5v
	 ZrAebsu0fAWObrqC5NZMvTxEfI/Ha/dGgFLhLYggJA+gGrLRYtbL42PvY94dCfVlNfurt
	 ML0V7d+xaxd13TStMYp6mGAdg72AFNzluRIdNfVIlxJdyExCBpXARx3cWNk2flDJIGxBl
	 2ujKJoY4Y09CAbTnR9KY3hYTY37iemUBuY3OdFCY4QMkn1LxUZ3wxk+D6LMVCsxFG8RCz
	 Ihysw2uRHrCU0BjjEd0mob6XpsfT9D4/3Fz7kmBpV4840NMJ5Ig+Gab3moxf0Im1Vkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793631;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JeOyivvfl0L3OI3tSnyUYZWOk+51gfIJjPW57mZDULo=;
	b=hnFLkcuAGpDR5AH/xDTlUK89vFy1Bo5JG/c2UFuQERBf8mpZxquFsvsJJCYrtuCXxVUT
	 JTpcGOkQXnUnnYK0DnpFaKR9ejihk2gAKH1dnIfXQipWVn+QImDT4RZoS4vjgsVvL+lUu
	 xKGqdJPUa7kQQO0pSjgfdIEO1UalIvOpaUqbXIQ7CtGIp3ChUsXuAx5ZdukbCodrPaI80
	 lhjUCSMWEV+gaSmDn54tPw2X1fQxxmYOB4o4CHN66ileYc8KFMCH9p8MPkciIXCtrN34k
	 FVDz30WN7U+S4jIAKiZKIjpeL21jFIrkOTHobbjeKgZG/lrl2zUEw3+ZDMPK3+5JH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9nP1DO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4CE606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9nP1DO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634671F00936;
	Wed,  9 Dec 2026 05:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793631;
	bh=JeOyivvfl0L3OI3tSnyUYZWOk+51gfIJjPW57mZDULo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=l9nP1DO0WNgo9ikQbRdrH5BoCB0xOLnBg242ilsHuzj/J9oi1fT5ERaE7ir/rJTL9
	 /csdcstmqmoBIyUO7I8YOYTPl7YywHwLd+nBAYW7y+dRKOTtM5Tzs/D6CsxEnyuPc3
	 6dpeIdHUl0JVIw2uVBMrBrYMOCrEaml791zmJ5ljb43OFS3+YwQplliUbic7y4G3y9
	 ZFKKa9XrO9lXSotEEAsOs86Qf3C26ejr0Dbx3LNLnAYWB1E3sPNffZnMaNUb9c2Nh8
	 USC1etVMEr+yiBThBUBSHE9sRJFAPOmEXdm7KxUkPAgZ9t0PfGiROwUCyrQN6by3r6
	 2mYG6fXSXWkjg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BFA3808236;
	Wed,  9 Dec 2026 05:20:31 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tcp: rstreason: introduce
 SK_RST_REASON_TCP_LISTEN_OVERFLOW
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679362989.1636849.4184776644052474613.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:29 +0000
References: <20261204104437.47753-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261204104437.47753-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ncardwell@google.com, kuniyu@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 18:44:35 +0800 you wrote:
> In tcp_check_req(), the RST sent when the child socket can not be
> created (e.g. the accept queue is full) and the RST sent for a SYN in
> window both use SK_RST_REASON_INVALID_SYN, so the tcp_send_reset
> tracepoint can not tell them apart.
> 
> Add SK_RST_REASON_TCP_LISTEN_OVERFLOW for the former. It is only sent
> when net.ipv4.tcp_abort_on_overflow is set.
> 
> [...]

Here is the summary with links:
  - [net,v2] tcp: rstreason: introduce SK_RST_REASON_TCP_LISTEN_OVERFLOW
    https://git.kernel.org/netdev/net-next/c/cd6303c424ea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


