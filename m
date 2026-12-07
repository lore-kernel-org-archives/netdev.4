Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616010;
	b=ne1Y1wpaleNop9ueHZSGvBOHuALONBu40ZC++3ogseMt0OrVwvVlu4n9RP674gG4ln9m
	 87ExITricCKPISG2uwWU3SvdSKgWO70nFGb03iRNIqDuaLeY5YfJ8Kt29NSMsapsO89fx
	 CYYC7lty6ykNqoEjgheofnB7zCbjrdmxxckfeWukCWnMrIjPrf4KF82hu7+Ugjq2wmpJE
	 kamBZZxG0N8r0tTTklRrVnMlixJANaVRvMPKL0jbDxbMIRX/5lqp6if+hCiH5WIpNH38H
	 CHaLK5s/OCM2JQggffZQa0Bate8MLqWySQ/YJAVPzwbo6G3TEOZKbWQmGsOSCO/KdNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FtpJH5LPfCgwsksEnu5YCDEzFvM1G/G90+FpBC50lRM=;
	b=p18UH8NrWo3fIlAtgSMsioYTF6q0P2rUKQ8vaQ5J1sEg8JY16rpMu9PQCoWUb+k81lws
	 vRXoXQcIDdY/JLSB2Dge494q70fy7Wp77SeV5fd2efvOW0N0JjeLiVh+Oq8mIrwLOvYXS
	 LsHjoI/GOg6HtXT65IiXq77gRd4aFB82Om8k+V+9yCu6x/wbkYkFxsnIJNAgOqHk67S20
	 tmUgfZvFg1bhjZjFYHOCO1OHB48FoPicIP8qOhFBMbv4kSFHKyt6ooYev6ZeD7VUmDUiL
	 5Z/o+E0sHwBhBF1gmiz46ETV+JPtE0Njlmcx3EJtICqeB6wt2jYYZRo5DHoD2/UeYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUTkGwYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C84606A682
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUTkGwYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12761F00936;
	Mon,  7 Dec 2026 04:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616009;
	bh=FtpJH5LPfCgwsksEnu5YCDEzFvM1G/G90+FpBC50lRM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bUTkGwYTrY8xBbOT3/vJdScVh2HhYrDnZK60xilZfkBJuWki7MY90bB+dZnjRR5Ff
	 dhF1UWmv0p+w9gUy8aXSGFsOyOEBmGiEKwOx0to7KYbXK9xHMSyVNilaUm/Ex1+/by
	 /YY68LLVt2GGQLWTY7I/BgzlOyPyIkVMSMi6/YoPG1M5Xu+iln29fkMO5rzaKj6l1/
	 7Yt0tb6dGCip0k/ohL9jFd5vnvRvvyu9VjABtZWSRHGO6vY4rxFiRXmsDopvBI10GR
	 75JiR8uU0HTt2MPtClxCnB9ylZ5WeGAQ74msd6J0jcrhJlO0AuBBz/GWnxL9CD5KBI
	 mQvkTBYzRLbPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC53808236;
	Mon,  7 Dec 2026 04:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net] cxgb4: reject zero-length write to the MPS trace
 debugfs files
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661600815.3378009.7710353612251603.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:00:08 +0000
References: <20261128-kbug-l007-v1-1-1ec16a441e68@illinois.edu>
In-Reply-To: <20261128-kbug-l007-v1-1-1ec16a441e68@illinois.edu>
To: Weidong Wang <weidongw@illinois.edu>
Cc: bharat@chelsio.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hariprasad@chelsio.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 28 Nov 2026 21:17:06 -0600 you wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> mps_trc_write(), the write handler of the trace0..trace3 debugfs files,
> only rejects writes longer than 1024 bytes. For a zero-length write it
> allocates count + 1 = 1 byte, copies nothing and then strips a trailing
> newline with:
> 
> [...]

Here is the summary with links:
  - [net] cxgb4: reject zero-length write to the MPS trace debugfs files
    https://git.kernel.org/netdev/net-next/c/a16891a6c2f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


