Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698439;
	b=En4IgvxfrTvW4MhyccpPgRMEJeOk6zfh/DuBUQwnxoyY4iqgHWq6mJYZDWP9mx1nMk3l
	 CKwLSsHrfrb3z+PfURwkSh/9g1hBUVEhcooprjvYhPr/7H/D5rlY+ZAGicQM0g01Dio1q
	 mj0svwDStuw551TDvSt+TESLUQyV6OdaKpxWPJkta8vDVVE4Oye1mkszzUks6b6fpuBlG
	 C32UvyubqLNZ73077HScz8G/UQXNDGAWdtltxxZYfDhtvv0j5jKcDIFXTzARiWfy7xVWi
	 6qXCapLUMxGbhmpomOG8z72ajpTx9yhrcMOxMhZFWT0veq9qZ9YqzAEADIAKWp1uPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698439;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=oeQnaCLKHQDh7EUo3b+RXL3nnzCmt14pxO9fyEOyeTQ=;
	b=cZPT9MKx4Izh1ZHgQdUBaF30rXGnI6WOPy8am+dJ5LIkmj6ePgI0dLH+rBpbfmJEOgdp
	 vFu2ZD/BJxE6tjDyx+dL8dVQ+pKpj9nhmVHuXDeO0nI0SRDhtx1eWB/dRs3p+IQTmooU/
	 V/7RTM2HszfZN3trsxCiqCRsRrzcQjQeDdQu1n/untmcoaAqvv/8Zxxuzb4Tti5dufTiL
	 1ogcNepPnskUKxM1m7LX49MT+t9OkBgp79R3gFAEm+gJaL9eLIdri5Af7bXBybohQ/9BL
	 c9oyUl4/YNwNECJzreFULCTcZrX4L6bV0JN3xk3/RKrck/gkSIzK4Ftj4h/Z/v+3j2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjY+oFmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3FB606A334
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjY+oFmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F311F000D9;
	Sat, 19 Dec 2026 16:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698439;
	bh=oeQnaCLKHQDh7EUo3b+RXL3nnzCmt14pxO9fyEOyeTQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cjY+oFmRJIvCqwfss1S7S8PkAviIYAmOfiDDu6XRzODNvI6ne5BtylXwsmpSSgm10
	 a5+S/K8G+MnoULJojm+XEYMHif+1iB5V1RQVwsndiBugPN/QXWiifEb/3B52Plo6mQ
	 IHFb+AZoVH4ETNpt/OLU9qw789sy0+xx31dH0mZIqzweY3sDLuzFhJJHcmA/8LuAxz
	 yUjvmGq7IKn3EklBH4U6DzLnyAbBK08Gc43z76Ii0vfs25oFIgn15q2sp5N47IjrQE
	 6zTbvSEN0xWJrU5ipe0mN37UdWfLlcUNmgR1VReXgADvLGDD9g7+SN0RwBc25ubUE7
	 FwHob5GlJIGvg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E6039D0C2D;
	Sat, 19 Dec 2026 16:40:38 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769843749.2390732.14681682953573642463.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:37 +0000
References: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, opendmb@gmail.com, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 10:57:41 -0800 you wrote:
> This patch series adds support for passing the FCS up the networking
> stack which is a feature that the GENET controller has always had but we
> did not wire it up to NETIF_F_RXFCS.
> 
> To simplify the implementation, we mandate that the interface be
> administratively brought down in order to toggle the 'rx-fcs' ethtool
> feature bit. Doing this live would require draining the entire RX path.
> 
> [...]

Here is the summary with links:
  - [net-next,v6,1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
    https://git.kernel.org/netdev/net-next/c/0aa692462db8
  - [net-next,v6,2/2] net: bcmgenet: add support for NETIF_F_RXFCS
    https://git.kernel.org/netdev/net-next/c/f41cdc44227f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


