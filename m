Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179225;
	b=m2R+4/XvMN8MQ75mAezh1veljCg458UT79bnb9TwPqy49Fvwu7EUZ11lNzMpjyyIkvQ7
	 0UWbkBwkjIzZvQQwJEU0LOQmJL2kkmxjRgAW7n+0Foq4Gx9o+sYs3OJeqo8C/s1+9b2qN
	 bTVVat8FRSoMEL8zmQAHQdB+cKVVTo815xnGRV323iWPlOHmMI+Y6R97Il35cNsbioqi4
	 NKDBrgJT0ucybm0PCM/n68y1/HIyKZ3AqxU0eH7RfcROGzsBvyi8C9m4rIbxWbocQbG9Z
	 HOthry0JciriPY9u03WYmVnQ4GxnhhON2VbfFSgE+dFsTdeRObQFMJky6kUvqUsbaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179225;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iJbVgHCLLIYb6eP41M80hiDXFa9ASxi5Bdl3vQ1O81c=;
	b=tLsnHwF40yujJRx8R8L7Nsra89KJakkxfPJvZQEiapexqBLUWthMdhbbN8isy6CotyEL
	 H1+9N92iV5DpXR081sv0vFIRNifLyvdnGfimYnnXpXajc/UCQQ0iuZX0EyZ8U9KJoUcJq
	 XShOR4ShhBVSULOkiqoJf8RU5jCiBG8f7u9owRSxXTYABf5/GO8G9XW4UDmomhsU3wkd3
	 Q1Oz6Fmpmv1ErLyDifXdqVKuupdL5lP4wkEhZGb6un70zee64gFWDKt+IHyV5Lg7Xbpxu
	 gzTsMRxcVC9gi8Jh+FmdAUuxZvDs69X8gIVd/NZZmii48CsqEZKr1XPqbrrde4RAMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxQi3+LF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5FF606A32A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxQi3+LF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7201F00919;
	Wed,  2 Dec 2026 02:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179225;
	bh=iJbVgHCLLIYb6eP41M80hiDXFa9ASxi5Bdl3vQ1O81c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QxQi3+LF5X6iZUO6Nzhf+0if3SyPHOP3YzsbVyH9SfvmxVvB9A0XbR9IymoyiKOlE
	 SrhzfX6RNg9AXa2oygY9biBWimyxwYG8TIV8NkyaC3kgTD7hs+bsRKI2MB+org3E9b
	 Tq6KTMDmN/wKN9Hj7eXTPkcQmTW9ain/bxScziDub4ae2b1uENWIbAH04mFkknR261
	 fW+a9cd+nenB9buPcpIbB806hWCcNFwbJ6Gb25zbwz38NIgkpxY5vmlN40gimt++jw
	 lMATS8wFRci9sEgQdQz2qe/SBqCFx7PpK+fRbRSPD+vaQb7+lbV2MzH0GeK6z1Ecsk
	 2dfH35YVTP9nA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34868380821E;
	Wed,  2 Dec 2026 02:40:25 +0000 (UTC)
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
Subject: Re: [PATCH net] tipc: require a NUL-terminated media name
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617922374.1132066.2080343224161537146.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:23 +0000
References: <179553307369.1670514.10258867019821056369@gmail.com>
In-Reply-To: <179553307369.1670514.10258867019821056369@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ying.xue@windriver.com, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, richard.alpe@ericsson.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 11:05:11 +0900 you wrote:
> TIPC_NLA_MEDIA_NAME is an NLA_STRING, which may lack a NUL terminator,
> but tipc_nl_media_get() and __tipc_nl_media_set() pass it to
> tipc_media_find(), which compares it with strcmp(). A name without a
> terminator at the end of the message makes strcmp() read past the
> attribute:
> 
>   BUG: KMSAN: uninit-value in strcmp (lib/string.c:267)
>    strcmp (lib/string.c:267)
>    __tipc_nl_media_set (net/tipc/bearer.c:82 net/tipc/bearer.c:1381)
>    tipc_nl_media_set (net/tipc/bearer.c:1426)
>    genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
>    genl_rcv_msg (net/netlink/genetlink.c:1209)
>    netlink_rcv_skb (net/netlink/af_netlink.c:2585)
>   Uninit was created at:
>    __alloc_skb (net/core/skbuff.c:716)
>    netlink_alloc_large_skb (net/netlink/af_netlink.c:1202)
>    netlink_sendmsg (net/netlink/af_netlink.c:1896)
> 
> [...]

Here is the summary with links:
  - [net] tipc: require a NUL-terminated media name
    https://git.kernel.org/netdev/net/c/a459df8f58b7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


