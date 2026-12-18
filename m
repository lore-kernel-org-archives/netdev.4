Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637807;
	b=ZtOeNWTS1A2aom1QHgxCi7uKkgSaxhCtkAPNLIf3ODXSFRGgAQeIMmJimi6A4+sFd6Qy
	 Ujg6iqmnSF25MvULwSKtAoOb086hqhFFL0G0V/IQze7lhcQUlPwXv43FnsLl8YLTyH6rT
	 fr3vOSRRTX26z4Vueo3GGYI0VgsWDBWENjdUYa6YKYyfzgyIxLLPHZMJuOCZSDN/0sfun
	 wqj8eifuAIMkjCWdoj/e7X2S7HQ6L5xcNNrn2/3+qCLvtqMWz+Q3y/pSZS6lXQpM5SeQa
	 YKKQMLVHKQbzF1fQfPEXLypKJbUFrbgXdLk4eygghCMqdYFApJxWlc039lSB5ie92iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ERcAasW/2QmHwaG2r5/aM8QmPCFcYZulOT7WfiD0lqk=;
	b=OngPoWny/I1J41t/tevXx+CkhwrUIUcQ/mvO5irkugKdQ040jF1A8/HXhBQ60+pmrhR3
	 HAdDMrp87s5dPwk5E5H6lkf67C07IPB51QLpb0RXGU9tzWIOQ0A4qpDHuOwFykOCsupzQ
	 SFxeReclpQm94BJOeKR0bodAX4uGyLN6y8fNFlqNgDyxmX7Ut27FMXYDXYqD1PEc6rJaA
	 BoayhTO6F83mxA6++uBW5gBbgTQy6fUpOWnM5PYAW8qlMWKMyZcnaOVk2Nvlf5LkvSmZt
	 xdNKVfiXIuD0Og3v0SKRi0DPuO4uSuCApcws6tsRcDCsn8DYjHI+ciselaj6OlvreoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSTAYbJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6450F606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSTAYbJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1C01F000D9;
	Fri, 18 Dec 2026 23:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637807;
	bh=ERcAasW/2QmHwaG2r5/aM8QmPCFcYZulOT7WfiD0lqk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hSTAYbJ8236wPF7LJPSQa45rE3qeZmFkVzjFoUOMZweFb7SwiEjOzK9BIHnqpdmWZ
	 TmOgkuCpgTZBs3q8dYCaQjPoe3NfEmEvqBm0FDAfKJkqhXVGpysfpzBBmLWBojPJmD
	 oNjuCKBgWBf5cwcxQWobr9WpWY2y5ScpUTGew/AnbmcDzCgexSF+Uk3X58W94gNZZC
	 HU+2Wz5j9yAA1p5UvMyXYXLgRNV7cTT2kX0QDd3RDqo6SMeElXxAxYSv0zBD6NmaiR
	 uFZbhJjamDfZYzQ/CHcsNynllDt0klMRvdPtSKp3CI/9Lym9RpOUqF7t/9OCC5BVXp
	 Oc20GJ4lpjEQQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AFA39301A8;
	Fri, 18 Dec 2026 23:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] tcp: do not let tcp_data_queue_ofo() drive
 sk_forward_alloc negative
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763780600.2040960.3330826119477396890.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:50:06 +0000
References: <20261216120404.199298-1-edumazet@kernel.org>
In-Reply-To: <20261216120404.199298-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 13:04:02 +0100 you wrote:
> Manas reported that sk_forward_alloc can become negative when an skb
> replaces smaller ones in the out of order queue, because the covered
> skbs are freed after memory was scheduled for the new skb, but before
> this skb is charged.
> 
> Under tcp memory pressure, this can trigger a WARN_ON_ONCE()
> in check_copy_size(), called from tcp_sendmsg_locked().
> 
> [...]

Here is the summary with links:
  - [net,1/2] tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative
    https://git.kernel.org/netdev/net/c/785ec58260d2
  - [net,2/2] selftests: net: packetdrill: check sk_forward_alloc after ooo replace
    https://git.kernel.org/netdev/net/c/d6072bc1943a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


