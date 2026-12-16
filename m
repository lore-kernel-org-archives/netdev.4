Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393616;
	b=GxLT7syMvsZRGBlTsAh8n2UaWoFMtJUNGQn7Mj9iX16l4VAWBQpi/xIyuskqqWhK3x9s
	 gOq4tnKpx9mr3GYhWl04/EAfaeHcmQX3g+335VXdfYNOqFxfgvC6E+TVMl9lVLsEYLeo2
	 EVcp90AN2wgzjyI0pqGtqWZYqyEnpTaAvwhWev7FEJz5FuqHeOWQau02IrxuOSbvX/FK3
	 jZOOJk3hP8wicr2l9F5ZzRUu/0wq5r/6ub4YlBu1o0mx9jlvkdV+nWYrPntX1ZZGQVJmx
	 JDyATpYDAfeSTDxju/3+FYCz3p3/GEpd8UySua1nG39RIbm682awOdx/NhJFZr01Tqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3SND2AWpuiGB2ISD8QM24ylQ4uaLXqbGUeireCkpAtU=;
	b=gPm3gyhkdwt+//6FoedPq6IgxdBlTQr4wJiAB9UgED1JOG1MxYDwI5H5LO9cgCk6ilQy
	 /WU+MQyi7x3VPuAoH0wTdqBeAM5mDB9eNJ0XWBm9Oe2HoAi/T6pJilQ+tQ5vS0hyf7xP4
	 uTMX47u/kVE1o0p8gCjC9JVgmgXAwSMJhAdfftjYia1O45n8GUsxtR9eqbE6hdhY3Xbih
	 qmQYSBJNXOJ/L+X9fcSiRgiWVhn9nNHoGH8fH84GX+GsS2HCL7+4R1Wted3wkOCyR73n5
	 1oNYd1SJ+1NC2Z7S1pxaUcwv3ghS3cWwS6ZBO51BIPfY8K0vcsXcwJA9Pq5CwUk56rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U2/UeKfU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC16606A32D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2/UeKfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4221F0156D;
	Wed, 16 Dec 2026 04:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393615;
	bh=3SND2AWpuiGB2ISD8QM24ylQ4uaLXqbGUeireCkpAtU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U2/UeKfUD+b8zu2lxsqenU42k57rlCqbE+AbIR/1B4U1doBsca3LrVKf4MKthIa3i
	 bQLeGiuO/FdnUUrDmx4dPc6VL8YNNMqcJSCK942NjLktY0tJescUK75wopHbj+S1bK
	 f+XMxb522mayESxensn0irxHssg+h+/GMmBnICWxUabQ1TdchkOxB65Btb3CM85Gtx
	 u93hhYMh4/2R8FKs1QZ1Co8+S58N7lszQYklaCf1bQujtNkGrnZLX+aUZPekvS1DVj
	 QIjjmE9cyCuOc58p1NW8Gh/ppisjIGpDh/BmP94sEDJ3sjG74bjpPRit+G7FMPBAhZ
	 wP4H4vxfRJmmw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C6C392ED48;
	Wed, 16 Dec 2026 04:00:15 +0000 (UTC)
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
Subject: Re: [PATCH net 0/1] tun: disallow CAIF and InfiniBand link types in
 TUNSETLINK
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739361439.846116.11384818008150302616.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:14 +0000
References: <20261210013223.3467998-1-jamesburton@meta.com>
In-Reply-To: <20261210013223.3467998-1-jamesburton@meta.com>
To: James Burton <jamesburton@meta.com>
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 9 Dec 2026 17:32:22 -0800 you wrote:
> One small fix in drivers/net/tun.c, found by code review against the current tree and confirmed in QEMU guests (reproducer sent to the maintainers separately, not to the list). It follows the two TUNSETLINK deny entries landed in November (968f2b94a596, 0a3778b93be4). The patch follows as a reply.
> 
> TUNSETLINK ACCEPTS DRIVER-PRIVATE LINK TYPES
> Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7,
> present since ff4cc3ac93e1.
> Description: A TUN owner can select a type whose consumers trust
> driver-private state. An InfiniBand-labelled TUN parent caused an unprivileged
> NULL dereference in ipoib_new_child_link on current mainline. A CAIF-labelled
> TUN caused CAIF notifier state overwrite followed by an oops in
> tun_device_event on Ubuntu 22.04; CAIF is removed in current mainline, which
> did not oops for that sequence.
> Reproducer: available, sent separately to maintainers.
> Conditions: Unprivileged user with a user namespace; CONFIG_TUN plus
> CONFIG_CAIF or CONFIG_INFINIBAND_IPOIB loaded or built in. CAIF ships in
> Ubuntu's linux-modules-extra, and IPoIB ships in the RHEL 9 kernel.
> Suspected location: drivers/net/tun.c TUNSETLINK; the historical
> net/caif/caif_dev.c notifier and
> drivers/infiniband/ulp/ipoib/ipoib_netlink.c:ipoib_new_child_link().
> Proposed fix: the public patch extends the existing TUNSETLINK deny list for
> ARPHRD_CAIF and ARPHRD_INFINIBAND.
> Mitigation: Disable unprivileged user namespaces or keep the affected optional
> protocol unavailable until the fix is applied.
> 
> [...]

Here is the summary with links:
  - [net,1/1] tun: disallow CAIF and InfiniBand link types in TUNSETLINK
    https://git.kernel.org/netdev/net/c/f6e87caf0e30

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


