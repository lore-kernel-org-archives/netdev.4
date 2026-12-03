Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300407;
	b=JDTUOkKz2XmOjv6sgcDlqFilmcPN4TA+RuQs3HkvjLiyNt6repw77tesuWEVcACasow7
	 S2LPIrez1zOs+KMsvXpBBCVsN17eRclvmfJzq0N5NfeirvRWKj+UGzT3P57VAcm+uMVj0
	 30m/Gp3Sa/lpzeGI4dADHeAK56ARKRwacTHyIh7wsAVtwHyQdXkbetzQmBi0/MbkLuVEB
	 5tQ8N4/N6NlI3tYEQCBp+jIPvqy/BFpTLD6a7veZoJXYi2mbtCIynJSyQEpuWd0WB8P1S
	 pD6Ak2tHB4zR9mWLnyMtWZJxI5MkD8OKL97XA8EEvvEAZhEgz7oxvi/poOu8ERsIpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1cXURqUFdUUKIViiUcusbXU40OO9v/r0+Fb45uqkniI=;
	b=bSS0pJByRraLxW0W78WbGxJ3E1wclhm5zafmzNRjiynp/rCbVdyEJKtJ4ch8qogBDNVR
	 POGOLTovoWyhKWy2zU0us1YIMQmCoDVcbUJVZkv+d7IiLqo6Jyu2yMaNseaFToBq+9E1j
	 FCvcx0kwUhfwUtUxJuLyBIAU+9Aflc5UldV813ZYIQbeAGypQiVoPgLc/gwQmaC+2WRv2
	 DQ/umnA1vgWqQ00qvm/zwVtNwKfcTHoBeH6FG8ICc7CMuzEWE7oS8VTa2cv39YfuxHgd6
	 9hx24nAzDGivcyiU2t7qZlXd9gZA4McVrSlHVjEVzGtsj6o7KFZxYhr/CDFNAYGJg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1a2VBhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C96606A333
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1a2VBhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4038A1F00896;
	Thu,  3 Dec 2026 12:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300407;
	bh=1cXURqUFdUUKIViiUcusbXU40OO9v/r0+Fb45uqkniI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=o1a2VBhy2vbFSHsOmu+QZTThmFUtRuzKmhk1A3lTFAzRs0GWu73LLvvzeXnzT/Oay
	 dG1r8gbqbvtBzU49s4fhUhiGAhPZqmst7VrTx5mKol8jTKMBHE3d7wcKJlfjDj7Aph
	 aZeNBsGBxuJAYzzNwf/+oEAdZP8DtjRK/EpGtSzh9oNkG11ogqSk21P4vUFiHR/I+m
	 fgOiFa/kNQEdTijVsNviwKYxYqaljqafO6gY1qlW9Ghe2N3PMhNMWggEM05L5duojp
	 jvesljWsjHTokf/LwZQ96vO85RchaUaG3M+h/o84IflG5iZdAEykFz9weuTVyHslLe
	 5RBljgX8Y923Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346F538068E3;
	Thu,  3 Dec 2026 12:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/1] switchdev: fix deferred item flex-array
 allocation
 size
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179630040600.2583897.18430160668201294063.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 12:20:06 +0000
References: <cover.1795576931.git.caoruide123@gmail.com>
In-Reply-To: <cover.1795576931.git.caoruide123@gmail.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, ivecera@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, chi.minghao@zte.com.cn,
 vega@nebusec.ai, caoruide123@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 27 Nov 2026 14:20:50 +0800 you wrote:
> From: Ruide Cao <caoruide123@gmail.com>
> 
> Hi Linux kernel maintainers,
> 
> We found and validated an issue in net/switchdev/switchdev.c. The bug
> is reachable by root with CAP_NET_ADMIN. We've tested it, and it should
> not affect any other functionality.
> 
> [...]

Here is the summary with links:
  - [net,1/1] switchdev: fix deferred item flex-array allocation size
    https://git.kernel.org/netdev/net-next/c/ffd713dc3736

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


