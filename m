Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598478;
	b=YEtGceVY+WYYDNE3pmALiyKkqb/vtRp6WBRfdoOBVBg1mBq0IGGK7dk3WWDIvT4lPV1p
	 i3pXcplmwI03peL1o+7Uubi8iiC2n9p5lAkBrPjHkOjrJTMXmAC9dZBlIsDIiCDh33JHS
	 e5vSft5rJDynPWwKH5YxkT22++R8xiU23y2XZR1GZAcbfSsuvTYogz9KAierf69Hb04Ko
	 2j8PDGPff8T2oVl5rP/TkQ6mOmL5IjXN9RLqvj+6krXbHOzGj7ih8t64M0Lz3GJOw7of1
	 Rl//sd2/aqfkMWOlQIDeHQeiywV+mYA/vGWhRYzdyxA6+sZf61joSF2edhzy9py3NAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598478;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=t6beaN9hMCnMbnULwgbwHA79ibK2x+ROnWAONSk94ns=;
	b=NQ7Fkps96UknAHG6eVFuc1T7O/wrfeJEK+4+5NpvNt1p0rJkdCsRzSb6tXRKdCL46aZ5
	 fRlj/ixlvGQG8LWgxExAFvz8ENPYa+U9wRyrj+R8s2CYNvVRL5fC4XVFPyxoo9jwv/A8B
	 PrdgltxExFx8mpHPRSjYts4Sx8GHUbGf/ei7ntN4JDkFKlszghSQNnPmiONUXCkpVrj1B
	 mIZhPw5dvpXbbC3R6EhpkXVehhAd+BfRF1b0Q6hQbZwexi9A4N2HNIMJA4IFiozC+o9BI
	 3ik2yV2y826ybm8L7AEvLFlkIBbuuSAkkDaaRY+YR4sgaRU8b0/n7Eq1wsyrWxl9qdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq1ljeJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7A9606A686
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq1ljeJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4555D1F000D9;
	Wed, 30 Dec 2026 02:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598478;
	bh=t6beaN9hMCnMbnULwgbwHA79ibK2x+ROnWAONSk94ns=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gq1ljeJzKc9D0gSCtyE0XVR3lRO7J62v+X0AenoeSyQlNK5/+cEQl4RVbBz0lB+PP
	 /Skc/TRGxtk7q/NJyw6ff6T1C29qttRnERw0P8uckuiz9PM6bi0mijA02AhtIzV0jd
	 0YWXbcuDNGznxrTwRcTEBFelB0q44TJ6wwER6nMrRieJ5CKkQXt/OdZ9GvlEPfcq4n
	 Fohq9UZU2frfcIFm70ewmNFV9oy9mykbsOnFfA5sc733E+9ugpATi1A7iUyOKnY7fB
	 lMZEDilKryuRf0cw7HQCZdc7X1nu7nBUtZIs0gKYYdJ7ARXYNZwkNBXGcWo2wW64fs
	 LDOh09kmL+JLg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CD5A380820F;
	Wed, 30 Dec 2026 02:41:18 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv4: frags: set the transport header of the
 reassembled
 skb
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847678.3146947.1839679365104347137.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:16 +0000
References: <20261221110400.168736-1-z2ad0nam@gmail.com>
In-Reply-To: <20261221110400.168736-1-z2ad0nam@gmail.com>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 20:04:00 +0900 you wrote:
> ip_frag_reasm() turns the fragment that completes a datagram into the
> head of the queue, but it leaves the transport header as it was on the
> fragment that was queued first. For datagrams reassembled on the input
> path this is normally fine, because ip_rcv_core() has already set the
> transport header of every fragment before PRE_ROUTING.
> 
> act_ct queues fragments with the same defrag user as the netfilter
> PRE_ROUTING hook (IP_DEFRAG_CONNTRACK_IN + zone), and on a tc egress
> hook those fragments have not been through ip_rcv_core(). Their
> transport header may not follow the IP header, or may not be set at
> all. If the netfilter hook then completes the datagram with a fragment
> received on input, ip_local_deliver_finish() pulls
> skb_network_header_len() bytes computed from that stale value, and the
> transport protocol handler reads its header from outside the packet.
> 
> [...]

Here is the summary with links:
  - [net] ipv4: frags: set the transport header of the reassembled skb
    https://git.kernel.org/netdev/net/c/bc400e59afca

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


