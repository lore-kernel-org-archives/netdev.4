Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793609;
	b=QGI8GAKSCufgVmUfYr5547Sbr3yu8Nrmn2CKQumuItxbPSb3sbZpxUzZOckdVUSOxc9k
	 k+od3XWGtAwl0eh9G+3DsiyJYxtKBOjfoXqWBk4NHGR4WkyCljyZNMkug7kyCnax4c1zR
	 vq40CynGJUaIATSHD+fZlqp8ctat7wUCLcRqOiwpd+NlEnKUTN1t6Pszo2rnIp4ylZyOC
	 LmOjluFAKKUEA2KRYean/6giA4YBLviakQmpT90zh2ufje+B+6C6Q2LLjIiLmSWIcbYyb
	 sQfAfWp4REXAd011nDzSpjTdhuKjJjA93ccq7GP9Bwvory37jW/h6h8c17WXqtg0lJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hNVsMqM/Zl06YA1UDsbLfoEBp+MUQNNGsMhkcq2+yOI=;
	b=tD/jXwYrb1kwN3BvVIWjkugC+5IYf0V0GglKPIJDGzoSEZ6cWkRUVMKuBebo3kYtv4hq
	 7JAhqk/Ruvr0KoYBmHaHTuugqUyQABzgOvBXcNw5091pddcH0VGGQLz3movc3v8ncAMVz
	 xWxWog2MYoiGnZlhYKRXXyKOfelp5CXHVLBknh73Ac7imsCVbMwpa1s+ahz9oQpT0+ALs
	 geo1DvHmt7KIwmeuw35by3+8/tiPn8E6js+pmQgEOcQPA4k+UlpEIWCAspzGQRPnwikeR
	 C+4fL+vrdt8FdLT7xFgBynK6xlYyuh4TOdCj0eyQS+ahJNizf3UM55kd9G5012nrQog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZWXMJ/Pq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C53606A680
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWXMJ/Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05F941F0092B;
	Wed,  9 Dec 2026 05:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793609;
	bh=hNVsMqM/Zl06YA1UDsbLfoEBp+MUQNNGsMhkcq2+yOI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZWXMJ/Pq2FppYsK5/ZcJeNLdn9sVFNmo0qRgJ0LNc18qAvH8ZuDR0B9QBCUb8YZQo
	 SHbpPo5nBgjSifmdKuoiC/nDklgnFJP8N+tAwCX/m5cpZFzsllclli6TtenL3/8aDX
	 Nwq8QFC6bxfT0qKwDD5A2qSo+EWueefgV0jVM074tskTGBbpoIde7eayRk9nS4Tm6L
	 rq9pX7GLesBgxDjO4I4aDzLyjta38wyEZOR+A3ANWYyCKyuiHhG3VNceN3M3p5Wp9m
	 st2ZW/iwuwS7yg4wc1+AdKzfyPeY+/A2OjFl82vzTRFUTVSsZCH1ntVOBCuMYIHu+H
	 /SwQ+5KU20GQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EF9F33808236;
	Wed,  9 Dec 2026 05:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net v13 0/2] tun: fix re-attaching the socket filter
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679360764.1636849.5598879584285960863.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:07 +0000
References: <20261202072158.115822-1-clementwei90@163.com>
In-Reply-To: <20261202072158.115822-1-clementwei90@163.com>
To: Rongguang Wei <clementwei90@163.com>
Cc: netdev@vger.kernel.org, willemb@google.com,
 willemdebruijn.kernel@gmail.com, jasowangio@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, alexei.starovoitov@gmail.com,
 weirongguang@kylinos.cn

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 15:21:56 +0800 you wrote:
> From: Rongguang Wei <weirongguang@kylinos.cn>
> 
> This series fixes attaching a queue to a TAP device, which re-installs the
> socket filter saved by TUNATTACHFILTER.
> 
> TUNATTACHFILTER keeps only the sock_fprog header, so the instructions are
> read from user space again for every queue that is attached later. With
> the inverted check in tun_attach(), a failure there attaches the queue
> without a filter, while a success returns early and leaves the queue
> unpublished. Keep the program on the device instead, run it from
> tun_net_xmit(), and record IFF_NOFILTER per queue.
> 
> [...]

Here is the summary with links:
  - [net,v13,1/2] tun: keep the socket filter on the device
    https://git.kernel.org/netdev/net/c/615814dda475
  - [net,v13,2/2] selftests: net: add TAP socket filter attach tests
    https://git.kernel.org/netdev/net/c/c8995a3d2495

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


