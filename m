Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528408;
	b=yto2IU23Hwa0lO5pnu3gvFvIu71F/5nGtX/pOhLo1+CPD1UVCnpWpt7rJX5q8d7vk3wZ
	 F07UY6Y1Wv5k5d0Ce7DVzLre+m/ZWDBbvzkJulFvd9pi5y1P9yJLkSkJyao8TL8dgJSxm
	 ZkoC7fbFUQbF65EO5Lhsdkq6dp1LGO+J81n0046ZW1UqP5IfQT9EcK7jrmUDxPvxW8hqw
	 3dzfaWUbMq7xloR64nP39M0IZ/ysFVEd2zFAcMTuFncGxaIgh/Zx3P0yHAh2WSnVXfKVm
	 +0Exontkl/pQnDpwJPPZHNLUfa68+AWs7MbE0y7OEzr0j2QnrQpxqmISO+0wsxnHfuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0HIvrzwQcKnyUpaIuDSRivj4eUJSnhrtsLeigIe/wKU=;
	b=mpFn4WnV3Es7gwtv4iXJ4P/IuwA5llu3uyTrGuCvZqm7F1V84ohqpbrMcUX/2VZeQ3DW
	 qBMYqGYrjC1fwuhxCakg/clxCvWCf4P4D8N+YDLpzP2Suq5WDghXbXdJKI3GGKalCV/W8
	 yUkIoOpC8OOIzHOxa2G+LmIM02bP6QxhHZTtJPgZmtGe4YxY/zeaRDQYRNUqQ6hE03/Oq
	 U9YbMP3T/4pWXhWADlEmNID8je7e6qoqxgpYJ7SS0+GiMcBPLY/NakDB8UdxR4Fz/vUlK
	 Mh+t5y1glTgogJRc6eE9L47ho6liEQLRMJy/VHCazEf+B1eaTV/2NB6oLlF2186XOsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyUDSAgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57308606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 03:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyUDSAgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDBB71F0092B;
	Sun,  6 Dec 2026 03:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796528407;
	bh=0HIvrzwQcKnyUpaIuDSRivj4eUJSnhrtsLeigIe/wKU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RyUDSAgSZUKmFaSG9DhGbqx0Cxy5SkARsmCNs6xSUn3YqKEWUHrDVjnQ0XM8cYDhd
	 2Pp55MXv3l5auKlwtMVoysTKktq9OOjLhAptuCRPAMQg0A42I6iVqghdQOlPEOHaBz
	 Kidl6zcUX0Eg5XeKt9AlU9CWm9+7RGpr4stbZ8UYhnXjT+U+i5P6IQ/Bv1ieomyQBB
	 ApGtlFTfUVHIPvfhvq9VK7EA3vbGJH/l3yREinLXKpU5mw/kyACWLSrhj1Dh+6PtE5
	 x9LUrckrBlbJW0b0Yke9lJdQ11th6XwHCo3E4R8AB+3fMnoHXJsea2Jam7F7jVxacs
	 zjXEFZ/5iF4fw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D413808236;
	Sun,  6 Dec 2026 03:40:07 +0000 (UTC)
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
Subject: Re: [PATCH v2 net 0/8] tcp: Misc fixes for tcp_v[46]_err() and
 tcp_v[46]_rcv().
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652840665.2468365.15015923611009758955.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 03:40:06 +0000
References: <20261128080700.3828378-1-kuniyu@google.com>
In-Reply-To: <20261128080700.3828378-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 28 Nov 2026 08:06:12 +0000 you wrote:
> A packetdrill-equipped LLM found a bunch of bugs with repro.
> 
> This is the first series fixing bugs in tcp_v4_err(),
> tcp_v6_err(), tcp_v4_rcv(), and tcp_v6_rcv().
> 
> Patches 1-5, 7, and 8 are fixes, and Patch 6 is a selftest
> for the bugs fixed by Patches 1-5.
> 
> [...]

Here is the summary with links:
  - [v2,net,1/8] tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
    https://git.kernel.org/netdev/net/c/9fdd3fac63fb
  - [v2,net,2/8] tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
    https://git.kernel.org/netdev/net/c/817b41f5ebaf
  - [v2,net,3/8] tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().
    https://git.kernel.org/netdev/net/c/d988860c9329
  - [v2,net,4/8] tcp: Fix reqsk abort condition on ICMP errors.
    https://git.kernel.org/netdev/net/c/ad7facefcdf1
  - [v2,net,5/8] tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
    https://git.kernel.org/netdev/net/c/a5da643d2a8a
  - [v2,net,6/8] selftest: net: packetdrill: Add ICMP and ICMPv6 tests.
    (no matching commit)
  - [v2,net,7/8] tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
    https://git.kernel.org/netdev/net/c/5e5ef708e7ca
  - [v2,net,8/8] tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
    https://git.kernel.org/netdev/net/c/1c634da101e3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


