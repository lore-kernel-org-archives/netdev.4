Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385207;
	b=L5QOBr+KQ9m9JC7y+QxkysM6gBWFY6YaSXmKUQf25OpUw+S1SulzluPizlVFf1jnIKJD
	 3i8OI+322u9ZhxrnaqERs8jOZXXB2w4ueJiGMEw6Jc6TjVy5ZGuHcJBJfYTYoQj3VOfx9
	 n7ikJ1//MLS5DeTQphpB5+huITuxGOGaYpRc4wcUBd+F7fQt3n4OUiDOi1Ox7iQl3T2+t
	 2w3B1DMmQjCmLGYW3REpzyxtvXRHb8yXAnKs3CM53sQ0uqh01ZabJtycjLfi1cv6W0Ixs
	 6bD2JRDwxQTdT33mNLf+Uf7UVInLMVuuZMFWO/p2HPh++isnq7PMQhN8VZb/Q71alcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VFTpMeGr5rSc/PEMCfJK7Y4PTh733xCDTqRvmErz+74=;
	b=hW9AzoLk41AifCVKpNjiJhUCSnostsvDLAxDbxTSfUqCBcVQ/AxA47fE52jH4uL6WIO0
	 4BVNd2anI1FqCC1X3qVcdLV0holZKmxCuUKG+n4JiFQ2rYbSC2KwcZChnuweyeLLNVX1m
	 jnPyLmIPiw+GppF6AePCMPQJTRhG4HYEXIQmBicUeR7pTMwZ7bbhdFrpeBzfAtuMAieCr
	 64mJ/ZZjRZkcrCoFNz/o+4zFRt9vt6cL4jB8qkay9MbyKKFHrJvioNmpEFnJI0TJTlDqs
	 dbeesm1bFEEc+dCEDjwIuRsxjzsqU/x4xD+zCXUrOimf27YKV/V6XVgQ+JKUfLasqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzvPiCaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F26606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzvPiCaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A3F1F01565;
	Wed, 16 Dec 2026 01:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385207;
	bh=VFTpMeGr5rSc/PEMCfJK7Y4PTh733xCDTqRvmErz+74=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KzvPiCaSUhS+MZP/zZnmj68eGEPQXvsic2Z0oLL2oR501xpt6Enbs/1KQYSUgLs1R
	 eI+CX4d31oW8fCnyghxUGQl2OWyBTupep3yDl8yYckZYgpbiu+CFut9+8ll0VMsNX6
	 dje0kxxoWGnbjjH+tIa7ABOmevE3Oyg2KfRO8gUf9Q2BEEBH64DT6NfYLlYE2w2Jbe
	 XdUIEbSGCXfHIqUE3ZFegWeC2h3PQ+Ayie4o2+AZMWXLQuTl1QIn14hUj+ho1/VlWQ
	 Anm/rjWDXvFV9qrzapS7SyVMzzvab4gonTh7I0szmWlNssqx1TlM/uAXBefsaaq4cv
	 oVsotWBZYUUlA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AA5392ED32;
	Wed, 16 Dec 2026 01:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/6] MAINTAINERS updates for Intel ethernet drivers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738520589.786282.3806933365885878125.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 01:40:05 +0000
References: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, emil.s.tantilov@intel.com, dima.ruinskiy@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, poros@redhat.com,
 adrian.pielech@intel.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 14:36:45 -0800 you wrote:
> A collection of miscellaneous updates to the MAINTAINERS file for
> Intel ethernet drivers. Add Jake as a maintainer, add additional
> reviewers, and split out entries as needed. Update the status of
> drivers participating in netdev CI and update the Patchwork link.
> 
> A big thank you to Adrian Pielech for setting the netdev CI up for the
> ice and i40e drivers and to Google for providing CI coverage for idpf.
> 
> [...]

Here is the summary with links:
  - [net,1/6] MAINTAINERS: add Jacob Keller as maintainer
    https://git.kernel.org/netdev/net/c/12ef7f0c8f0a
  - [net,2/6] MAINTAINERS: add additional reviewers for Intel ethernet drivers
    https://git.kernel.org/netdev/net/c/318d1f2e75b9
  - [net,3/6] MAINTAINERS: update Patchwork link
    https://git.kernel.org/netdev/net/c/89d4c88d5011
  - [net,4/6] MAINTAINERS: add entries for supported drivers
    https://git.kernel.org/netdev/net/c/f8e6cdb5324a
  - [net,5/6] MAINTAINERS: add entry for ethernet client drivers
    https://git.kernel.org/netdev/net/c/1a5a0cd1f5f6
  - [net,6/6] MAINTAINERS: add legacy drivers entry
    https://git.kernel.org/netdev/net/c/8f9a2e4a030b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


