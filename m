Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730867;
	b=IrqBBpshD4Pe0OUVT8C1bDKAlC40SH2KDRa7VlCxYcefdwQwk8UgmdtxXmY0Rx4K1emB
	 PIBFWeMPnkNyde6lr2fhdwyV9TruFsYzHTnJqr54bpra1kqZ8l16VuW30/nwjY5MHhWZn
	 ucFJDhyMuKRJbVVyD8TMInLah32Pey07+bed6C5QDIJ75Mut16kY/svh8YcguEZeYL7aH
	 CbtgeV3AwNozzTria3pc1NqiMqiu5kqkFk2s5u41I3SFHF4xblXFjL0Gk43mKi8RTmoSZ
	 cNL5LrX7AyU6UX+YInNgTz7IlpnmAomys2HJklqQGq+AXxt+rEzCVfllDJL0LKepGpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730867;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1GatoepL7n90dbhddT+LsLShBjpghxCigxLZkNLaBwQ=;
	b=K5XN8QGz2ikwpkzmI+3ESWrQMnms2s5s7QPEhFNDbcD5w7qofbTmyaMD2bSDlFUmD6fY
	 7rjFoVug1a/vL7l0xjk3mMzCtvPBqGcUyUDeEXkMwVMpSWssJUCTpnkAqsb19A7kIeSiu
	 QjgAJHKpJa8N3pS84b3nBN9QKdv2tmM6hWVhyejFIECcbKJpKx2euS0jBCeeTaxz5Bfch
	 G1sMsNtbOsJHdlC7Ym1Yd6rU4MZZ4Ta0Kk5gYgxguUwuuWtN9RreEMArsKtnZeY9Gr2FW
	 RFVrvVuaYnDTe1WXxvzchDanLFIa2U/92bq3fhRk2ZYeWdBVE+7LUULG84SYzAEwsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTN89RAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF189606A33F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTN89RAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82191F000DB;
	Sun, 20 Dec 2026 01:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730867;
	bh=1GatoepL7n90dbhddT+LsLShBjpghxCigxLZkNLaBwQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TTN89RAzpRumbqnnKSzKhJecXTehwASed5joBtP1CGB+KtUxB37hTKNcC6sEP7dsF
	 WKuqHw+YGUV2/wzPrp9mrYYtCHpAwoY7CALhNlOAom0+fQs8cXOQ11DWv7Hqg0bTMO
	 MzU4LFjUJ32Zp2lQT6Zi/+j0UWUCinm1+3/bTuQTy3A+6eoFbuMMQAJo9cIXKFCpqu
	 mwzkBVA72cmcohYHFd9tbKMrDUJOIlG9K8GTcMzhYOPaGlUqixllTVGYDt+3KrDBLT
	 yUf1KKUO6dC2wMxCOW/ExHwOpJ6lP1SSuOJfUEJTbx1xYCGfrCC4+IdVOGhompjGXO
	 9c+kcaVAnyOPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC8239D5FDB;
	Sun, 20 Dec 2026 01:41:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: validate interface names before
 requesting
 modules in dev_load()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773086619.2565756.199106424436827750.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:41:06 +0000
References: <20261215201143.1215691-1-ryosuke@ikotaslabs.com>
In-Reply-To: <20261215201143.1215691-1-ryosuke@ikotaslabs.com>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kory.maincent@bootlin.com, vadim.fedorenko@linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 05:11:43 +0900 you wrote:
> If an interface lookup fails, dev_load() can request a netdev-<name>
> alias and fall back to the bare name, subject to capability checks. An
> invalid interface name such as /x.ko can reach modprobe as a path.
> 
> Call dev_valid_name() after the lookup miss and skip both requests for
> invalid names. Preserve the order and behaviour for valid names.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: validate interface names before requesting modules in dev_load()
    https://git.kernel.org/netdev/net-next/c/6866cc66d563

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


