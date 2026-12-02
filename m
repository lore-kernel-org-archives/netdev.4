Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185215;
	b=MoPjg2gBbaGsFb0SfmPUW+gTxkSMQlel7vfCLZdfT1zfRIjN0j8cBkLHI66aTbAMnkAU
	 b3X5SH5lBKxNckpeFBALCnpxhScA7NntSIVKMvG8m0VHCcBbXcL8gyQS+jYM7Co+Surja
	 4U7O8i0WiUdZYuvX57kZ3R/DgWFivHbuGNTt3AkRr9xTiNW75Sw2ey8fbkNvDXxKC4+4p
	 O+idjyHsa2pDHMPdWHaUiCpok3M58a1tjSt3LTWsW1lsRrutd0XFPvDpXuVR47aTfp3HQ
	 uPlF0ae8FOh5XUEnhH904zoCLiDo805Czl9Tntwf+herlFFwA3BnvC88p0kYuy3BYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185215;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GQUTX+BDnf49vJdXmJ9a5laPfUxCJSBQBL/jxamLNhs=;
	b=AB2RAz/7W56PSR4WnyaY/Ip/VTaVcsPFopSUjBFLLTi7n55UIzxz5bfgD7SrMi7kyPKM
	 AhATYu2ZJeCRaYbi3iEIe8fn1NRZkAypdJYe6MERDaF/xCc7wx4EnBR5j8ebeiwtfFqxc
	 jYiXiyfgXZIHt0kA7ry0V5AUd1yQI+CUW2EiI2ep/ZzWbmHEHm+ugsbxLeNVxdRPD1d6H
	 wJ9pfvG6bOIrXN0eArqrahRAweW763BoNkhSaw45COcEfaH7Fi47aOVfLZXjjQMErmdvT
	 pMsoa/3DXfV9e/IBmbP5GfcmSPrKUb5dh+LC2p9vn1nuVW6mLTe57h5sc8R5CGtBohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tw7ghnr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2E8606A330
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tw7ghnr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8A431F00925;
	Wed,  2 Dec 2026 04:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185215;
	bh=GQUTX+BDnf49vJdXmJ9a5laPfUxCJSBQBL/jxamLNhs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Tw7ghnr/0pKccpQYKMgRiFhNAuQI1GrFfgL7KcmRDhi1QC1VJj5lZ8UeCXfH89c2B
	 7dFfnK1x9bfxCc8c+u6QGscFlWvU4fD2d9sYzpe0Qin3Dawmun9kUYcUBD/VtN9j/i
	 TGVSwuoogrUweT64uLL+wbaR+dm5LWxe27u401wUlL42linQNWNtSdz9Le5WBenEeb
	 k2vohIJYsq1B2mvgindOySvcxSo38v8v++TV1yVPRSAdxvaXuw2JomyzcBvx3BHt1V
	 gGd52ts7NLvXLt5cmyDCnkfHl9vwaKR3HQsxRUMOk0+FFF5JzgX9DGuTr+/53OOqZD
	 Eh5HDEcS+MGQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7EC380821E;
	Wed,  2 Dec 2026 04:20:15 +0000 (UTC)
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
Subject: Re: [PATCH v2] eth: bnxt: fix the agg page pool recycle ring size
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618521425.1177297.1496131752709737624.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:14 +0000
References: <20261126182520.3301627-1-usama.arif@linux.dev>
In-Reply-To: <20261126182520.3301627-1-usama.arif@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com, kuba@kernel.org,
 asml.silence@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, bjorn@kernel.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 10:25:20 -0800 you wrote:
> Commit f7dbedba6312 ("eth: bnxt: take page size into account for page
> pool recycling rings") sized the recycle ring of the agg page pool in
> pages, dividing the agg ring size by the number of agg buffers per page.
> Commit c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues
> with larger buffers") changed the divisor to rx_page_size /
> BNXT_RX_PAGE_SIZE, which is wrong in two cases:
> 
> [...]

Here is the summary with links:
  - [v2] eth: bnxt: fix the agg page pool recycle ring size
    https://git.kernel.org/netdev/net/c/28cfc94e29f5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


