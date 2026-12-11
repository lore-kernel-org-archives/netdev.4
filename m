Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962821;
	b=qyKMAxTcPb0r1CY5DYXA++BMLWCWw6ONCyHAaj8XSvjE+pY+WykhKEuAkCbZl8o+KakH
	 D/0hI94E2vtiSkRcHqk10aTMBXmN1b5iXf3zhEQM3nSftuBIiC6EeCaAwUem9XV6KUO9L
	 HezRV+cnN0uNYw8Dbet8HIen4ONxcRxb+CHeYke0kRzPq6kWaId9WdMQe0l9VWBd9cesD
	 FKtugnKXobNv9CPbKTRxUX4rVWQXcrxaTg9BNtRMmeW4oHPCF/ChR1azxK7ZcWZZvBaJ7
	 E8w8Y7s7r8ncDkeprsNVyKaGvaNGZ/yjKSaOzfjXddstrMP4aWKkWBEBctUo7buTdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962821;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qit1l6A97fyZWFOT/bEGcQOnFhIaKPV7ilEXHD3PQZ4=;
	b=skVOPF+oLbpXxd0Bfyjt/0m0ZWSMtAw13pgKTrYY41UnKWXMYW5HsD4PZ+sDLChhK9w8
	 Qq1yV9vCV7CVOH30hteT5qYmJOxd4TdMVikqBXS7L6dPThpifzOboWzkTA8yqMsN9mvZR
	 UwXTMoIZkqsvp3AMx2vYnYBjZ+zrOk6/jk4MnrLHeZCQQLveM1Fl/ef8Puqu3niql+JUA
	 LDpIWyvFQcdx7kcpSv1PNR54bZXK/D3ZB8mqTPuw+r3nedq5Mnw7762hSfyF3HvB1ksYI
	 x5NM0HV0QP/4BCfM81X719zfc4WpplvrO6upmLlBF0ZnmrsFIyrTWVaGRiLaZSjLSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8RLp107;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9C5606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8RLp107
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EC51F00A06;
	Fri, 11 Dec 2026 04:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962821;
	bh=qit1l6A97fyZWFOT/bEGcQOnFhIaKPV7ilEXHD3PQZ4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=B8RLp1074IN17fgB5lltpDP5KYrP+yt7lZ2FgJkHcmyFuPIUsnTA6ovKjKTnQ3U/J
	 oJG6J/ZaCpWJbJ0leNIjz3Wz/YJCSNn4ddjS4rTdyHi382l3mwGeHzoQ21lprtmKj4
	 KaFXUKQUiqsNavcmn4Cbpbm7W4zq9OFg5p7PDDbP4VD2d6yVdP35+7h+LXfzBvFvt6
	 5/snSFt2ePZcs3EQKBccnE/DRif5ZFWvAbZhAcgx3waAo7GrptGRM2TGFfM3xIGDlU
	 tZVhGgQu+QWrG7TIbSVZHXMmwqS0Eeav3pkTTdEf+DbIUex+CK0ShNgZVW7Q/2GMDe
	 yAAyzua0CkE5A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9343803221;
	Fri, 11 Dec 2026 04:20:21 +0000 (UTC)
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
Subject: Re: [PATCH v1 net] tcp: Initialise sk->sk_user_frags with
 XA_FLAGS_LOCK_BH.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281965.4064330.6824660139333240018.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:19 +0000
References: <20261206003057.947812-1-kuniyu@google.com>
In-Reply-To: <20261206003057.947812-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 09:30:46 +0900 you wrote:
> tcp_xa_pool_refill() calls __xa_alloc() with GFP_KERNEL under
> xa_lock_bh(&sk->sk_user_frags), and the same applies to
> __xa_cmpxchg() in tcp_xa_pool_commit_locked().
> 
> When __xa_alloc() or __xa_cmpxchg() reaches __xas_nomem(),
> gfpflags_allow_blocking() returns true.
> 
> [...]

Here is the summary with links:
  - [v1,net] tcp: Initialise sk->sk_user_frags with XA_FLAGS_LOCK_BH.
    https://git.kernel.org/netdev/net-next/c/f46dd14ffd96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


