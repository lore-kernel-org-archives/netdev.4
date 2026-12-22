Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979207;
	b=MLdHVcDjnwgZjYZIDnU0/aq78t2LGu/EpCTgJAyZgLnc4/H2p0DeuDd1T9yJF1K3NR1d
	 +eCvo8HjHlTX7SK0qCVQwtNicT00pf4ZhUjMFMUCOqoJrJ7ev8LmcuN8OW/Gbqkyo0hgd
	 pWJPtcf+rJEkvHY+JEaSv40yYTYa0jdRFNSW+JM90fR4xG/Y9ERiaoPLtqT0uZ7HmnMex
	 ZEYuQ+WSDdVGwgeIblO6o+NKJgFYK75vMvniOvzhVZro4o4o1zF+NGcQcIzIoCHxlGl0L
	 Tnu1Oj4+muVI1QC0QO08NLotm6HuluYtFdP+Kh4GyekNLqDsyjiAPq3SYDm3SMW+fmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4Z2o6Dp99NWdaEuObebsiGLZd6Q2zgoN56iWcQIkIPg=;
	b=maTzNrjK2RXDNib/5E2DWwUUEftem+Us2PVwmldcYdDGPfSMwNdVD2iHVltUk6h51YrZ
	 17tdEUnZAPLpD8bvSIu3E3xdgQBH56NSQ8bfLWFvUpie+E5xmzAiyxW7Vazvn4IBkOLTd
	 lTZC/JfRUPgxNoosi/BSzOA3blc62nQG0P8VXujt6YZ/mjdkpf+bLgPu6m++l5PwwGCdh
	 37rTB6illSUshxILVSuXxBg/2EzP+rIg2HcxkFkWeq8iOmLzshCQ4AwT2dbcZAvK8WDe7
	 NoB/bYysaCkLnq8okIQjgNldgLvUpnMVdvcHpMNP0oNOUO5v709fWjD7TkK0kyQXOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgtM6CFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF01606A33B;
	Tue, 22 Dec 2026 22:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgtM6CFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4061F000DA;
	Tue, 22 Dec 2026 22:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979207;
	bh=4Z2o6Dp99NWdaEuObebsiGLZd6Q2zgoN56iWcQIkIPg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EgtM6CFPLONEcUkS78cHwqrSgOXiYZd5OclLlxmminHCzaqOcBTNLp8yqTON3CIVH
	 c/RDYd78oBmitCLbQh56B7BkPPXe0Wc/Zgyr9ac4H9e4FxQXl4KMH8NOTv0VUuCSML
	 asoYhMPBYrmvq4RDuu6DwKc5BWcXRkknawNkKe95LZPxrFc7YPqaiAdoUByT92C9vg
	 Ri7K72BGmqMbXz8te/vXsnwWE1jKhASjxIkysCAFjgvBcKarChIraagPe17HuHiJz/
	 /hV7vL+YCV4iBhMeBSYqF8GzmKnraJUfqjknB7NsXwUkH3wO+uYRV8JlPRGU6wJ30M
	 7GJ1eVrFXqcmw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA913808236;
	Tue, 22 Dec 2026 22:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] pfkey: fix kernel stack leak in pfkey_migrate()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797920599.1323545.13252342362740383099.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:40:05 +0000
References: <20261217002257.1526923-1-kuba@kernel.org>
In-Reply-To: <20261217002257.1526923-1-kuba@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 bsdhenrymartin@gmail.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, willemb@google.com,
 shinta.sugimoto@ericsson.com, nakam@linux-ipv6.org, yoshfuji@linux-ipv6.org,
 arno@natisbad.org, ipsec@lists.linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 16:22:57 -0800 you wrote:
> pfkey_migrate() fills the on-stack m[] and k from PF_KEY sockaddrs.
> For AF_INET pfkey_sockaddr_extract() writes only the first 4 bytes of
> each 16-byte xfrm_address_t, leaving the rest as stack garbage, while
> xfrm_migrate() passes the addresses on whole. They reach user space
> in the XFRM_MSG_MIGRATE multicast to XFRMNLGRP_MIGRATE listeners (the
> kmaddress and every m[] entry), and in GETSA and GETPOLICY dumps of
> the migrated SA and policy template.
> 
> [...]

Here is the summary with links:
  - [net,v2] pfkey: fix kernel stack leak in pfkey_migrate()
    https://git.kernel.org/netdev/net/c/ae2e00d8debd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


