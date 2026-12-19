Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707420;
	b=5G23VOYQEtc0k7V3xygMruLB1lBTx1duITXlFREuh3XhT5eJw1EnC00Ig3RD5f+kXZm4
	 q8VGOvzZ3dU7nGFlZbpDoGqsgOnQaH1QKvHBHIqbQkU3Pe05jF0fCNjfPBa+3NjPxjllN
	 5gi2X8/DbLNARS6IIhV52MDjLUP0eOR9aIAxgPlMG+fm7Q0ADkrI5b+8F3ww6aIW24++f
	 MRfEu/lAmxwTZIcfDFK42Edpv+2yChQdZVKS5s/crMpRZrD/HxLZwR107Rlc34srhfTOs
	 rGNti6lIVw841EXgZl4AuEi/ALjpzQw9yRRsdZA/1KE5smKDwvsQ1UOOKA1PLypIUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707420;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/kWXZtDNYgEoROwUXFkve+HjKHgGy13F6Y5rG2fImkk=;
	b=4W/9Rv7HruEC85q7E7m2jsyoo7AONTKAcMtbTQd13YEMCIlzPn8qVJXFLnkSXldyX72c
	 XDHy+xY2wg+opNnLgTmoVp0S2OBn/PjwbDeXfrDNvgQRNEFHjEQn9WkRUkiIS0BfSGWVy
	 d9cdIqBnUP1t7smtFkRqARsiqo/iOBXneErzjF6wCa7ZktNfrX4Ayqqpno41OcI0ndhgh
	 GcTTi1ggGAg9yN7ZgSvqXld5/M0FQqY0g9BoSx0NQ4X1xf26atXCcNTJdA7Z/STaNWE3+
	 XAF8s7aqGG8NL2GRfYxAKsJF9exj4bDI7SEXiPoHrKO+DNN4I+AG0PzWmSRFg9mmhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H87HFXme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D19606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H87HFXme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3BFE1F000DB;
	Sat, 19 Dec 2026 19:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707420;
	bh=/kWXZtDNYgEoROwUXFkve+HjKHgGy13F6Y5rG2fImkk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=H87HFXmeGC8srT0ywr1OutKNUwwBiHZx03LlCG2fi/A/EWXO6jo6IUh3hFo6MrwAx
	 Iu0P2QJ9M3Pt404yweaFpzDIxkk/IAmo//ZRbQxYJnOP7AywY8mm3ErEt0rqXW4Dnr
	 1fKPzZvxEwXQlR9pdMX7mrZqSR5maJUwD7Cp8Y4BGMRkUAhKHQZETyQGdC9lRmeYGI
	 +7VacjIj3+h3yXrnEheMDrajnifaR+SXx5DV1UUJaKhB3JlNqGO5NsINdixJSCZ5vI
	 z4s4YyIl9NWeDaJW80YPI6PdLdLbX5PytqUuYud2EmpRhPvepqV1JWIYhridu15alJ
	 WfsTsy/ZW6I2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D4039D0C3A;
	Sat, 19 Dec 2026 19:10:19 +0000 (UTC)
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
Subject: Re: [PATCH net-next] netdevsim: fix use-after-free of peer cfg in
 nsim_start_xmit()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770741851.2441635.9483488598030815134.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:18 +0000
References: <20261215145120.3617490-1-flashhhhha@gmail.com>
In-Reply-To: <20261215145120.3617490-1-flashhhhha@gmail.com>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, michael.chan@broadcom.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 22:51:20 +0800 you wrote:
> nsim_start_xmit() reads the peer's HDS settings from peer_dev->cfg to
> decide whether to linearize the skb. dev->cfg is protected by the netdev
> ops lock, not by RCU: every ethtool netlink SET, and ETHTOOL_SRINGPARAM,
> copies it in netdev_reconfig_start(), swaps the copy in and frees the
> old one with kfree(). The TX path holds only rcu_read_lock(), so a
> packet sent while the peer is being reconfigured can read freed memory.
> 
> [...]

Here is the summary with links:
  - [net-next] netdevsim: fix use-after-free of peer cfg in nsim_start_xmit()
    https://git.kernel.org/netdev/net-next/c/a4cba93ba68d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


