Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179207;
	b=QXf5lajXzPg4AsJlBsdshk+9pzi9VrrVajsrFXAQXjfDknKUuTt2DfET74JjO8tNDW7O
	 WENT61J66hDBxM+kYNf+uchudJvnpiXFE7JJIWDyJU5oKe6jC9+PbcrnopcpUo7+4Vhj0
	 pXHo64Y2msGIufdhro46CNX4Djy+JaXtQdi+r/d2xiPXeDdUb7q8PVLMdVOpI1eOefzya
	 KGyxHXY85C3Xo8ZO/cWuhjp1HDhaHX1yedIJ1y9NxRwzrNVb3Kzik8H/VUYNMKAfgXydV
	 Bd57ZVf6Jbj+IZgQDyAlmhV6xBARpaSd8hv3O/nHo3j6dTkcngXH/pBO4l7E4Uzz0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=k29n6he277C6dsQSs9/gohYWSe0OcG5YwIGjfmkswVY=;
	b=AZeaDGZAmK1sm/NQYBsOOiodZa/hIXpaGlCRevOE7nUBmRHVEKtwgtmhPxgYx850V63O
	 QCvQ7+2jJzM1tMp5wVkHpo6YcYP6AbvfHHfNlovBEIL5zbrkvyjjCdc1h1hGO1sB4w3Ll
	 oYhwPZB/kuCyS+xiz5jkwCWbXVo/HocIFE/GhnQ01bh660lmk36Hp4GUxLFlK4EhAfmyr
	 METcFzlnJrLSmrfTTR2E4n8QyV7vjinTk173fCUMa4kqJIxkj02zACW2UQqlpKPHi+Y/K
	 2Ufb7aLYDSRsBwUt1T4J9OOVl2njBSO4ho0c/0mzn6IxRI5IGWa7aS131oOQDqPJe8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1vgTn+d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD718606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1vgTn+d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DD21F00893;
	Wed,  2 Dec 2026 02:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179207;
	bh=k29n6he277C6dsQSs9/gohYWSe0OcG5YwIGjfmkswVY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Z1vgTn+dC9v/oz5MUXyuBcOSG5DJXBXcDoTLXkqic3YCCZQrh20ic5para39D3Tmn
	 30V+BrxibiVbJDPVDydw4EmfPvkZk4B8CsN6PUTWAssuuuBfVXVR08oqVYMKNZrpRZ
	 qM+ptzDfXRGwmMR2T2Zco+Oy4fsSJrT3oUkxOLd01lI64jCEbwg/kdsoAPpDtKXoJ0
	 cp/QuXUCcR0Lv0ccg87zNhjjmx1tfjWht0gV5qpXqADpD62zTK0lPrKcji9mLN1Lpz
	 pNle+Pk6SVthEvGGyIy5MidOhRJK6FQHtyZ5k47Tms3zqUPDQW6AP5BuN/tkTYks1N
	 qVA2z742uuETQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71784380821E;
	Wed,  2 Dec 2026 02:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net] dpll: send the device delete notification on the last
 unregistration
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617920625.1132066.5275624165450036397.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:06 +0000
References: <20261125170234.294969-1-ivecera@redhat.com>
In-Reply-To: <20261125170234.294969-1-ivecera@redhat.com>
To: Ivan Vecera <ivecera@redhat.com>
Cc: netdev@vger.kernel.org, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, jiri@resnulli.us, davem@davemloft.net,
 milena.olech@intel.com, michal.michalik@intel.com, saeedm@nvidia.com,
 tariqt@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 18:02:34 +0100 you wrote:
> A DPLL device can be registered more than once. mlx5 does this when
> several functions of one NIC share a device. dpll_device_register()
> sends the create notification only on the first registration, but
> dpll_device_unregister() sends the delete notification on every
> unregistration. Removing one function then tells userspace that the
> device is gone while it is still registered and still listed by
> device-get.
> 
> [...]

Here is the summary with links:
  - [net] dpll: send the device delete notification on the last unregistration
    https://git.kernel.org/netdev/net/c/adaec0098d5d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


