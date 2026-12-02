Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181018;
	b=WKgEwG4T05Rsjqu/48amzEfTH1wP0pb2qu0UmNwCr6lArkP/HVCuhGrX7i882Bqd6e48
	 aBmRJ6RB03N8GvHc4JZSTz2vKd97OwJC0KCEteeCr1VshyK3geknJUywJmozJw1RrnZSc
	 cRH3ukw3zk7ye9kBzbh9Bqx+rkksaaaDCXLE+IAS0hSvaMUz73BhzPwHVoFuOcRmYSO0S
	 NiEROYDcpYafUbO2p7wqymdpa/Vnh8TpKEcvr+16REAfZebv8HX5x8U+F9LdM4md5O0SN
	 MkGpmr6O5gVbEKFxwrjlMzO4WwIOZCdpoaxhfLQr/8a8h0f0sQ0NPYNDSv90/XmeCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Pu0xTD9p/0caj0PJBVlieg+11OOZVzQxbvg5CsvDmDM=;
	b=ZGyZ1rwORGU2aNDIoNwgwtm68hFTl7lGEGswlVX8ksCLVg5JKEsx51stW2jrvkpzqUhG
	 Hqb2DJBQoZ+Ccn9K8t8tELItsbZQgXo6/qlaTZt+gIWsLoBpMgxPn5yk0SYQ12zXsVo1v
	 c7V17WbEPHm80oP+ZrhO+1QTbne/GxNRvLnC2QQyX19yLFsxGz/yl940RskRBizvP8XL/
	 fVg1LWVrNvpSXo4/7U71aD+Td6mqPOmpOD3j/lY3fd7gBlC5ut4I7xN8C27TXurUwEI0x
	 raejVjX6IzbHQDTHi6D/HpypO64KTKCNZqvTzx6y7ri1ODc44rA2MvrE/6lfTBJPGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJD4TRI2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6124606A696
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJD4TRI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7F21F0089A;
	Wed,  2 Dec 2026 03:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181018;
	bh=Pu0xTD9p/0caj0PJBVlieg+11OOZVzQxbvg5CsvDmDM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oJD4TRI2dQs1L11utj0tTTq1IAp8S6mZMFMIkp1O04x6amaK59huYdgAHS6+Tlinn
	 5VrIEsyL3/2eThWLdUIPlk9Ogml3so1joZtY+xQ0dYuwqU4YBaZsB1lMomLrrUdvHo
	 iKJOTvYJRogOHEdm5c+xQh5dXMwg1+9DsCuwfTFnCiePoGtFNuZgyVq6NhkYyWuIjl
	 8uQtoAN2tOeNafaramFq26yBJYO4pVL1rGZjl+1TcYPNkCfn9aLf/NuyFTp8R2FMeg
	 X5U/bjFDVzSd7TZh85WzimMqhPpQ0+LuGdqyn8PKIuWZzXHrQCm/OyGmIawwF0WRBI
	 REam08MHTV1HQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71685380821E;
	Wed,  2 Dec 2026 03:10:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: dsa: motorcomm: Unregister the MDIO
 buses on
 teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618101699.1147029.2980537044389522516.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:16 +0000
References: <20261127070354.550198-1-mmyangfl@gmail.com>
In-Reply-To: <20261127070354.550198-1-mmyangfl@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 15:03:52 +0800 you wrote:
> .setup() can run again within one registration: removing another switch
> from the tree tears the whole tree down, and re-probing sets every
> member switch up again.
> 
> Since our MDIO buses are registered in .setup() and not released in
> .teardown(), the second registration then collides with the bus that is
> still registered (same name under the same parent) and fails in
> __mdiobus_register(), so the whole tree setup fails.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: dsa: motorcomm: Unregister the MDIO buses on teardown
    https://git.kernel.org/netdev/net-next/c/ade920327468

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


