Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301213;
	b=XrSbHmbOwKE7PsnJpDF4KZVxkrZp3uKHL+0TG+J/nUTYbds0NFamRCsXYaPO6foFD65Q
	 E+RRd+lZo5ZNEyYHRusQ42KydSiRvjpISHiDmFPFHpn/YekANFBEsHOeO3RyE5JkfAwsY
	 uR91VybkKv20E03Wy4o4kRI5h2X+Lu4ePvwly+C1E1ihmavfCwuZlWe0SYT4XC9VfSKia
	 488I8HoFI8LzlLMjlKS0HgNSX9vGn2oVtkNQM08jwwLcYcb0RCoBor5uGHf+TUIItyzfq
	 9UdCfR5G3ERzvhfVUsXnaT4/74j9C4JNJizqFP98y6LbqtazLlSa3xY3pSo8udXC3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KImc/XnTL0Pvh4gIVBbfUALh/3dYq72h8nrE/Vg0DIs=;
	b=TghPHVt5SZdbPDHZOQmpOAzwhdQkpw+cFfk44j00uQ67fnhpY/7T4yMpReDKSNxhPTGB
	 Rk8pmd+Aczk6lDs1ahSCr541qtfYQ1tnHPWedzFuShd3g8cTL4149j7DqgyDu+zfZaZ30
	 9kh9p1fMxD9Nk2ikqn+uwshYfMY3xJRNKpgFEmMgFrgvMIf9N5cjYz/b01A3vnePvQbKn
	 3FRad7hEbiZ76C70Q+rCskJNiNKZIBoFWVQ1GLXCyRnIEQZO9aUW1J/2+CAmonHyqey3Y
	 z2egogEnZ9PyeFHjoyFjovPCdd1DitQNDXtzoJ73CQpMZ2H4Dm1EsoHe7BV6Nf3KdmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/ugtFZp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9C6606A321;
	Tue, 15 Dec 2026 02:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/ugtFZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA461F01564;
	Tue, 15 Dec 2026 02:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301212;
	bh=KImc/XnTL0Pvh4gIVBbfUALh/3dYq72h8nrE/Vg0DIs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=l/ugtFZpeI0CARHr0n2P6FgvpW0QjB7X+k5EEZHT+yoPIzDaL28mW+YzTYWza0XpX
	 b7e8hjHBp3X22Q3l5b5BrZiQ+y6IYILoM0AkQttaed3pXMY6K2NWF7cbS8KKSTw1Dx
	 J6DfYS6JhrnldlLpXC/gwd48rh9DZAAZmGABA3AOVpVhhrHyosxn08g0ECbwFRkwiy
	 LyGe1tFptXQBQNyyOOYbo3vGIW4tC3HhEzLxrizTqXNW/CjnGh1NUmi/vBV00UW9J2
	 Fpx+MKmYhM1IfLtrC4R3xN5ACeUb51azr8Boe34YYpvViA1ii9qESWOpW7S5hDqYC7
	 GER6KQ0CBpg0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BB13805DAD;
	Tue, 15 Dec 2026 02:20:12 +0000 (UTC)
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
Subject: Re: [PATCH] net: qrtr: tun: honor IOCB_NOWAIT on read
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730121139.3801267.5087255777648248060.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:11 +0000
References: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
In-Reply-To: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
To: Jens Axboe <axboe@kernel.dk>
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 07 Dec 2026 14:33:49 -0700 you wrote:
> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for a packet, and set
> FMODE_NOWAIT on the tun file so io_uring can attempt reads inline.
> 
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Eric Dumazet <edumazet@kernel.org>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Paolo Abeni <pabeni@redhat.com>
> Cc: Simon Horman <horms@kernel.org>
> Cc: Willem de Bruijn <willemb@google.com>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: netdev@vger.kernel.org
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> [...]

Here is the summary with links:
  - net: qrtr: tun: honor IOCB_NOWAIT on read
    https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


