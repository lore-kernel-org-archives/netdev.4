Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789411;
	b=lwTk3oPsabzRi7QzjOfD8i/br8ZsAkO+1+5w5zxI5Ajjr7QrjKrfK1qJd+/L7jmwkXei
	 mHFPa7F8E/EhqIRnjZ92ffNnbjtYbv/QDMcZd91sdnSvDza4iocxNJTO64yWAnIauqYtH
	 RZB5C4z8At3jk44ZT5F3lCwqVrlRN/wHoepgwqe0goId27WguiUg248wADkXuXLCXGy/K
	 T4EzvUzTEZkTvTDOmzN9Db1PXzEQG1MsvRbzGuaPVMiVpdh33M9v9SbDAFOzOde2aags9
	 tRjK08H0S4ZaSptSNrTkoWrRAQh94JBsLLT6bn/gMlIq6GvdqUcbX3OaiILSvUQS6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MS+Nm4T3uIULcB7rlINVef92NQWjHBAv9RY+jdE9rJQ=;
	b=hhSn3bgjg3DAG1gm86keFRAjEo/h83MnQIJGZg6sD37xzRVq7ChgUwhy6aBGHRKyCjZB
	 yxlorV5igIbeFcGjmwYAybVwTV7bOujy253frbC8p0EszGZckG5PqsUrQKwXYcRtaS5t7
	 bxt4fS7Y5As1ZXe7i+E50ftO2xRFhNXqaxWj/pKgZOZz3WDbm/8OOSQ8qAiwN+GLJeDQV
	 w6v11LYMSI8UfYLGC2pFvpLM3ekobnIkKugMy1d3jx+UjtU5VCH4IXwl0F9V37x+s9J6a
	 MsxgUryb/XBEWjc5dhzIOq1Cu0jolul6H+66Sc9Ht1zMMHI47io1pJmBjCXOOEjVLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4f+jnzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EC4606A689
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4f+jnzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D8B1F00A06;
	Wed,  9 Dec 2026 04:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789410;
	bh=MS+Nm4T3uIULcB7rlINVef92NQWjHBAv9RY+jdE9rJQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U4f+jnzm3d1qmKt46RhpF7HRCIG756WbxBwCFc/T4IVsFXlvy6uKRbhC4J1JsgNqN
	 ZPbxBCnYWs3ModSs5rSuNyeumca7QTmAkCEIo1g5aqyxTJzKt53CkJAS3FmEKO/JIF
	 3dfofprn7eNeEkJppZyli24KHKNFmkh4cUC994452MqddeQjwyZhmnX4ZTXwXhCDrf
	 1dj93ZAOFZE1o+K/e0qGMtAZ+kKIju4d9r7Z+RsfNQJhHDkLcVSeHIvda0vEwP65dS
	 NTwwqv2/UqoupAEm1NEtW9b33ZOU5gE7r7WF3QLoFqWLDJdaPd5F+2X/3VsPxj2MaP
	 uO1+nmETQCSzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A573808236;
	Wed,  9 Dec 2026 04:10:10 +0000 (UTC)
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
Subject: Re: [PATCH net] gtp: don't account echo responses to the ingress
 device
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179678940905.1613294.2706177170477900045.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 04:10:09 +0000
References: <179607412886.627476.9845250289077797086@gmail.com>
In-Reply-To: <179607412886.627476.9845250289077797086@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: pablo@netfilter.org, laforge@gnumonks.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 wojciech.drewek@intel.com, osmocom-net-gprs@lists.osmocom.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 17:08:14 +0900 you wrote:
> gtp0_send_echo_resp_ip() and gtp1u_send_echo_resp() turn the received
> skb into the echo response and pass it to udp_tunnel_xmit_skb() with
> skb->dev still set to the device the request arrived on. iptunnel_xmit()
> then calls iptunnel_xmit_stats() on that device, which only handles
> NETDEV_PCPU_STAT_TSTATS and NETDEV_PCPU_STAT_DSTATS. A request received
> on lo, which has NETDEV_PCPU_STAT_LSTATS, hits the WARN_ON_ONCE() there:
> 
> [...]

Here is the summary with links:
  - [net] gtp: don't account echo responses to the ingress device
    https://git.kernel.org/netdev/net/c/a9b43e10b3b7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


