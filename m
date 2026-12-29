Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505408;
	b=NynqbpfUqyfuYPJE+3BYyT2HWCFbPj/QezaCdVv/dsdx8XqtAiOW1zgV/BDaLpcMjLAH
	 1EEMJYWHrc/0eIbcZptk2LEtQ5lxI1W3i/CbC18YDFXhBGwVXOeYASFCgxorg7MA87htf
	 7YUzQxQff946Lz/E2IbV8fGglIDcqIjpALEYA8OJ4UDJnXwH/claGrz7v896RsHPPnNBj
	 0IxMi9h+rZeeTN6ojgQFSfLk6RJeLiJ8EniZPYYhUGrIz0QaTI/CGUwYz7uW2uHJewEpE
	 yfF8h9maWcL4Ycf72PiatU17M4TqA83lM634uMpugVQdf6Jykw9nbHHfNVq7aGVEvfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QfZA2UJd772EBWYGIoUPIPny2QYuZrQRRjYA45+LnWI=;
	b=WRBVtrM4bplxpmGGNE3+7M+JphpwLqBcwGb93290kN3A6Oa2YhPMndfCfdxryBClfAyo
	 19AAwK0SpfAnFtiEGXUMsaMXbhBJ559EIaX6b8+3SW40He0R448bHKFrz682/6thWxljW
	 Iq8h39CD05ohYpkLAha4ffviVyUl1b4LVahxIViF1ES+EEBKCuagp1meS8160TB0EEzBQ
	 /3UYq7GBUNALnWgF1o/gm+FPRPByaKWgXU8RNGd5xRgBlpQ05JkES8djbl5NkDwBJggDF
	 gx7onh9pNNmbx/CIHHG5/N3Zdb+AUJOFXuxIfedNpNk/3ra73uiM9hdsoEj2g5CxVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+7xkRmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3DE606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+7xkRmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F4E1F000D9;
	Tue, 29 Dec 2026 00:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505408;
	bh=QfZA2UJd772EBWYGIoUPIPny2QYuZrQRRjYA45+LnWI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=W+7xkRmyhUBC3tuLyeuEaX7F1/ruR/73ubS04WR9x7160LtvdA/Z+o2e3SbNl0o0i
	 vkIWsU8SMH7Oh790jHe2dNX/lsacWmfv2GNj2sOb5/+CtGTRM/WpzesbGoXKroRLxP
	 Udwrk604HPpS7bSe6TAbCqq+uEaLFTmQmlVQpM5EX9Cqq6vZePmdZfMYN/TDck68hE
	 ktQM0iyvY0fp/TKFjdUH7F6Ysy/udx4P08FhscS5ONdPkqwAiWlb5PDRc2Bjy+OWmM
	 M0BqJdFhtKYDnzZP99MwPYHIemmL7inp2OR7vf+sZ07x1KYrIQ/KVXvigSLiWtYnuR
	 zJUonQ9gVvhmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3DD6393106A;
	Tue, 29 Dec 2026 00:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] net/ncsi: bound the filter counts from the
 controller
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850540679.2088784.12161270954137591714.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 00:50:06 +0000
References: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
In-Reply-To: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gshan@redhat.com, joel@jms.id.au,
 michael.bommarito@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 20:10:46 +0100 you wrote:
> Get Capabilities and Get Parameters responses carry filter counts that
> net/ncsi uses, unchecked, against its filter tables and their u64
> bitmaps. Patch 1 is v1 [1] with only its message changed. Patch 2
> bounds the filter indices those Get Capabilities counts allow by the
> bitmap width, as the netdev AI review of v1 pointed out [2]. Patch 2
> needs patch 1, in stable trees too: its VLAN table can be smaller than
> a Get Parameters count that only patch 1 rejects.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] net/ncsi: validate table sizes in Get Parameters responses
    https://git.kernel.org/netdev/net/c/277d5a8c3fc3
  - [net,v2,2/2] net/ncsi: bound filter indices by the bitmap width
    https://git.kernel.org/netdev/net/c/96fb9a4825ce

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


