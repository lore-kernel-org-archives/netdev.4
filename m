Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136813;
	b=QEGbtYYfXGtWvZoBWjHl4SGOuBKbVaPG+7jswp07rYCYrhdsOIp1XwYM7AwjyKlMDbY4
	 R33ba6KnUV4W5jMOQMp1Pis1aJNJoNv3aYK/8PSNwFKe0k5zzgekRXXa2XJuxQ6wAYQ53
	 qpX/M2RfuCVC2uvYrp1VUwGeOpCCnoOY2uOstR0OAR4t00TJlJelSptQfvMKlXXZE9kFM
	 88MRFoxWmOW6P4+4Doy4H4ISpHV82I4Uus00wSglzgvPjTHLzuxIfdd9e4Oa/85aR+qCv
	 cPlSBTXS8gmXUVFNkInIzK7P5f3uRHWXKQohuQFRnRHdU/jpplD/qYgkpFK+o98TK8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=c3pX2EIylgd+FkCBQfUGJVCXa+jxKrFZSO+D6XlkSZQ=;
	b=00rVeYR5TgKAyQ11ac2u95i8CVemy9Hb1fRYQin/lEywA9A+moctLynJ2Yn8UtvzR1tY
	 M++wyGWNG1uYiMaa54fMfL5cVbjP9zQaAsEb+6lwZWEolEjTYP7ELBPediC6uam7LjP7k
	 UL47C/OCjX2KDWCep9nHaCnHMVsMTOYVbLGkktfyMOt3KC8+BcNa9YNUPnH3t4cSXJdsU
	 ElSqq5QPJ2IqI/xil6dWXO4UnAkf2aj6s9SjT2QN7DVVr5IDRAGkcpW8aA5B81SCvHNh9
	 pSFJiUBGFYMuv1rS8o8yN/dfF/Wu3GZm7/YpaNZj1Ad+UM99wL6nsAm3eKxNJNEyhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qv7JBpHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B4E606A69F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qv7JBpHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2660F1F01563;
	Sun, 13 Dec 2026 04:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136813;
	bh=c3pX2EIylgd+FkCBQfUGJVCXa+jxKrFZSO+D6XlkSZQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qv7JBpHEHPFNSARp10MwnkUGeMgr5oalLhtKh8J3S3XJLi+2TjIID3Y3mATzNm3cj
	 FfLHDsz6xXnvpMjBG17/twecQymaBLJ3AyoYzzD5DNNLhtW7kgLQ7+6tgjJFRiSQCf
	 k/3PD8wNb82WlEghDw0zlxbGbUNqY5de/AJWrf7j5Q5Y9SMdqaQmHVdwP3/5nsLt6w
	 YFF6a/ndlpA4H++CfTW63+NgZ0yNI2ihhhAzHf29+uM1xlH3tz4OL6COVZis+P1nsh
	 /vg+tfkiRPpN7NpOIiMxYwVSkMbTwC8st0oXxncwttiPvZQwm+7TqCAov4gMvIFVcq
	 zy87lme7xIkow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CADA3808236;
	Sun, 13 Dec 2026 04:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net/sched: Retire ipt ematch
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681164.1630761.16144629661232408106.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:11 +0000
References: <20261209201948.82200-1-stephen@networkplumber.org>
In-Reply-To: <20261209201948.82200-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 horms@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, eyal.birger@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 12:18:41 -0800 you wrote:
> Found while cleaning up stale xtables support in iproute2: the ipt
> ematch has not worked in two years, and nothing in tdc exercises it.
> 
> Since iptables v1.8.11, xtables_free_opts() frees xt_params->opts
> unconditionally. iproute2 points that at a static array, so tc aborts
> in free() before sending a single netlink message:
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net/sched: Retire ipt ematch
    https://git.kernel.org/netdev/net-next/c/21dbfabb01c4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


