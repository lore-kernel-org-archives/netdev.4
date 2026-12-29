Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514413;
	b=eV74F5cFL+t1edvXyFuWh1oORE/ygq8duQM60hu/dY11gnohDtBz89129evEBvKGisxh
	 VVA5t9FYSDDhVON7slFT2BHbJKLMSlDgX4nMdbwv11mQc707jllpROXuItZPYGs9xKoA9
	 kR/6AVFfgMf5YGyJXVraKEMffC0fuORHyptnap6JvqDxbbh2dmP4RS8CotkZFOgVxesHB
	 J91OFv+9StA6DwlWk3OjEZn/TgGf9wcRcm6SfYPq89vyVNiDNLFVv0+1UIDdlGvjsC17m
	 MrR9AdcQqoHMNajd5TOMSiTdEh91DZC0XaS2cCOQ8W7uStHg7ogoT1mAy0DlQDV93mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514413;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0GvxV0nPPAMH3a2XBy7dcqrnGXSknQxqm9WsdFK0K3w=;
	b=OMypkY2348WlN0gKJn4XyCww1duJZMSvo7J0c7Gkj+VScnxtK+1QkrMlfxhjk4LkoEaW
	 NMXsmrTLb0Buxu2dT0WbCmqH8Dqo0G4xmhJvAHPhcKSsXGlypixStThal367ZHjUBuP/I
	 Ptx1tWBpL9ktrCgrcZrmgs3di0xM8Hwnw971X2u5hNS82VjnpIbUPH//eUIDFhnvSDzE+
	 u/MqhIDo55M90AyCUABRwm82jjZKsVYk+B5s3DEhxyjoPr64VjLzlcj4zlt9AVnGlVeLt
	 UhKQUS5oTNGGCW8ljx6IX2qagGc/dBgodcKg0b7Z2BZJm8gB7VFofIgGx6ZP7zJC3ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOBOY1YW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC55606A6A3
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOBOY1YW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0878D1F000D9;
	Tue, 29 Dec 2026 03:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514413;
	bh=0GvxV0nPPAMH3a2XBy7dcqrnGXSknQxqm9WsdFK0K3w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kOBOY1YWtCbgz7zNb9xExXh+fuaBPBZmo3JPQ0U4c1yQNgIHL+Dhc+eSm2D/opmi8
	 zyPXKRFQNM/INpyPEPcq7mlY9yHjIJJNFleGRC63TNVuxg1U1OmKh7/UqVNcmn+v6y
	 nLZY5gUjYlzZw7oD08piETkorvVmfjfiA8y/lr/1fjtb/6d9XpYk2VyVqpimcy3ehq
	 NdteJAQvclVfBm1ntjPY5TTJsub/PUGkEXrX51EuyqNh+J5cjMQZxa8UWWUwcHaKHn
	 lpD4cxxbbtwQQkE/tad5CtqyaTCSBxNuc7Coa3HBrtHpkOLSeikYCuAEmcl/+pYPyC
	 NT1HHShXAJsdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3C9D393106A;
	Tue, 29 Dec 2026 03:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net v2] udp: avoid creating duplicate reuseport groups
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851441153.2143782.1012847614558530917.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 03:20:11 +0000
References: <20261221200907.33753-1-ahacigu.linux@gmail.com>
In-Reply-To: <20261221200907.33753-1-ahacigu.linux@gmail.com>
To: Altan Hacigumus <ahacigu.linux@gmail.com>
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 fred.cc@alibaba-inc.com, cambda@linux.alibaba.com, lulie@linux.alibaba.com,
 yubing.qiuyubing@alibaba-inc.com, kraig@google.com, luoxuanqiang@kylinos.cn,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 21 Dec 2026 14:09:07 -0600 you wrote:
> When a UDP socket bound to a specific address connects,
> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> reuseport group. For a socket bound to the wildcard address,
> udp_lib_rehash() does the same. The socket remains in the port hash
> chain, though.
> 
> When another socket binds to the same address and port,
> udp_reuseport_add_sock() may find the detached socket first and create
> a new group instead of joining the existing one. Depending on the hash
> chain order, this can leave the new socket as the only receiver, while
> the existing group receives no traffic.
> 
> [...]

Here is the summary with links:
  - [net,v2] udp: avoid creating duplicate reuseport groups
    https://git.kernel.org/netdev/net/c/a786e9f71866

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


