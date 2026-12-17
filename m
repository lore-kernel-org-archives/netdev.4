Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478812;
	b=vOLeTrlMn/KgGW5ifY8gZjH+xlwDbGE4S1twycRFcPnIs/SIMwXx8vK7fVjfySY5RdcF
	 pVjZ9CJ4wmoVW3JfkBYnjyfMd06kABTvfVrAzgIfSit0R7oGLdDes9KkymvIhxZIswM8L
	 MjoBgmuD//YXs3NaW1M/u5J1/6/9MWkFIYTMQrnHETAkFqQeFxwcnICsz4mQnrzo9Yiyy
	 78Y22uOUkmCD/8DFo7VlBny/vb9UeUcTQCmwfPRSXTt8m8XSx5zDPI7iTWY1uisWixeSp
	 sG5r/NX525WFE8YxW7C7ySz+bjkwMExa8iVtoEpeXM9Tw7jlXj/LkIcCz+leNg4/u8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ASvoLBGYmelzjo7U9KMI4gaZwnJ3Pei5yOPLZxjXZdY=;
	b=Ond5mwhH2aPj6ujk4oHdlSdUc8urucF2LmOyBkxdCMgSDriD8i5Ns9oU5E90VWDw6omc
	 C02OFWU3EVdLj058VYhT7SmVFxf0U4aUWEVas7S65r7K+TzuN8s3zf+5SJr1YX/WYSwiP
	 x+4HV/83DWkG+okNADk/j0kp06K6KVH+JvxSUnlZFHkeM53oKYS12qErDknJ4XcNgdeV7
	 N2t8iEBPvIw/g7TZdmrkFKtBXZylOJN6j6L5KtX14JNooL0GyomU4aLk1VrFkwFCelyob
	 yo/266SL8hs16vsbt8bbx1gLOxd+hdDmhi9z7zwsX1ltAUIp5A7rmMrTffXDcNhlrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmWJ6qxR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52D6606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmWJ6qxR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F60C1F00936;
	Thu, 17 Dec 2026 03:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478812;
	bh=ASvoLBGYmelzjo7U9KMI4gaZwnJ3Pei5yOPLZxjXZdY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UmWJ6qxRj3jDSi1TyEuujsnXYYaHWRhuoCzK/XgW59Ha0MC2nRgSIsTwFjb/gC12A
	 6pM8afsLXxMrj5gqO92LM2gA3g9rwKDckEiR7+AC+62/Hug5SIVKmqmIooaOztwQcv
	 en7lqudAiTmu2SHshYF15u3MhQmxvkndR3N8eOsOdnSJ3HpaQe2GjeAG/RjjAQbH78
	 9jWIDlWtRCJG0/YH1/gIrOXMk7eIypYnM2j514VQ8+sDFyyND1mc8AJ0f3PCCHLHb/
	 XW8vhNcx5sOilkdEnwHh5pg22rcTEGYLpIwck3uDYn7AwBtKt6HLzDULDkPAff5WN3
	 GAhyw3m/+Vvvw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AE23808236;
	Thu, 17 Dec 2026 03:40:12 +0000 (UTC)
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
Subject: Re: [PATCH net] tipc: fix incorrect initialization of replicast node
 counter
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747881115.2097651.7115771341461682506.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:40:11 +0000
References: <20261214015608.87129-1-tung.quang.nguyen@est.tech>
In-Reply-To: <20261214015608.87129-1-tung.quang.nguyen@est.tech>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com, lkp@intel.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 08:55:54 +0700 you wrote:
> The TIPC name table uses rc_dests to track the number of nodes
> available for replicast transmission. This counter is used to decide
> whether to use broadcast or replicast links when sending bulk messages.
> 
> However, code inspection revealed a race between tipc_net_finalize(),
> which initializes rc_dests, and tipc_named_node_up(), which
> increments it, as illustrated below:
> 
> [...]

Here is the summary with links:
  - [net] tipc: fix incorrect initialization of replicast node counter
    https://git.kernel.org/netdev/net/c/57f37cc793dc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


