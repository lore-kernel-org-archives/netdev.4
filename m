Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981608;
	b=nWKmFNV+cNpSbMTNL3ZIs0Rz4XDY1v7A17rd7rEqmIcCNBhtlhWOktDgMlc3GJxdjqT4
	 9oc1ZFYA7+BQXe2OUTPWDEcKi5ihmB2JXJ7SaQ0npwf/2bfkHRirRlW4KKvM8JZNSoz0Q
	 PRFgRetZMVbHii5x+bRDgXsZcEjKrFxSVfULU72GkGTnRsXIF2FmWV80AqaFc/m2PTv2j
	 91pMj4F4g7TETI1VRK+Z/FMQJbXGwSEd8a1cWlyCkZ6Xe20u8KnzkRCRvr+J/mkeYLilm
	 mCbyquuoDbxfOXdN/Rhb/dtPpKJ97ZvKF6G9HQMId4sB4r2ni0sxFnrbMFvh8NezHgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OjwXKeVSa0OzNsMwZOFNeh2XUvSlSoQOUkVsGuK4pCk=;
	b=G9gByld44GYFrQZtP7qXTHo7K6MnvFPms8avxcoBTBN+phu9cyvV6N9l5NPg5B85NCRL
	 emiKoYva/xu9u0GHvJO5HYpTeYMaVcVtb6seg2xTqDKSZBTc7Xl9sz3yG0N0qqJt5gQpz
	 nMW9EktN6uWPUbm83HHBtPXiFnaNVpRy73V0F+U+i7mwIsibWotKeVthRU01qM9skZPL7
	 4/wG956rmMO7iu3DX3gy2Sc7Q5h7y0vStp/vuc5yi4K8HJUjP6VF0g3AnVbXvyNKMHb0k
	 CZQesVaI/88mLPFVCoBs8Yd4LwdM+WhCzV59Lz9b3I2eR5nJ24l9Vj/OfxNbDKyAx1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eihAm8MJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE52B606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eihAm8MJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF5A1F000DA;
	Tue, 22 Dec 2026 23:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981608;
	bh=OjwXKeVSa0OzNsMwZOFNeh2XUvSlSoQOUkVsGuK4pCk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eihAm8MJW01qp0aGvK9gORvd6b2lvfNQs2/SisVxi1j9a7OAt7NzcIJgcIXYmYkTY
	 ilEHzKm1LJcNEgTClxfAGmmuLyHQIMCFOxobeG/DPUA8wR0QJQznvHCNar3X40q/fs
	 JwytLMkudqrSpSg/KLgZ9gOzCwzyZxUtQVB+YhFe+DUgqu0tIouaNHFIRiWiwZPeND
	 rZimbRb/rV8KM3wGyXfi7evpRC15wyLh2SdtUqvfSH4ceNnXlzCiPwXHw4RoavyDy7
	 vQoI2aARsy1rexjK+lgA8DUQJodnarqLH/3CJQfHnBUi+m98VsffshkTqhVr+5M20v
	 XWvgBzCtSAmow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB583808236;
	Tue, 22 Dec 2026 23:20:08 +0000 (UTC)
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
Subject: Re: [PATCH v2 net] tcp: do not WARN on MSG_PEEK with a huge
 SO_PEEK_OFF
 value
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798160725.1339459.11526588836211228592.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:07 +0000
References: <20261218103653.1015874-1-edumazet@kernel.org>
In-Reply-To: <20261218103653.1015874-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org, manas@hacktron.ai

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:36:53 +0100 you wrote:
> sk_set_peek_off() accepts any int, and tcp_recvmsg_locked() computes
> 
> 	peek_seq = tp->copied_seq + peek_offset;
> 
> When the skb at the head of the receive queue has been partially
> consumed, tp->copied_seq is after TCP_SKB_CB(skb)->seq. With
> sk_peek_off set to INT_MAX, peek_seq can then be 2^31 or more
> ahead of TCP_SKB_CB(skb)->seq, and before(*seq, TCP_SKB_CB(skb)->seq)
> is true. An unprivileged user can thus trigger the
> "TCP recvmsg seq # bug" WARN() [1]:
> 
> [...]

Here is the summary with links:
  - [v2,net] tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value
    https://git.kernel.org/netdev/net/c/dc1d97f4255b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


