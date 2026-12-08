Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698209;
	b=xtsIgMDnXbFbVtPS1XD9hcpmqXFnVunJGP4foaiL3Qa1d11nDCQ2s6RAdgOJhcY5NZPo
	 GZYU8sMThlEIOO0XOUrejcRf0uDVSsYOKxyqn10UYl/20uzDRTM4dcHkKiRGbpRRHC1AF
	 kqv+e+7cd1mFRcimmBL1oOfTX6/KH9hqyBx5/S7xTl/S4VLIPZpFrebBCLMqH9RcqBkET
	 PXaatcFmd2LTuIzk0P3/USjhTkBCnOfyACX83dMyqMDekvgrk7241jYpd4RJWRqhZgntT
	 F/9afVsLro3H4WxfNitKX45x5qSX3gxMFx0rY9/uFhtY0SZ6ha09r1b9FDVAb+Iv7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Gcly/GbJQM67x2KnVANzNwCsmJwqINjiNGBiZgprByQ=;
	b=4ssi0y6gRMCW0/jbDFr6e1lBbN3i1LicMLJ6Uut+EiDbz2lu7m4QEJJW+QBxJG9SP8A1
	 rRu87+hc+NQXMLWNpletYPNHF25MmIE1PgYxJ+faLZyIR7CtGVOPaYgOu1WYc6DVes18u
	 XgWrbhPXq0W3TpD3HiEuovqBFDT0IYzHjAcLzs4KVKRLq82ZkG9UbRujNsmoxxmJEevE0
	 Z7g7oRgUnaOYbyr99OZjkr8GgHTlptGv904HJQQL+dw+gcwDxDvCTAPtJHe6cEvPAQl7d
	 MUI755ktZXSKTLaCgSxnKd0cqMCPvbQX889X5eR2rdyEAOvOf8i4flrd0VzNL6GwHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUe7f6HB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F7A606A686
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUe7f6HB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29ED1F00A13;
	Tue,  8 Dec 2026 02:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698208;
	bh=Gcly/GbJQM67x2KnVANzNwCsmJwqINjiNGBiZgprByQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DUe7f6HBJTBV9LJp2SWzVHJBDg8WvvaxnF94AOzYaj4B5htbSSPz/faEGTgjcNCFk
	 ybtD0DCvdE0QanrdCn3I+wBISlJ1i6o9aGlDdF/Eg55APcwieghMJC11SIErCLvTai
	 WtR63baIcFUo61IWCIQjjP1hS8heXlaCz/BboJZCFGG3XyFMpDszbSEJNeM/lPEEfq
	 bv5R0bDU/T4an295N4pOF0W4UA3uvy9coGL4wWJqnOiwWpkmiwqk3OrP2htdMW5SM9
	 XqiE5B4fBmZ4jpDw18Dolj5pcbzfvL86haA5G8AicvwL3VsLkhqKdszZ9NxKdrDbGC
	 S6T/MqPRsMt9Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A4B3924A6A;
	Tue,  8 Dec 2026 02:50:08 +0000 (UTC)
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
Subject: Re: [PATCH v1 net] tcp: Correct wscale mismatch in
 tcp_acceptable_seq().
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669820714.427128.675857218031432940.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:07 +0000
References: <20261203031139.1898493-1-kuniyu@google.com>
In-Reply-To: <20261203031139.1898493-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 Cheng.Cui@netapp.com, kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 12:11:15 +0900 you wrote:
> tcp_acceptable_seq() returns SEQ for ACK or RST.
> 
> Before the cited commit, when tcp_wnd_end() is smaller than
> tp->snd_nxt, it thinks the window size is shrunk and returned
> tcp_wnd_end() instead of tp->snd_nxt.
> 
> However, with Window Scaling, the peer's buffer size could look
> smaller than actual, e.g. with wscale=7, 1000 bytes is advertised
> as 896 bytes ((1000 >> 7) << 7).
> 
> [...]

Here is the summary with links:
  - [v1,net] tcp: Correct wscale mismatch in tcp_acceptable_seq().
    https://git.kernel.org/netdev/net/c/16b0459c5be9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


