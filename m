Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827211;
	b=Uy5NOGFng+2SYv2D4w2Q+/G/B3OvtfM6/TUY3Ub/pCwwCAmLHa1rHV3BzFsbrbiKXv9m
	 paUzeEXsQkDnRflla4hfOgmZDdGWFoSPNvzwGujbPbYKIPb050RTiZKVJpesoj7BryUcK
	 TIdcDRrdJTlg6c60N9ak3iWnFHEso1Bnk64TkGTdGc1+F4MUDz9gVc3mac8yiaTxO5Kpo
	 M5EAeXedR34mbMuZjdD3AIHkg/o9dlQPBf6m5sTQ6Kq8nG3Bvqx2NCABNgFBRplReJkkt
	 SPk6C6n/fDHFRhziycSR81sEf3qDh3hOyli/sL9V1P01L7TmT0lP42CFvBHmkQpRFkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=74QvMgcBkWJiEAtGeNBgGzTpVKBfwySPI9mesYQw5rI=;
	b=t8CajcYTYa93i71RrUT0rjbMCRMxmOMuwR6ljsN3q2zKLq9W+2rYDqU/l3B69L9ctXgZ
	 fPEbcbEbfWK/IJQwkl/H5bVaPpHKD8LJmlTlutNpur+3kt0LyeMy6Ewi9ccj739+N2ejH
	 RPFB3exXiScWQ4PuK/2pCsyr3IlW2jX/yItxJ2dacOX9g+uLqlgG3B60eImdKZJVKihPh
	 RkmZSQFteaJB2+dlF/L8SSJl7HSgenxoxKv9aJexRLD+HWecfUmNzYA8vZbDVHPZcGEBs
	 zKwx4sXIHvG/lwW28uKu98Vjm+h37EEMZyAT5Xq/VC8sLXaNGOZcfwLGx9kXmHJ2JiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gjog8Wp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2309B60A3815
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gjog8Wp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B4B1F01830;
	Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827211;
	bh=74QvMgcBkWJiEAtGeNBgGzTpVKBfwySPI9mesYQw5rI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Gjog8Wp4I90aLvNQvEssK5taKEd+9OhpaABhRJxIRPqf25MI6JaAwlaFkoc6MWYDi
	 L2gVZCa4Apd0I8OGHFSCgT63WLVp+Mi0N2L4i2n9YQa2D8kCkXIpoMMt6TilwNvL8G
	 pN61MZix20Zbb5zy7Lhd1PLfE1y11ZVcRgyclDRrSRqsApbXPIVR0Om2xIe1sads0E
	 pZVVPeYICyScpTIFAwIXD0JKIlVUINBmEiBjT/+HItE5lKk+5/6vyLa1argrdnPahd
	 jf3xJv37nRDRQEu6CgmN7XqMgrq2BTx6BZ2TSqqhWYqkLXsvlBcuAY0iOr6oP4a5jh
	 CGJdjKBnFV+LA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C2A3809A18;
	Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 0/6] ionic: FEC reporting fixes and
 .get_fec_stats handler
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682720964.1928872.11654452418698203.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:40:09 +0000
References: <20261125-ionic-get-fec-stats-v6-0-1ab49c729c00@amd.com>
In-Reply-To: <20261125-ionic-get-fec-stats-v6-0-1ab49c729c00@amd.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, sln@onemain.com, netdev@vger.kernel.org,
 horms@kernel.org, vadim.fedorenko@linux.dev, nikhil.rao@amd.com,
 eric.joyner@amd.com, leitao@debian.org, ArunKumar.Prakash@amd.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 15:22:21 -0800 you wrote:
> Add a .get_fec_stats ethtool handler, and fix the FEC reporting it
> depends on.
> 
> Patch 1 makes the driver write the IONIC_STAT_INVALID markers in
> extra_stats, and take the ethtool -S snapshot of that block, one
> counter at a time, so a reader that tests a single counter cannot see a
> torn value.
> 
> [...]

Here is the summary with links:
  - [net-next,v6,1/6] ionic: access the extra_stats counters one at a time
    (no matching commit)
  - [net-next,v6,2/6] ionic: report FEC off as a supported link mode
    https://git.kernel.org/netdev/net-next/c/6a6e5f3d252d
  - [net-next,v6,3/6] ionic: report the configured FEC mode in ethtool_fecparam.fec
    (no matching commit)
  - [net-next,v6,4/6] ionic: map the FEC type through a helper in ionic_get_fecparam()
    (no matching commit)
  - [net-next,v6,5/6] ionic: report the operational FEC mode from ethtool --show-fec
    (no matching commit)
  - [net-next,v6,6/6] ionic: Add .get_fec_stats ethtool handler
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


