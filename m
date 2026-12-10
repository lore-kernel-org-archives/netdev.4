Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869821;
	b=IQkVjuEH/5WT2O+QogtTbFNP1uKMXkrr8zw5/L/Fh2ulR/3SDG7YfTZEmUrCLWuGAJ9X
	 zz16FFCzNAXMU7mbQxeP2BlXTOliC3XbSwAgAi8OgBMyJM/yvdadTn6TAF5+n/gcsUF5G
	 /6IeMX74QxQL/dWP6dvXXv3inhvUzPbmNGngX4sbCPFB/2gYCP24xKL50OL0uM+xAdfHy
	 XPAsmTh/++HrUUmV7XuOcWqTNkMu+uLd/m5/LkTyMPW5X39ipDYab26UzMWdXPEjYL0uO
	 zh9hJ140uYkIyxLBnHeADcTAIRzY44rpaBA8/gRYag+2YGUqbub+K5lsahLUxKFOyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869821;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=gyc+1jfUImrWxLPdHkyOVzQIzgOXsWilg7B1TUjF5P0=;
	b=LroUue55nvGy/wCIT0B8dyOYdZNpLVwZ3FCYqM2pDvmquSb4DuyZwE7fQ3xf1biJxsay
	 ZipLk3+xULekdUQUhHSWt35txEgQdB2I5/G3Xnslors7GM0/GGtJB2KRnfNg0s7luUbWd
	 HCjAweNfthlaRw5MW13e1gsFLKn9TAhqWBMwUwYou3u3L3+VO0THVi5TIF4HI4emtr21I
	 13STkIx2i+IruDtTWnUVh2tAMiJP9Wnm1LSpf9S6bjU/HxKTyAV9cdO7mgxoDTFYFusaY
	 FcbLBUnmKDoAVkmywCnyriW/8w5ytq/mk2748fK9pnDfLEEVzBuREgYuj+OaxIKJWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7cJ+rOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97985606A686
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7cJ+rOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CA61F00936;
	Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869821;
	bh=gyc+1jfUImrWxLPdHkyOVzQIzgOXsWilg7B1TUjF5P0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=R7cJ+rOix+LZ45xC8jvLlVXCq4akTnaOidWJXfANHSbSSbEqzUlkfx9CkGE4m972n
	 24W+mMFVYoB4q/Zs/imO7tTKejdtKDU2AYylL5xLYHdfDt6wrUU1X+UbgjGQpI2trc
	 v0OZrGja+Lknl3z8mLZyt5OawqADxwqdk2mgxBwdjGQvDVg51VcusT+GZwxL9jsEkN
	 1aQeJfebL2h4WRLyiTZEOaNco9e2gH3hDucsLnZ9rcraElvKFZLWIGQSLoauxc90M7
	 uoG4LibNgkjq5DPjYmbrsFinbhYPsB28FOvLK96r7ozc5eXqp0D21l7FFnunX9PR4X
	 zKDjlJ+KmPZ6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA8F380AA5D;
	Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: sparx5/lan969x: ignore attributes of
 other bridges
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686981965.2773679.13097554105590319467.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:19 +0000
References: 
 <20261207-sparx5-vlan-filtering-other-bridges-v2-1-4c34a3486ad4@microchip.com>
In-Reply-To: 
 <20261207-sparx5-vlan-filtering-other-bridges-v2-1-4c34a3486ad4@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 jensemil.schulzostergaard@microchip.com, haoxiang_li2024@163.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 7 Dec 2026 12:38:57 +0100 you wrote:
> sparx5_port_attr_set() is called through switchdev_handle_port_attr_set(),
> which passes the attributes of a bridge and its ports down through the
> uppers of a port. It applies every attribute it handles, without
> checking which bridge or bridge port it comes from.
> 
> The port then also takes attributes from a bridge it is not offloaded
> in. They reach it through a VLAN upper of the port that is a port of
> another bridge, or through a bond with sparx5 members that the switch
> does not offload. The port takes that bridge's VLAN mode and ageing
> time, and the STP state, flood flags and multicast router state of the
> upper. For example, removing the VLAN upper from the other bridge sets
> the port to the disabled STP state, so it stops forwarding in the
> offloaded bridge.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: sparx5/lan969x: ignore attributes of other bridges
    https://git.kernel.org/netdev/net-next/c/16195d2e5e9c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


