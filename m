Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314616;
	b=cfbkYISWvFtlCY0Q8qESUMEAtoUPPm/MedtGJF01PV9a/qt/LC41rD+Xl27a8BmTZlAB
	 bXJPSiWOOh9bbRWHWxthzzQC0oJZikKxveJPNZY09c1UjWrsxOmWbX8Gyu8zrzEaZ6lRZ
	 08SqqA7ZWsxNbVGJFeu1nGGYya8lXqdwNVdsiQ+6q12BlCEDDw4hBPMABiB5YBe5piopq
	 nkFVV2ahAozytIVxg+9dUh3/V78Ih5jXlGSCL/bHcegBEqehm8UKLrztYBWwm1Iq14+0U
	 Q6u3+8bvsQQZKWHqak8MzBy3E5MClCDCGihmsx0X3wRFdP0CZncmfO7RP86Yhyn+AvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7FpYZbD2TmbNdJ1PAf3g/5bmkeKJpTt9Kj0kmfq/w9s=;
	b=L5Nxg/qinTLz5/wfx5Q6jQRs7puxBD2UuN1yg4Dj6BMMxbmhuvUHlOoicb5TarP41EIP
	 hSv/BZirdsljKxvDKW6LtPFb3TKJ6BWde3tyJ6y9s65WE+x1go90gi37J8861Rscavv66
	 /sI7Dla7iro9alBXZx1xaejBkzpYnDor9arDwBSc0/NqiZ793riXzXU6r1HW/e6C2beKx
	 ljEDuUdsxR0eYymp1jWaYLJg3xuzjnwEbThNEEkgv/cXlACzDZAHucR++3zWe2+AxnlpU
	 313vFEgqRDV4Vr87NnqXamiFrWMJk9bvUakTzYvY7NfD3b2rtOI05Wz5TNhrW8QxDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gh2KsAmI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E42606A686
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gh2KsAmI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475AA1F000DA;
	Sat, 26 Dec 2026 19:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314616;
	bh=7FpYZbD2TmbNdJ1PAf3g/5bmkeKJpTt9Kj0kmfq/w9s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gh2KsAmIQEF0iu4vUySxQvVpyucQMjMXgXyRDYPSGxTW4+sR2Khsm6rRSIi3HCXzM
	 J+5yiogVkmoyVvv39E6AtHy2rZjOLdr2q7HfZTL3r+6u0JzvmCQk41J3YVjYexvWeh
	 MHM5G1GF0vs5xCI1RW25kC28lBye+fZffPb2IWOkFC8A+9Z1F0CNqiJ5Qw3GeYJ2pC
	 ItJa6GdqLIsKJbD3YiwXmv648zXeZHB2rXZk1VMo/7GCCdmW7eYRnPfFqcJw2uNIdb
	 jbnKhlijACDonYGx+Tk7Wz4phqiUcgje/0wBksYDfT0vPOv3R3swJvbv2FCZF8xgMd
	 hcPBqDzOYhcxA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CDEC39253DF;
	Sat, 26 Dec 2026 19:50:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ipv6: ip6mr: remove redundant SOCK_RCU_FREE in
 ip6mr_sk_init()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831461479.1012555.9866535535854425032.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:14 +0000
References: <20261224011540.1569653-1-pointerliu@126.com>
In-Reply-To: <20261224011540.1569653-1-pointerliu@126.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, tkhai@ya.ru, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 09:15:40 +0800 you wrote:
> Updates to sk->sk_flags via sock_set_flag() / sock_reset_flag() use
> non-atomic __set_bit() / __clear_bit() operations and must be serialized
> under lock_sock(sk).
> 
> Currently, ipv6_setsockopt() dispatches ip6_mroute_setsockopt(MRT6_INIT)
> before acquiring lock_sock(sk), and ip6mr_sk_init() calls
> sock_set_flag(sk, SOCK_RCU_FREE) under rtnl_lock() and mrt_lock without
> holding lock_sock(sk). Although raw_hash_sk() already sets SOCK_RCU_FREE
> at socket creation since commit 0daf07e527095 ("raw: convert raw sockets
> to RCU"), the unlocked __set_bit() in ip6mr_sk_init() still performs a
> non-atomic read-modify-write on sk->sk_flags. Concurrent setsockopt()
> calls that hold lock_sock(sk) (such as SO_TIMESTAMPNS, which sets
> SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP before calling net_enable_timestamp())
> can therefore have their newly set sk_flags bits overwritten, losing
> socket timestamp flags and leaving netstamp_needed_key imbalanced when
> __sk_destruct() later skips net_disable_timestamp().
> 
> [...]

Here is the summary with links:
  - [net,v2] ipv6: ip6mr: remove redundant SOCK_RCU_FREE in ip6mr_sk_init()
    https://git.kernel.org/netdev/net/c/0f45766ae468

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


