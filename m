Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006611;
	b=sPnJfpl5nmjATi185kzjNTKWdHqxeQjTqWomTX1A2RdMSGA0zvqAaB5xbqe/PtTd+uXG
	 IB1biCch4jTL+OBfgRu7UzC1+uM5BKTTvQ9BNg/1/0x2IWIX3D6EPEe9KWBdyENzRJ1zF
	 Sts63IlR4fsNl+g2LCKHVB7j28r9+eYFQWXuCaROWAlITnoX80bFgyY9dNHltkzCa1p8F
	 N8tsazMgAv6ZHSHRiCLcyj3oEnRBKnDxUn12riUli7l6uTdfiC8i5OhdxIXoFLja2MAvg
	 zkn8Q1yXF7XlGmZtoUl0TQLknU3pdYS2bP6om8xk1L6xUsFuvgSXCSE7NWasxz6NrCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OPjUkwNwq+ZZAZ2/GOeDHgFV+/3qGfWZ3Sn8QjZJoPg=;
	b=IBnDPVxoXMf8rTqmFV29tqq9M9lMglNoHoWg2q3LsHC6ALSw2Lw0yP5OCsoQggITUaUi
	 pqZvCy9LL3AyKoNB8Z7KFZKine4plN60Qs2BI1/UHlZfqdFNPHOM+A049Qtha5pBvoJsI
	 HzmZtYix+mHdeIB11yl9wJ5HJEzqhgDaGVDSoHTpwkGjky1NwWqqPUZWiP/O/t/vc0QDf
	 1jrb7hFlu/CLRneDHfr6RaB8ijFRjjbvAu+E7YRH52zXpOO7cxVnVMlgxCE15BpkzNuZs
	 FZ6GXDQ3l/40e6OmJDlQoEDCV3+1qeuIfUkyvRbomG7sNXs8UVfNHp9vjuJ5vS1TQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K0NN3/R7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14611606A687;
	Fri, 11 Dec 2026 16:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0NN3/R7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0DD01F01566;
	Fri, 11 Dec 2026 16:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006610;
	bh=OPjUkwNwq+ZZAZ2/GOeDHgFV+/3qGfWZ3Sn8QjZJoPg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K0NN3/R7LyDECZq1Q7p5ZFl0oaiEK0H8N3fKWCRvkMLc7aTIsKFpF7bxvaLJIzx2Q
	 +qsMpysnMwXef4kxZb6TWY8/Kmf7w1Bu4DjYcb0lNjtGGEjefLu7m96iwcfxjB3R20
	 YphbhXBJjg0U/f9PtUirjiR0LzS49RNBO+D7yZW6ly4uEaWyL6bFwoP3O5EgXo+RUZ
	 t+59fjUaNKyeY3tJjVyV2WQs1b9El+tJUMVWYeWKO46cEAADVnUqisGLTZ9EYcU8Ej
	 aPWQHn0PfBqMfikYcmAlabYSwQ7bKOPH+kwkfbIhKozoLnubE3zmRIDs/BEqVxKLZg
	 SGc1XdHI9PZhg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B6A391B055;
	Fri, 11 Dec 2026 16:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: qrtr: ns: reject BYE from local sockets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700660965.784872.16291291409415663431.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:30:09 +0000
References: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
In-Reply-To: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 benquike@gmail.com, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri,  4 Dec 2026 09:17:27 +0530 you wrote:
> ctrl_cmd_bye() acts on whichever node sent the BYE. Any local socket,
> including an unprivileged one, can send to the name server's control
> port, and a local sender's node is the local node. Such a BYE makes the
> name server delete every server registered on the local node, announce
> DEL_SERVER for each to the other nodes and to local lookups, and free
> the local node's record. The services stay unlisted until they register
> again.
> 
> [...]

Here is the summary with links:
  - [net] net: qrtr: ns: reject BYE from local sockets
    https://git.kernel.org/netdev/net-next/c/955ca0b401da

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


