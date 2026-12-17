Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478818;
	b=X6Up9eDPaqEM2LGvxu5Tv/WU1pddHCiE4PrrjgTka/a5Sl2X4XsPOcieDDX9bJcQTn+O
	 +5ej9qeZW9mTtcDPOZ2uYopQPCRXGZ0D2GOYIz7YIdg47fMihv5ojTTN8af5FnKGlHBdQ
	 nXqnVPQJC1OCuy/AsUNuR5dcmyDP60ccXLorDFwGFMBoFyQQMgI+k3R9gkbt8ebVuHahD
	 YYETIXEBnfpw8JXWXluymY0SlUZdzXShDsBu/g4yrH+yZx2aEUAibaUqKGskfx2NnoTfp
	 Qyw6Q3zmUiFsEPs3Xlps6XRQ5yNLCJ812h29/XIzMEe6yTvKR1a2lFLTAnVRz3rFjoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1FK/WP6KawsJXDEOFCLaOqF1Wa3lpniLxBY70by0QT0=;
	b=ZsjbDZ4/OMdH4EY+bFe49evgdhV4iWmbQzq4sVAzF+ou2jqQMDlPJdxFYfzYXAPLtvnh
	 9DR4GOzN8ZjqAGZyltTQOme1Cm9aZF2BcRh0jdiWhn6o6PzaT6DOa+CcHuLRi5ZU+HKJP
	 EvWXeIwtrncONraJqEnxbxRhvyjGMpVFljErSaTulKEOwuUgEXUgqmmAk+NI6AfZc4h4o
	 /fqk7xfxnhO7wcX62Cz1wvlo1ku3a6fs6J0VvjsHuCRl6k5LVkxbrd+VMo3hcKrOHpMx0
	 hm/xc2cNN08K91WBfceSdkl6/jU1rSkFz2C28JHxiAnWFJlVnPsLEUWf/SnB3scIOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfUMT2KD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C122606A33B
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfUMT2KD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4081F01569;
	Thu, 17 Dec 2026 03:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478817;
	bh=1FK/WP6KawsJXDEOFCLaOqF1Wa3lpniLxBY70by0QT0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LfUMT2KDRB6xjsoJ+omzGWlrDru2YE1zy+r5WY5O+A4po/bv3ny8dP+zHT7M74TTO
	 HXCvxQ8fB4aRdj/ICih7JNzTQ2aeur7HEAJ1yeQM2AoNXMrXeIz8ZY2kyBrVgixBiY
	 asiUvv+6H6UnXn+esIM2wwkgd5suIvqP/tKY2uDPC7w7lKf+Uwq85o0JSqfUbkYG24
	 mc28Vpil3B/748s2zs2KoPZML25FpHN6oPIDZSpjFxH+i6laPpz23tLeLIWvurEXXp
	 ADHmopkGA2Kgr+CAA88J33uSLUtm8ar3tKk+9kLoyj0g+kq1xS8q8LvDz08H+Rus8C
	 E8lSLJkrcTAOg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BB03808236;
	Thu, 17 Dec 2026 03:40:17 +0000 (UTC)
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
Subject: Re: [PATCH v2 net-next] tipc: remove dangling link in cluster_scope
 list
 in tipc_service_delete()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747881639.2097651.16639776176258402029.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:40:16 +0000
References: <20261215040849.69048-1-tung.quang.nguyen@est.tech>
In-Reply-To: <20261215040849.69048-1-tung.quang.nguyen@est.tech>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 11:07:58 +0700 you wrote:
> The TIPC name table uses the cluster_scope list to store the
> following publications:
> 
> - User publications with cluster scope from the local node:
> 
>   __tipc_bind()
>    tipc_sk_publish()
>     tipc_nametbl_publish()
>      tipc_named_publish()
>       list_add_tail(&p->binding_node, &nt->cluster_scope)
>     list_add(&p->binding_sock, &tsk->publications)
> 
> [...]

Here is the summary with links:
  - [v2,net-next] tipc: remove dangling link in cluster_scope list in tipc_service_delete()
    https://git.kernel.org/netdev/net-next/c/da33363d4e38

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


