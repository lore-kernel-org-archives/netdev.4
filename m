Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793624;
	b=Ju1e8ZwsnLBfbrzdBN0iCcDgdFt6FY4HWjBqQCjtInZMv46CyfZneoY1N+ynfn+JQ5OD
	 UuUp1fI6IvjRoomugrylmRzQwjPhms5bKOrvyQoXUhBuT4nhecn0P8MLi+pNooPce4wXc
	 ds0SgzGmIMuUronaVqQ0tAoXDmfcquFCxSMnQ3oSLOYiLHoMgVtVacrMvzx/FIMORJ+bC
	 GbeLDdSrVa1rrpEXS0q+/6y5x80H8Ih4WGetHeQ4yketKMHMPA2/kKL9KvlLQ5GVqOkPt
	 DbjquY1Fs7BM4urPxywRoF5oAw+PnzFDmskO8ylPXNp4kS2HRUqZvhn2Q//JCUU/SlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793624;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nsf58aAx4HCYzdhky30bIwwje1kFaojHorbIyWYujmA=;
	b=cRsEsh73BsQCBSlaZQ2FwQV56t8G5hswVae8CSzkOuaUwrCC+FI8/0jaCHDWbi22bHaz
	 OTLsM+YG+hlT585ewAooqXnWtF5VDZOmJ5vOKp5OXzFbI9xb0Po/SlRc+K9r+2ofTkT0l
	 OiiX01MSv205sryZZD5E1PdADEsHuY1DYc+A6ESUaWIJp+ySpiu/0XM+VsGUmOi1gkwAJ
	 BeBgIYfR9boJvsth99U1Bh7zWIJKEyw4DiMX0z+7Anb01eJWhwUyTHS/sh4x1FWDfTeBV
	 92rAwLDV+nGNVcFFVrspXzBcXrFWjKzyMhyZlM1+BmBFaVS69DIzvF2owxEoKC/Q5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoPtcJHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DA8606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoPtcJHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC8E1F00A04;
	Wed,  9 Dec 2026 05:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793623;
	bh=nsf58aAx4HCYzdhky30bIwwje1kFaojHorbIyWYujmA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NoPtcJHTqBfIr3SlWKqCIgHdBaO8BvZlFHPVZjv9amLc4G9AuE4I4ZuPHxLBYAZq9
	 vhHCXllC0EheAT/PmUrSf+nd1XloppaQPJGZPS6Drs5RI1veIeK8uQ+/pQynfFLj3U
	 B1OlfaA+AUYhFoRkTg94E4+MbB1UjMfzCa0aurNqEL/G3QGs1KqCQO9XipirraW0pO
	 ckbz7dY5qqtBUOtBfWxbxCpL5DS/uLx3ACZ3R/jHlofLpzLmSYLV8sZhBj0RegaB+N
	 m116R8D7NmMX+kHCUgH57IAmlPtw7uTtPsXByZ5kC7H3UEqQj5E/O263t9JljtL36G
	 iPw+3Zsd/Kh5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BEB3808236;
	Wed,  9 Dec 2026 05:20:23 +0000 (UTC)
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
Subject: Re: [PATCH] net: dsa: realtek: rtl8366rb: Move VLAN handling into the
 driver
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679362239.1636849.4977759198458773806.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:22 +0000
References: <20261202-rtl8366rb-cleanup-v1-1-fbdf3f93a10f@kernel.org>
In-Reply-To: <20261202-rtl8366rb-cleanup-v1-1-fbdf3f93a10f@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: luizluca@gmail.com, alvin.sipraga@analog.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 02 Dec 2026 16:15:12 +0100 you wrote:
> RTL8366RB is the sole user of the VLAN callbacks in struct realtek_ops.
> RTL8365MB handles VLAN configuration through its own DSA switch
> operations.
> 
> The abstraction is useless, the ASICs differ too much.
> 
> Move the RTL8366 VLAN helpers and table entry types into rtl8366rb.c.
> Call the register helpers directly and wire the driver-local VLAN
> callbacks into the DSA switch operations. Keep the 4K mode flag in the
> chip data and use the fixed size of the RTL8366RB member table.
> 
> [...]

Here is the summary with links:
  - net: dsa: realtek: rtl8366rb: Move VLAN handling into the driver
    https://git.kernel.org/netdev/net-next/c/dfdc032e8c9e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


