Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514411;
	b=knBAwQrclySVB4vMrq2ywXXMoVjYdW2kQrFAkxKlGmN4WIvojAuPMGhpH96NV2PpnT8D
	 E21yOn08lHuFpiSI08nvZD62LZSB29hZ/lIjeA53KRYePdRKv5be48FNp7saLOWeAv3wu
	 83kT+4T3RHjBJKcSNdG3QzKTaTsllan2F2L8xzDAZ21md0f63JlPdD2TP8npyYDET215/
	 07JgzRvRvBtwu/Uu4WNTPWo5FnMiwktmBCS5S13zrBQ7ERG77byLdWp0SWNDsSrrKF6Ao
	 yB/OFg6xkQ5CywevfrCONbpXcp3r9KqUTySr8v0j9OBCPSS6uOENUV+qcXPyamzp/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8Z4CoHs/qDRoareeRGL3Kr71NUsMSH5BBEGTjjls+iE=;
	b=06PoU9EuMXm9/+zzQ3Hgk+HuhEBPsiwWttYQ4bvmnORa3AmisES4By9Wskh8BaRYC6Ru
	 TSWENSg7ZkPhK5EMoKDNLLAIOQzG8WlwgrQEV5vtYXY6vvwywiLtiP7I7CLY4Ko1y4RTj
	 MtMYfIZyGyBXDLW5bJDta3eGOB4gImdMxq34ymuHeFyv017sU9HvWpnST1mEgNV0cU2xd
	 086Ud8z/mbvwIyvfHmMv5ki++IwZnJyreDBNkjhdrPe+1/x2y7vVGwXw7lu5ikodgbnXE
	 2MizLy/hIxpCLLXt4/iwLN9260ZE4f6oH5IAJ382cKSXr5v7P77UynpbeRs2jfB/Syw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1ufSTze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA70E606A6A1
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1ufSTze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827441F000DE;
	Tue, 29 Dec 2026 03:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514411;
	bh=8Z4CoHs/qDRoareeRGL3Kr71NUsMSH5BBEGTjjls+iE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=f1ufSTzeFrsp0YZVaRUx0xWFTSX6dF5/jjnyVOWBgxY3TRI7UDtBx9eOyGvprGOi/
	 +MJckkzToReJ4y+0g+iELM3ffifBr/issCfKeOUX47LXC8YiPjPh47Rlf/xGYifS34
	 7HXv9HKizRuFCzGgQP6u3YEegCYTZKIzA8cLII/LKoSp9YgH9nqhi8SoYVmuUMxLal
	 tv8xh2c64o/vpQ9DaYrwopeX5e4Qam+0pMkFn+EExK8qa/XKTTgnn1qjLnnLwocDW4
	 R0wpL0V+jCLCO6DmeT9PiNvVhe1CjaNO5MAvWGN/GW8WpBoAYj5HJFcyQ/FQ1rU6gr
	 y9MKIGTnlyEZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79D92393106A;
	Tue, 29 Dec 2026 03:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net v5 0/2] udp: restore the network header before the
 encap
 error handlers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851441003.2143782.5163535972242457971.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 03:20:10 +0000
References: <cover.1797877463.git.malhyuk97@gmail.com>
In-Reply-To: <cover.1797877463.git.malhyuk97@gmail.com>
To: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, dsahern@kernel.org, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 frattaroli.nicolas@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 22 Dec 2026 03:26:17 +0900 you wrote:
> __udp4_lib_err_encap() and __udp6_lib_err_encap() reset the network
> header onto the IPv4/IPv6 header quoted in the ICMP payload so the
> encap_err_lookup() callbacks can match the tunnel, and only restore it
> after __udp{4,6}_lib_err_encap_no_sk() has run the FOU/GUE error
> handler. While the header sits on the quoted packet the inner protocol
> err_handlers run with ip_hdr()/ipv6_hdr() pointing at it, out of step
> with IPCB(skb)->opt / IP6CB(skb).
> 
> [...]

Here is the summary with links:
  - [net,v5,1/2] udp: restore the network header before the encap error handlers
    https://git.kernel.org/netdev/net/c/ed1bbbcba212
  - [net,v5,2/2] udpv6: restore the network header before the encap error handlers
    https://git.kernel.org/netdev/net/c/19502d669ad5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


