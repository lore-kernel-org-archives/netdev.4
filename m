Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010615;
	b=ZFPgJmcttSOlmjblS2pQsqh8UK3KrRao7efUNjLgK5S98IKbu27+TjmBadqHaXetivFp
	 rP/a8doKeb6REH0lXSEZBrYaf4KzcKPwQgxrviQdjBh6w4NGrtR/y98JQ4XzFKu5A8p4M
	 rWLSQyS0ZFvsoqLu7THW9sjKN0uPQnO88IXN0pOLwlVSYR9ZsL/1iSsn/9C0eoGaOvTca
	 zgZy0sULoY8ylyKGTJysxU398fKFm/cSTWU347P2daC7M01fR9HPRPK+e9+UIsrf4kFsb
	 eIFXVw2yu/+GgYds9rPjCwYniA3VpzA3XMROwz+3tE6boAqYv33ueR0yIl52Xv68Cgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010615;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=akF57L+DTsHKGCEpbR3KoVT9KTTylXkbkytgYEjw6Cg=;
	b=swv3dXNltjAqlfwo15GwyUaqBsWIEoeUIP22/oWzewxMdnUdpkPQT4NJ76LdqNfKSKON
	 owNOOHtwfLphGbNWD2mw0q8wKpAwrUqsiDOiT2vtpPQc6VWcAcj/ikMGOktWPS7n+34rH
	 y2JZ0nG3mKq9kQDE6pZtLGRCGj5AbOsWEPVY5kgAhh92xjgKVW2KofmL5Dt9OUUMh7Clz
	 rR23FozTXFAH2mpVNic4O9ANvK5r+UYHVd6T1OoMyYGI9IvXsPAep8rkm27atb+0Z6B4F
	 +VXBHmnKXKEM2jv41nSXokLGnfBr3Hi0bS8V3kLlmUZHp7HzIKqydzNypdon5n6A1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz6ACsZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F36F606A335
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz6ACsZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4035E1F00933;
	Mon, 30 Nov 2026 03:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010615;
	bh=akF57L+DTsHKGCEpbR3KoVT9KTTylXkbkytgYEjw6Cg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cz6ACsZT+7NGE68iySJXD9oRLmCnmBYFSSWxcBnlGYlm479j4MwjthF4pFW+3oMR/
	 nj2vR/N4pPRnrxhb/lAmf0iCZ2HbXbWXf9rrsMF/VQvZA4ILaL3NHWbEeOoX6JlW+j
	 6qhMydzqufDonMFtS/k1vGwqPD2rYmESQx+K5Pt5wp0Psu2c7OigeecCwTgnEB04YP
	 umST+lKlWrSFMmbHBITBVxQWjVUJtAVlHorLshHbhvat57oJiRWuQgGp4VLYFkm1Pj
	 syPEWMXu2SZXfNDvD/Pvg2JlxSkgo9xhUP33yEKFS85Z3iAXOr+2zlZqPbNsJmNpzr
	 mM6T2FWN56ugw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3466C392EA7F;
	Mon, 30 Nov 2026 03:50:15 +0000 (UTC)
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
Subject: Re: [PATCH net] tipc: compute the rekeying delay without wrapping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601061374.3033121.3550565211547841134.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:13 +0000
References: <179552107131.1345245.11261172891282782083@gmail.com>
In-Reply-To: <179552107131.1345245.11261172891282782083@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, tuong.t.lien@dektech.com.au, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 22:32:16 +0900 you wrote:
> tipc_crypto_rekeying_sched() converts the rekeying interval, given in
> minutes, to milliseconds in 32 bits:
> 
> 	delay = (now) ? 0 : tx->rekeying_intv * 60 * 1000;
> 
> TIPC_NLA_NODE_REKEYING accepts any u32, so intervals of 71583 minutes
> and more wrap. An interval of 134217728 minutes gives a delay of 0. The
> TX rekeying work then requeues itself without delay, and while its new
> key waits for a peer to take it, each run goes straight back to the
> requeue: a kworker spins until the key is flushed or the interval is
> changed.
> 
> [...]

Here is the summary with links:
  - [net] tipc: compute the rekeying delay without wrapping
    https://git.kernel.org/netdev/net/c/e2fb9368a416

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


