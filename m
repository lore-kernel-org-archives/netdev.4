Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617812;
	b=JBpCN3HsCcMcAsQ9Ns5kdxylvshxnxn7wE0z9DuxLVb6ZzfPUgoGsjyYxW7Oy2A7eUhf
	 ZOyE5NAYQrLCI9BHObbAEnGQ2F7Xoni/QumdBqUdmcBqpCHLVIHOF4VThricwvqC8hh/V
	 QvcVafMV9bg8sL0kpa7Ucn5oCV6oU++p+BZk27S1WTOu4vZqVF9KSG4b/UrVvaViD2nlR
	 qdAb2Z0DcB9/iJsz7u6IFN1MfEM5GEnlEKhWLEpmWiV45AW4WxbA9WegwdZaEJ8+WMmfo
	 Ak387Wt3IHCu+g708730A4jl3BlBBWwK9xmb2HVQn0Vw0ELb82iY2A2GYTvwD2xQDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ouqnqU8rqWcD81iXRMTruFlXH02dc1yDoTqFjc6GGD0=;
	b=wfXahC0FvgO2EFQ/i7vfzBbew5He7X/nWMuwKtERmckHjvzibK7nkh7uF8C+xQZa7HZi
	 wGNsrT+MZ5h4fWUMYF62bBxgdPNCT0IJmtX5pwene2cZMdRN7XAmCbi70aUvt3XkSxmbt
	 DToQJThKudDJG+uBYsa0scX9qPuM/gOb1nxGBbdUtGAtuWNSvOcHanD+6zIP7Iv+ZCAQt
	 H3P57mVlF4MachxufDVCTZz4NZwP03V4SGN7neCp5s6KP7f1jO3nxOggDpGlSb0mBeoHx
	 ZKLjFbNlmrMEGJpK8FfnT0kN4cgeea4TI/K8w6Ixda7gPNyWtBm0c8HgEaHWuWuOs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZtIyUxv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75860606A33C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtIyUxv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264A81F0093B;
	Mon,  7 Dec 2026 04:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617812;
	bh=ouqnqU8rqWcD81iXRMTruFlXH02dc1yDoTqFjc6GGD0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZtIyUxv/Otv4MTokb1siA6hpaEs4cxPzRbUD1KqCBg8DlIW28V1PPuylcI7/vIktR
	 YttLZfZIJedWcDzJLOiqGCfHRRO390np7hJXRPb94ta6uSe6B09lZopUSNyj8AfBno
	 c5V9U1TZ37lfmK7MEZDd552efMhbRLHlemlHwUbFCN3vUqyWG6Q5ZBM4We+63POSKk
	 ZMRFmGUxmFn9Y/98FkJHMvWfqO5RAljCBDLLweRLcB6ih+Z2Zv/rIMHb307dUs6NzC
	 Rskx+EznyCBFND8DxFGRe9OFbyDKWVDZHRlV6reVX5oC7cjNkWxee/zMF2cFlvQ3sp
	 iSMANFu8rIGJg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA1D3808236;
	Mon,  7 Dec 2026 04:30:12 +0000 (UTC)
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
Subject: Re: [PATCH net v2] seg6: check segments_left in the pulled SRH to fix
 an
 out-of-bounds read
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661781065.3387864.13461452945351540388.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:30:10 +0000
References: <20261202063404.6809-1-juanagusnicco@gmail.com>
In-Reply-To: <20261202063404.6809-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, horms@kernel.org, hangbin.liu@linux.dev,
 g.goller@proxmox.com, dsahern@kernel.org, julien.massonneau@6wind.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 01:34:04 -0500 you wrote:
> get_and_validate_srh() relies on ipv6_find_hdr() and IP6_FH_F_SKIP_RH
> to ignore a routing header whose segments_left is 0. ipv6_find_hdr()
> reads the field where the packet data is, which can be a page
> fragment. seg6_get_srh() then pulls the header into the linear area,
> and nothing checks the field in that copy.
> 
> A sender that can still write to the fragment, as with an AF_PACKET TX
> ring, can change the field from 1 to 0 between the two reads.
> advance_nextseg() then decrements it to 255 and copies
> srh->segments[255] into the IPv6 destination address, an out-of-bounds
> read 4088 bytes past the start of the SRH:
> 
> [...]

Here is the summary with links:
  - [net,v2] seg6: check segments_left in the pulled SRH to fix an out-of-bounds read
    https://git.kernel.org/netdev/net/c/229a3df3965f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


