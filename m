Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965212;
	b=MaVexx+TsRp47g7uI1wU9XL1w6nb24ILh1HOK5tFKBt2Da475/UYgle+b/JqMIBX6lwz
	 G3w5xDDWYknyHzvuqcmbwIqug/D9cvSFMCYEW/SsKgr/GFjRcz48wKXEa+Mz9c1QbJG2Z
	 0We3/R+w2msuqYquIogNoprM2w3mUZvGypKKl7pV3KTKEdYP5DwL4csmHbc5s1/5n7shj
	 Nj32jv/NblRJ3Zv7Azt6WtTQlwnR9JvF9yAtONbizZxdeOdG9NQtFf8FC1yL9jy2FCnLg
	 ZGpx1HxBg/RpDaznRJSvWYTor8kp5cBgnUkzKKD9xxXuXogjhsTS4d7mTClpwGO6vgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965212;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=l6Hzt2vZ3ClPSFP2T/YteoxCHIaV8i/ZoPlN8QXZ9SA=;
	b=WL98yvQ1u7Si7b7iKTOz1uhbukYP1FK1qvKmOL+aTQOwwJWKY5rsFwtWq8Weiumx3Far
	 Bp9i5JehDAORSf3uE3uNfk+Ik2CYIjPEnymK6nKPAWAstiYej0P7lr/BdJebWINRu0LJR
	 QjOQCrY7Jp4c/LaT5Csf6k0yuCcrMUwdZhs0Tzyq8OIm3zbv0RZ5koMhTwMKnU5fvUWrd
	 j00MTi6GZLSmIAYnftp5Ep87wSjF09TcKeNLrvu8nY2DrY6nxGJw2N942Ifv1Nz/dKXQM
	 0EqOa5WIMIUkCcvfPBHXH439Tl8rdsEvFH5Mb6soepW+dcO8DSk4GNPRzYNvOvqH7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3UDjI7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA0F606A33A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3UDjI7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631A11F0093B;
	Fri, 11 Dec 2026 05:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965212;
	bh=l6Hzt2vZ3ClPSFP2T/YteoxCHIaV8i/ZoPlN8QXZ9SA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=f3UDjI7rI6urG4HJzKkz4I674c9KC3WEBG7ANosxCo8aA/YEPFxD+lYglT+EFKzTs
	 Ul1yy3gQgnYnkP+FN+OQJzNFes4ufbLEqd8U3zSvxs1MxyBawPDoEp/J9XkuQjKtQu
	 AObOAaoXx9QjKZSWgkKMpp6HkXARSyMCuPNoQtmiiZbGq+UvqxcYtzMfEILwAwnm48
	 YCuW00ReyCJG/PFC+2Tufto3oeITGhIQerU1SYJjOOcfKVMMejst3G7CtDStbCj/yM
	 +WeaBkuObSaZjbHzm5MmZ6O/qsqqFDZPFJ6ZHdGCbluJi/svO2SxdZEIoOIH5zkEZ7
	 W/NDja76YDzlw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AEE3800449;
	Fri, 11 Dec 2026 05:00:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: htb: keep dequeue start in the active row
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521090.4077431.10489752817069438799.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:10 +0000
References: <20261205-sched-htb2-v1-1-d29d1830114e@certik.com>
In-Reply-To: <20261205-sched-htb2-v1-1-d29d1830114e@certik.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kaber@trash.net

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 04 Dec 2026 20:27:14 +0000 you wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> A leaf qdisc can drop its last queued packet from its dequeue callback.
> The resulting backlog notification deactivates the HTB class while
> htb_dequeue_tree() still holds it as the start of its scan. If another
> class in the row is not ready, the scan cannot return to the removed
> start and spins with the root qdisc lock held. An unprivileged user can
> trigger this in a user and network namespace; a KVM guest stalls in the
> transmit softirq.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: htb: keep dequeue start in the active row
    https://git.kernel.org/netdev/net-next/c/23f91f156659

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


