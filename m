Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444021;
	b=dRu9OxmOm8TNwWmO6pYfE44ajTDyhSa68WffvdVjyudbzOxFqHiS9DYr2sB4l5ChwoDr
	 4z1CXA9aFaE8nAc+3QGxjV0fKGqdiXkFCkoUF9LFEjHVOqpY+W+tbpiL7em1ZMNCEzpZt
	 D7HVXgXxzHRHJjRgMaLcRIj6fkUM78x55gN9EJuNuYCg0NqStnzVpKc9Tk1zz+225EEc9
	 wzNNIQS+cq7pls83XoA/0g5J7edqzWZ+JaJXYQTA//BD8t88WNHPeN2DBly3vHVYjOYkD
	 ckoNlMthH0GA+kMtX4Me+k2f2OYefdtoENVXEaxnqg8xROpFkN+lVbmhWQrNCQ2qjPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444021;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UX9ajWZnT9SYJRaMUjN3ILyUnp+2ybPBW5GPrk/JNgw=;
	b=KudaAh5M94g6i25M+HJPA1acu/00Zy1tNX19wkS2Iw+lgkUXarIZxAMpnHAIigG1SxJG
	 DpZ7JJTtWjfW6u2iXaKM6Q0JUweP4eBLWB7rMxSbY/iVpsvy4sWVPkL844VnkV011tRxT
	 Xvpv5s43okuIfnLFIusL3zwIgtLXQmf4AAaoGJxhZHms47jXiwU/8sU3BN/4aCW4Fnc0s
	 zKbB90hO7TBkodAPmUZglL45yFSVAb3x5rd3Cw2tSFkV5HSHRhEi8Daz4nvyfsziPCU9c
	 mtrx96Q0ILYUCNUNRYiJtDSfNkoiNNen4DFA7hWNRqzhyq0ZVYdIBWcecap2muwh3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfLynFle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606AA606A32F;
	Wed, 16 Dec 2026 18:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfLynFle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272441F00936;
	Wed, 16 Dec 2026 18:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444021;
	bh=UX9ajWZnT9SYJRaMUjN3ILyUnp+2ybPBW5GPrk/JNgw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FfLynFleJsui2uxnDMfAUfsGZ42L2sHvdvKFnItIqTE5HglZK1fWpPS8Telq0eTbW
	 mS6F+ARJ0wq/U+ibkQ8ND7qdwIAl8S23ENgJ7OlCfSjKittTp2iDLbZHfxaW1i/J5E
	 NqjFDa3NnuOlJ1ljSHWDsqh0OTetgpLdptf7ZN8QhQ1+q0ymvFyDQvd957Dvw1dtCT
	 veBSnuXywKfN+hVtHDg1gkqzbASBkS5CYX6w0SdFT9PhR7u23jkHln9YM+06wSoZLB
	 KFDtiGDQaip+Sk9D4slR7l5B0xPZGtcVeHYBw50cXSb7/H1qJScaQk8j0LiZFHpUvc
	 KzrZFiLHmu+/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA7A3808236;
	Wed, 16 Dec 2026 18:00:21 +0000 (UTC)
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
Subject: Re: [GIT PULL] wireless-next-2026-12-16
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179744401964.1823198.5261186486428593520.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 18:00:19 +0000
References: <20261216104033.94618-5-johannes@sipsolutions.net>
In-Reply-To: <20261216104033.94618-5-johannes@sipsolutions.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: netdev@vger.kernel.org, linux-wireless@vger.kernel.org

Hello:

This pull request was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 11:39:40 +0100 you wrote:
> Hi,
> 
> Couple more driver things I got and am just passing
> through, I didn't really have time for any reviews
> of stack patches (and nobody else cared, so I don't
> feel bad about it).
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] wireless-next-2026-12-16
    https://git.kernel.org/netdev/net-next/c/efc24ec80017

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


