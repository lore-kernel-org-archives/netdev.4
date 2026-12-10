Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871610;
	b=EbV65LKRokPmr1R9cwsxGeFiN4Uf7zqSpD56Ye0EQuY0qmg12Or5wgG89sY+qs+/QQ1j
	 z0H1XoSK3+bfkVfDa8wIzNz2nxKUcqoZ13W1Y52BOHe/rIxkIMAL1cnafOb4XFSSW7a5Z
	 +vUt9mZPAfZpWhdhzk2IpVD5g2O8yzZW9C+TircDRpGhVNsIu1sJaWAYTJ4GzzmnAlsY8
	 lvlW7EeGWcmU9kLtVQvB1WgOt+h0SumaYTg08wljYeRAbKbfAGGxB4tr579hMeeJgT/y5
	 TxZ06DYdbdDDdR4ASao71KnAhLEIfvf51udDlDNx2JAueqckZxM4zX1nXFPD3W6sxqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cC39u+NJl+TPBakygMy2QSTi1n7z902qZwNLGAi4Wjk=;
	b=lSNCrgbILNx44qu8pIu31TZeKG9+tBXkIqDya3XnCvMjQjg+9AMETw7KrEu9tZhQ3CaC
	 WrcxFiUBUagr7KXDAWkfq8P2emcVd6Rr+wK1PlWyPcSAaUYNHXLjgAqS9JZISFfZsdAtf
	 /UGgRFHfBpkkvjoBUyNQe7FmXBHpjtFUtG6vQtG8jqqSp93UkeUNG2FvxZcycGVC3S8/+
	 JmNZC2KKKmsuYA+VpUv+A/h2S9JYiPUqJQf7r5AHmES+1NMz5zmHLBnVXrV/6pbfPExey
	 XG6wwySd4C2IyHsdCsjH9fPO/+U0fV3pVtTPTEPMBpmrTrcVePJ86LACJghwLt2wK7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxsHEbMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A808606A338
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxsHEbMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275861F00A07;
	Thu, 10 Dec 2026 03:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871610;
	bh=cC39u+NJl+TPBakygMy2QSTi1n7z902qZwNLGAi4Wjk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VxsHEbMpt38ACtsAyeRl/EKPB5CyNSlBVETJuhiJU+MPgXTcJS/Xbe35UR2oslFEA
	 gtvanb0DEax9TUgQASXE8TzDD4Pu8TLJKNTnHICWCbHys+g1MwZnNgrULl/Zn23RZs
	 pCc5VuFDxMkimgxkmuHKOG8+j+p1mESX3SmqFuyOOoPoIawt0PiksJL0x3p7DDRH7Z
	 jVlrjATXQo6/46MeCAEpn4Tpo+F+uD0BSvqOK+j1y+aw27rURhBb6vwTx+A01F9tII
	 9IYQviYVxqTMIUnb0AlSuKmGzsRtYP9L8yCRegrFLLA1J2LzWiiM738Y7/Gexgzhhn
	 p8Fh/J3nRs4Ig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C987380AADC;
	Thu, 10 Dec 2026 03:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next] tcp: drop SKB_DROP_REASON_TCP_OLD_ACK
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687160865.2786819.9610955037667604446.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:00:08 +0000
References: <20261208025420.405850-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261208025420.405850-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 10:54:19 +0800 you wrote:
> After commit 944ae66642b7 ("tcp: remove dead code in
> tcp_rcv_state_process()"), SKB_DROP_REASON_TCP_OLD_ACK has no user
> left, and so SK_RST_REASON_TCP_OLD_ACK can never be reported. Drop
> them.
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> 
> [...]

Here is the summary with links:
  - [net-next] tcp: drop SKB_DROP_REASON_TCP_OLD_ACK
    https://git.kernel.org/netdev/net-next/c/78af69e1fa6d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


