Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613610;
	b=IVuV2KKwkPguLN9yKqosk1YAo/s6CKJT7pDT5SI/cBS01aMm29Ydcmc3+h1SUDuKCKEK
	 JoWF8F15L1mxEex4aCC9Yr0VukUubahiu73mtKtGcmK2LNWBy2DaI4Sl615thW0u+TO7y
	 huI1qPrs/IoRHxOWW8YS0R1UmSg1ijT8GbTPV9fu0NN4sMML+Z77K8mTacp7dy7IMjVlW
	 /0D2eGV6JoZUuRIFAqhpUC+2Vhws+Ketz2yh9mVbIKOb+HbsssaHSwK+3MQLOOu7DoQl1
	 kyZeGkZfaHSXL68Mx2jAaO0/DTP/mCG7rwRU2VDe12sOPCBt6OXYHk8o679EOaobAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7gJ/zznDuU+fhlvYbm8by4O7enuWdd2kr+Xgw5XxgC8=;
	b=36FcQEUFHQdpEClv1HVNJvihk1soBgo3Hz3LXf/+aU+hJWcKQs+a4KSG62cZlj4DxSpZ
	 Jv10CPx1AM7c8p5l5HEMy0fLJZRHNvqwuToW8npZO0jAtcHYnI2WwJgYtSSgvciOeZ5Yo
	 VcmyjcTs8krzFv4LKltSYgtdr3eun42ndiqeVNQK8cRyfSAI/KEz84JM7cJ5T061wQiy1
	 3Z1+gcpr7FoumQhy8UiDp0s0Ve5ZvJJ0uJ7AGmc3ALQJwQmJF3DtFseRZKVhK3xxdo4mq
	 RLGOzZaS0OnzHkRZseYfPUxEl6OfEBOWWJWJb8CuEQWn40fK3Pf8+b48ZrGPf3vHOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofHcgMDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B7E606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofHcgMDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07831F00936;
	Mon,  7 Dec 2026 03:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613609;
	bh=7gJ/zznDuU+fhlvYbm8by4O7enuWdd2kr+Xgw5XxgC8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ofHcgMDfyeuZycqA+im8Kucwqytp1WaXdNZzIjH3z6XNYEuFfhr3JH0gaRI3txLY7
	 Lux8wLQIlElp+R2NZDbtD964C1KT5Up9Jk/vHKptkn17NdA4f+CZlPojr0jp/xNYsL
	 zC/Rr3c00MAXkubFdR8jNgHIN3jvaouv3YzolnJWHcK+eV7forcVprhT+djRWIZhg0
	 cUetgc+67fHRUtwfCymKjWmezq5Rqqv550ll5+kLhNdZOMiQI1hOH93aCqc/qFDVzT
	 zIv6GbT/pi4EXeetZSAd3tkP0QFfgdJjDMoc+BkQy8aP6ftpr5xUdgYwOXHyg/tmDj
	 +OMLlTag4p17g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C8D3808236;
	Mon,  7 Dec 2026 03:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] ipv6: validate flowlabel ownership after cmsg
 override
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661360814.3364559.3664573914157423920.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:08 +0000
References: <cover.1795693858.git.caoruide123@gmail.com>
In-Reply-To: <cover.1795693858.git.caoruide123@gmail.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 celston@katalix.com, jchapman@katalix.com, willemdebruijn.kernel@gmail.com,
 joe@dama.to, kuniyu@google.com, leitao@debian.org, jiayuan.chen@linux.dev,
 lirongqing@baidu.com, n0ps1edzz@gmail.com, vega@nebusec.ai,
 caoruide123@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 11:02:19 +0800 you wrote:
> From: Ruide Cao <caoruide123@gmail.com>
> 
> Hi Linux kernel maintainers,
> 
> This bug is tracked at: https://bugtracker.nebusec.ai/f/12090
> 
> We found an issue in net/l2tp/l2tp_ip6.c (l2tp_ip6_sendmsg()), and the
> same pattern in net/ipv6/udp.c (udpv6_sendmsg()) and net/ipv6/raw.c
> (rawv6_sendmsg()).
> 
> [...]

Here is the summary with links:
  - [net,1/3] l2tp: revalidate IPv6 flowlabel after ancillary data
    https://git.kernel.org/netdev/net-next/c/10c7df771b60
  - [net,2/3] ipv6: udp: revalidate flowlabel after ancillary data
    (no matching commit)
  - [net,3/3] ipv6: raw: revalidate flowlabel after ancillary data
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


