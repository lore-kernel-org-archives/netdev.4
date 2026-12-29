Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577413;
	b=dFD213pnInk7i6qEIf7Na2gAj5kfbNw1uDn+RmOuVN5cR5evEEimDUlxCzLYwtJxpWtM
	 83DTp6DWi9+fiaLdE+Vk5923vuvTEUPXMp7/SK8xSmr4wcmtp7cwYxx+Nwn5GDLn6e3IP
	 mAjdjUKffFHw0v5nG7qss9Vqif3yQ1bmUAeZoO4oI6YzbGXjE8qsuOSRkDrLS2/1n3ha7
	 5bQUdsW7XYkxX9vJ6dzrqmpaIKDU2CFQbWWGRTkahFmcJqMNjS2CxvVd776GyW/A5mrih
	 /ws0jGwEauovM95+lOf2jXidLHzz5J0EZATf59i8hZoCIgzK0RNP7IMimmN0JldF1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577413;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yUyNEt5eQQP8jb/cOjVhhafresfFZAUlju2SxuFON28=;
	b=p6521bpj5YyurQ99kSJethP91t+xc3VLXuPnj3wV9HcYVMJrfpwGU+xH/2/2uXfDzkVc
	 oaf0+Lk9XkcsnkLXOOB9a2e5F1+SYMfwSGprVSs+LGZ9ixS1HbV8Xi+4M27XmmeaND04D
	 lSrWrx0h9A1sIVDTYaCX9OzicdV19qeESqoHqYYYe8maY1HeGJiSnhF4v3eDFI5yWaQRk
	 aG7aam3qP7JVvm6x1FHcZfgFkX+MGkeTwVqOvQfegVQPkmrcQtjthgnGpaaRmsYK8LnsO
	 3ADIb0FdbrUCUItk96PtoZImCa23yXwYAEz4wY+223Iqyr57kkT8Lop5PNCxQdPwVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmEYFaGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E93A606A685
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmEYFaGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1C71F000D9;
	Tue, 29 Dec 2026 20:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577413;
	bh=yUyNEt5eQQP8jb/cOjVhhafresfFZAUlju2SxuFON28=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YmEYFaGCrVrkFJ9KhlnYbryrgRecL0QUt+sEVZjuNsdFW+USfB09JgO2Njfc7Y5zj
	 Z/q7CdvMha9IFRDP/GxonnGAR14hi+BqjR8pjRkQpMhgLOUSudet4Yu5eY/khIZ+Zk
	 ouIk01pu4qDaE+S2qtzNl7TGxng8W8Q4WXuPmnS5hJs8xIssghLyZJTPH8PXfbAXPN
	 yu6brxznCR+SH7unA0VN9YHGCH8UAndw5srqIU5OdYoC9FwKqjT9mAKYfJoN/PxvVj
	 01VoWzdGDczSjSMCVb0JH+brGU4l/KTaHpJijxFF6Y9ppSddOqEFLwI3rxHLdp8WPe
	 uR6jMsjaTRyuw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3E85D380820F;
	Tue, 29 Dec 2026 20:50:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: cls_api: erase block->ports using
 insert-time
 ifindex
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857741179.3055600.15396504248190133097.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 20:50:11 +0000
References: <20261218052448.2344143-1-xy@heapracer.io>
In-Reply-To: <20261218052448.2344143-1-xy@heapracer.io>
To: Xin Yi Hsu <xy@heapracer.io>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 05:24:48 +0000 you wrote:
> tcf_block->ports is an xarray storing non-refcounted struct net_device
> pointers keyed by dev->ifindex. tcf_block_get_ext() inserts an entry
> using dev->ifindex, and tcf_block_put_ext() erases it using the current
> dev->ifindex.
> 
> During a network namespace move, __dev_change_net_namespace() calls
> dev_shutdown() (dropping the device's Qdisc reference via qdisc_put())
> and then updates dev->ifindex to the new ifindex. If another reference
> to the ingress/clsact Qdisc is held across dev_shutdown() (for example
> by a concurrent unlocked filter request taking a Qdisc reference in
> __tcf_qdisc_find()), the Qdisc is destroyed and calls
> tcf_block_put_ext() only after dev->ifindex has changed.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: cls_api: erase block->ports using insert-time ifindex
    https://git.kernel.org/netdev/net/c/31739389f260

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


