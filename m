Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027015;
	b=Nka1FC+t6B6y27mr8lNMvHC8pxrC9yiMdfinzyNNFf+jW7NdymrKsw2SJwVn4GIv6s7s
	 QNkpUzDUP8OrR1Y68V9Eq405IKu7cBL7b24MZac0jpQJ1UmG61mMLOVcl2jBMGEHHKw7f
	 Q95DGaOafp5rRSn2ciD6kvHsUbiHeZs8bwlodOtqWITFCAeXnzEixTiJurMYLGRoFbxhM
	 AKZy7vRs3T3Psf95wxfhuQlepkMOmxWeao7LPUHPyM/VDhok+zAfL4v4Vwl0wpL3DhIcB
	 ppV13pOnlMUj7abU0JLyeIx05yKdwJRbFgb0Zo+LFxr6bCSIhd2FQ4KfZ5GIJH6VOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ob4nrAxPpvq3RwpfvEJy0fmRsusu6FoB3eyalQ0nqJ4=;
	b=HpLarTBdf3wFhRAVyGET74F60MdX7Uw0DQ6WnSVXOsAbOkqfUNkMrQbQhmDO2UbtnJZx
	 DylcTuB0hr7AIeOYjKqqptdpv0blTq5EdS6equCr+hDEgq1fJIqKxGbmT/xrk4D+j6zeH
	 ofal8ROQg/BpeHdO3gX/0IVP2EPxKcE9/CeaJahBWIenO1Ym+jJ8P9aA5e+RpBdbUDIlx
	 dsbwN/oUtJcMKc3oTuK50Hlj3CKC711cjodF6tkxOP5HM+d4hXgKLtu9CPxoYXfewKLmt
	 rTwYwdDneYN9MrmN7YeLmLr0UxlvGqNmGK0gtCIaJenVnSfVIbuSQ9f1CCwzGUu0HgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akawoxXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D144606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akawoxXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E091C1F01567;
	Fri, 11 Dec 2026 22:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027015;
	bh=ob4nrAxPpvq3RwpfvEJy0fmRsusu6FoB3eyalQ0nqJ4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=akawoxXXZS5Xy2Mv11QvdW3sz/uzFFesnaiWBJMwyoWprZwx/8xAmoy3vcwhm6ANU
	 +P8UP17uCkt/jd2jYBu7wkfWTER/kcyzWjFrAuVm01tl69O+YtzApVuYXKfs5Gr0Dy
	 fEM1ebsNnjYnq/WcKVaHBG/DqGu4Nj0u/vP5wOiUbe6dlEj7zN03etHuuRYBj7N7R8
	 aBqy8cERQ74zR4dps6ZJd4RbdxgbEeaie9xZu1/++5T1VK2DYbCDcGSI1h6XfyUO3s
	 2I7iOgtR8P2EFBhjexii7L2qcoTDO9dpaSH6AEals8qYTRTXfPFCrtImqfMOCJ3LYp
	 EU8fEZ7zb6NmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CDC3808236;
	Fri, 11 Dec 2026 22:10:14 +0000 (UTC)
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
Subject: Re: [PATCH net RESEND 0/4] eth: fbnic: queue stop fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701339.976783.14486292275700259827.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:13 +0000
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: davem@davemloft.net, netdev@vger.kernel.org, alexanderduyck@fb.com,
 kuba@kernel.org, kernel-team@meta.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 bjorn@kernel.org, bobbyeshleman@meta.com, almasrymina@google.com,
 daskald@meta.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 12:55:16 -0800 you wrote:
> From: Dimitri Daskalakis <daskald@meta.com>
> 
> AI uncovered some pre-existing issues with fbnic's queue stop handling.
> If the idle wait fails in fbnic_queue_stop(), queues can be reset with
> in-flight DMAs and completions. fbnic_queue_stop() did not wait for in-flight
> xmits to complete before tearing down queues. And fbnic_wait_queue_idle()
> waited on the wrong idle bits for Tx queues.
> 
> [...]

Here is the summary with links:
  - [net,RESEND,1/4] eth: fbnic: restart queues in place when fbnic_queue_stop() fails
    https://git.kernel.org/netdev/net-next/c/40d46c4ea2a5
  - [net,RESEND,2/4] net: add netif_disable_subqueue()
    https://git.kernel.org/netdev/net-next/c/2bd6e62feb74
  - [net,RESEND,3/4] eth: fbnic: wait for in-flight xmit in fbnic_queue_stop()
    https://git.kernel.org/netdev/net-next/c/45a162941144
  - [net,RESEND,4/4] eth: fbnic: wait for both TWQs of a Tx queue to go idle
    https://git.kernel.org/netdev/net-next/c/b46bd72c6316

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


