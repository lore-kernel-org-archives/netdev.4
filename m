Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010643;
	b=cFLdlUhCQwT4kq1rYqYBWNAIC7DDlDx3xIoA+3XpvgnGLbwuP2Voo02GSr9ezgXAhmMJ
	 nT/cEcEiIRO4Kd22KGb4kMRYxSn/Czn15mKj7jGaJT8vx2yNM2I2jQTL3rHMTLOSDPmfi
	 ftvLKPDP2ifox5uvt+TQ+SRl9XUObhMSzghfHjhXtoAOBgSDk25prW9xZyuQvqI2XBgbX
	 iem2cfBdkv4w7n/8yJaks3nmgW2XxxoxfuFfgq4JJriYL919mP0ozYm+AkwCStjklnXfy
	 x2QBO+J9HnM975TYb7DESCLZaXF/F73zhdPe2lVFH4r7R7K7MN/Fnwcp6BxuFidM1Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010643;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FNxQvXD3apDy0H67jjO8tSQn32IqEp610rgNL+kG8sQ=;
	b=uH+vqM7tBAFxi+ClT+k6voihStj5PgcMQOJL+I4Lvv0gXqhZBCKUPdq2caaSofkwRql8
	 ITLVqWBRAxFY2Zcm8Jmfauo7SPQ62P67zo8A2u+XHRw41pjvwRJH1I8HdcaL/FOv13IWM
	 TBdZ+22Uu++pUwMI5V7R81FpDchMOZ1pZmaG+uR+rc2g1GCcNxfgwmcBXQXcZ+yXVNs1w
	 Y0tzgWAD36tYDFgJ2dRvIZh6fhF/6ndcYJZHKh62gz0g9FQ4jYaDZbaeoEufvK0ZCSRv1
	 4THrL5bJ2aD/TQj/1b3WSqv1AwV6MHlZjY42Mix6bCNCP1uvp4iCDyqdSel3/HAQzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U2/3yKbS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB1B606A6AC
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2/3yKbS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF061F0089A;
	Mon, 30 Nov 2026 03:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010642;
	bh=FNxQvXD3apDy0H67jjO8tSQn32IqEp610rgNL+kG8sQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U2/3yKbSxAG5/bPmot9CFK6IoiVCY4qM59h7UQnC4RoTvO0KNrow7CNgnpjg30Bne
	 vI0dQTrbcglpeip0KQ1rYsI4IF+xkbjOIWosEILjSS1tHjhUIf17xtlqWZAQmqwC6l
	 QoEXPPNOjOMMfTNK1rhLq3dvGdqGC3QLac4Dbjl3kHnOKRchwVkzkaq+cbHEDzcf++
	 Xwj/0D8NMR044uiTD7TMbbg+yFbdtPRJ6H3Hkk1I7e39MAykKwqj/D4D1tj0IdwivV
	 qRIdd6poVqApt+P1sJ3+gD2riz6F1t7McjCaLCr8azx42+JJmZfAxfV9iPK1A+QTdb
	 oRou2ncaesbGg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE819392EA7F;
	Mon, 30 Nov 2026 03:50:42 +0000 (UTC)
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
Subject: Re: [PATCH net-next] eth: mpnic: use netmem_get_pp() instead of
 page->pp
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601064124.3033121.8419150065276285803.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:41 +0000
References: <20261123192126.4012643-1-nilayvaish@google.com>
In-Reply-To: <20261123192126.4012643-1-nilayvaish@google.com>
To: Nilay Vaish <nilayvaish@google.com>
Cc: alexanderduyck@fb.com, kuba@kernel.org, kernel-team@meta.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 11:21:26 -0800 you wrote:
> mpnic reads the page_pool of a page straight from struct page when it
> returns Rx pages. The page_pool fields of struct page are being moved
> behind struct netmem_desc, and netmem_get_pp() is the accessor for them.
> 
> Look the pool up through netmem_get_pp() and hand the same netmem
> reference to the netmem variants of the put helpers, so that each page
> is converted once. The XDP frags are taken as netmem directly with
> skb_frag_netmem().
> 
> [...]

Here is the summary with links:
  - [net-next] eth: mpnic: use netmem_get_pp() instead of page->pp
    https://git.kernel.org/netdev/net-next/c/c1425c84e6af

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


