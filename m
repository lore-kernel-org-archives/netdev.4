Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537008;
	b=YVCJMgWxdRsZ7gYjcKqEnj7AXBoMPIeI9LTGEYt5LnVLvusvBtYpMp9fB1VdtDC87z++
	 IIZ7bg+uaDMvKSeZUy2N7KDLMeGfLK4G4pac7poL7XGCPj+M/JtzBtbyLRf1wL6qzRasg
	 ogKv4larXdjFYH6zG43NvPcWLHMVVBzyExCcIacLze7bLFmRSt9dQEj/ZHrnSDSxVfzlm
	 /VPTPtOl2fy2qyqqxU15DfuufYOEyOZfdVwIbTsVxeCAvjXE6uBpGHJAE5B3tyQgB3c/6
	 AKhJSjMCM2MifWMKBInG2nPle76ggGIDII2CdyJPK7whdJ25KiLPj8xeIf/yxXM+rXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=T27WJTr8eiOqb2tVDhMz84lVIKYrAcYh2MjwQmimttg=;
	b=wuA2xgbKOqnHOy+jXQ9Mqn/Ix19bMrQqzHc7QEmd6AEGrJZxTYKLdG/Qot1yILaHqbVx
	 v7blUwDOiDjxFG+gl+dWOjaRWLC2iPiGHODMI8Obj8/UtZA/+hXIaaSOSEfBp7Zu9WNxi
	 K489EyPFItnYMG7HDCBHENP+TVYPqCoHu8rbkxX51J9W6/O/dMLcAGfoPGJZM5J2KwI1+
	 6VJYIWMW9MaiPkIJvT8RDJMOGzIdkzqS/KN4m4hqyyN3npM2tfBhnaXuVR56s2S6rvT6f
	 qObJsqsvQDIXNsPNV3XuZFUH+nPYisqeKc/W5DMxc2nJVxNxHRtLZASFmi68bUrzrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhGorpA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E36606A68B
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhGorpA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE611F00AE7;
	Thu, 17 Dec 2026 19:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537008;
	bh=T27WJTr8eiOqb2tVDhMz84lVIKYrAcYh2MjwQmimttg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EhGorpA1gxnqftA408+Nrdmdpek8udqU5+vKtyzWQcIef+fW1ZXdtSQG+hoapbX3a
	 vPTe0x1nVGSGsyVK8NBIn/iqCicQzqE0zozDpL+fqynr/aCilN8/auPF6K4O9R4UWj
	 +4yZxzf2otr5GVt16QxSGkgiIpzO8xyoiJ1lnopFKd5N171I/wLJrDY+15zlf4Q+Fd
	 MUfPJNrFbaH17xO3dzsmuxWDudaiwEO5RH9EiAUxD4AOHkIZsoF53fPCc9YJgsrGIN
	 kxG+ZAOHCO6/wfy/65NvSRA8cW41snHUCNK6qzgj/KSPttBEP4O93dbKnbuQLz9CiA
	 5WW2PMLgZ1fAg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B82380823D;
	Thu, 17 Dec 2026 19:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: fix IPv4/IPv6 type confusion on receive
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179753700674.671388.13809136187881037741.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 19:50:06 +0000
References: <20261213065447.56333-1-juanagusnicco@gmail.com>
In-Reply-To: <20261213065447.56333-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ncardwell@google.com, kuniyu@google.com, dsahern@kernel.org,
 idosch@nvidia.com, martineau@kernel.org, dtatulea@nvidia.com,
 zhilinz@nebusec.ai, alice.kernel@fastmail.im, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 01:54:47 -0500 you wrote:
> tcp_v6_early_demux() attaches the found socket's cached input route
> without checking its family. A v4-mapped socket caches an IPv4 route
> and is hashed by its IPv4 tuple, so an IPv6 packet from ::ffff:R to
> ::ffff:L whose IPv6 hash collides with that hash gets the rtable and is
> passed to ip_local_deliver(). Later packets in the same receive list to
> that destination inherit the route through the route hint, so IPv4 code
> parses IPv6 headers chosen by the sender.
> 
> [...]

Here is the summary with links:
  - [net] tcp: fix IPv4/IPv6 type confusion on receive
    https://git.kernel.org/netdev/net/c/e84bb99b8176

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


