Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010623;
	b=S0+/SX7h/sJaM2OYO6+P0lHhjE8MJDN2Tz3R0rc9dixaO4aiZz1kzjn/YC3bt6hBn6fm
	 8UZYRje+V00lu5HYumvwClUlmp8HrB7kRN2QizWcFak8jODgrfpKH1hYF1Zhem9KGZO/b
	 AY8rZ9IjG7Igsi/GhEzec5sZPQVN1YXXeA2Ib9+nZ4/TL8aV2Vit6HwyFaHrYEEnZ5KhS
	 gUAROsELPvuWLfVolyrYFThN9Hmvb01fpZx5kj02F21RO1SYNus/VZGM6XjcsxoCGKZ8+
	 k0tjFT8UC7qYILek82/jCqwL0qTsunUJ4foLGxEDxslO0ils9+tZwVWj+cnbwV7QkpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010623;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BJdo1QvFHpXuj4u4f5j39nADaa4445ghOuxFDdZe4xA=;
	b=iTOyiXOxFHUjLyfdwqsGnpZrpRsMSPXULtY5J/H2sSy27qzWW8GPu6rfC+9r0rjllFHN
	 yu/1c6L+h+Jnf79tHq+UDeVJNU2DlCFFtSulTf05MfCqCZ1sPq0YX/+RrzX0p9ul/+Bon
	 FtEZg7m2iaabAq71woU69xe8RbJ4Xay49445qJ9SeykwDJfmjePWiKr0DHQP9B6CngCg7
	 Ck4C0pzvEixeW0d4IfBYvHuK+wgF1KGYukwJ8LUXiKbcoWp9pyNFhqUehjr4d36DkS/y5
	 QokwKN/PMC4lWnkd8H3ZhhcjYtx1znYP5+30GzYGqDS4OBtm7DYEJImS861gk2+ATFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4le0FBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624F0606A32F
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4le0FBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81331F00896;
	Mon, 30 Nov 2026 03:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010622;
	bh=BJdo1QvFHpXuj4u4f5j39nADaa4445ghOuxFDdZe4xA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=l4le0FBzfNUi0Wx4hm48Je12JUxW28VB7GVJ/4NtqMXMlQWJRgzYo9jHE5T6JOwbZ
	 tjHn2uC9Acf5w0DoMhHIhlHQ7FeKil2x14L+SoBnm0BlxczVz0g6CxpetzlR90wBzO
	 NChIxwB2xPHALggbWKk9ynzH5Hge1dVQZjvecoNGZKlFHDyqfniOtINKR1HbrLos2v
	 3IzYjrr7FRDfcIHwYyOAqDPaRIxt+KG3O9tKeZhQRsUvU8G7PxbZNTifwgziBsedcv
	 BDI9+d6C7F5yGBrobMYHHKQBNxTd6tCucuh6CiUH7B6hch1HqwvzNfnNRKtg/G+Kfm
	 9msevww/cuRSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE78E392EA7F;
	Mon, 30 Nov 2026 03:50:22 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: anycast: delete the anycast route under
 idev->lock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601062124.3033121.14543573845022036942.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:21 +0000
References: <179552107133.1345245.9532670970901182620@gmail.com>
In-Reply-To: <179552107133.1345245.9532670970901182620@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, kuniyu@google.com,
 jiayuan.chen@linux.dev, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 22:32:26 +0900 you wrote:
> IPV6_LEAVE_ANYCAST no longer holds RTNL, so a join of the same address
> can run between the two halves of its last leave. __ipv6_dev_ac_dec()
> unlinks the aca from idev->ac_list under idev->lock but deletes its
> anycast route only after dropping the lock. A join in that window finds
> no aca and creates a new one, and its ip6_ins_rt() fails with -EEXIST
> because the old route is still in the table. __ipv6_dev_ac_inc()
> ignores that error, the leave then deletes the old route, and the
> address stays joined without an anycast route in the local table.
> 
> [...]

Here is the summary with links:
  - [net] ipv6: anycast: delete the anycast route under idev->lock
    https://git.kernel.org/netdev/net/c/b5275fd42e75

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


