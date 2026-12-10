Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861409;
	b=4/tuftsShbxLt8So5NbBiSbQkCTYBksO3LpxWTcrE1Hdixv1mMTuUBSxRVbSZKzjD+LG
	 pntQOTJ4sN9uBzZpxk3CAqO6NZ7JCp5W5C4XJK+ssZ+H5WIghgR5k1ezOc1ZgTwfmORt5
	 BbLhCWpajYyIZPmxlZDs6EPcl8CvS3FQjFQtUIi4H0GvGlbarj+0gV94U0v44btudb+G7
	 CpuoM7VF4LRwEWHZCqYXCNQy3kB/v6YciWVb2Crtc6SYK/sY+DG9dYF9j9oCL1yYM8nBI
	 PoNlerlKPRc2lBU3C+823Gl0XSMiNWOF5aiWkNwBD7sLkemSkFA8V05bKt8TU3mCBUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9BvWWr+DgMFeEmKWAymB4CcSPt5v3oyAwWS5M6lhgwE=;
	b=nrSPcoh8TnFdlh9mHsgaHsjfuXZcSuXgcLdN4RNrba10wQTfzbm4lfxWL4uuqAd93I/i
	 BhNmLOsaegLKjKcJOJiPK/6scaYHDBzW8Dmft+nMuDxLcWo4v+XfzBMjyfP8NkDTKwDWN
	 juCRXCiMnx+RvxqG5EEWOwbSab5f/Z6z0UZ3MIj0+s9Bd3HjapLsK8P/jr3Vbgr3Ye02T
	 ADn5PXCYuLZFHQ+ZP/k0MYx4WbLos/wY56T/GfxTC4h9iARpcRgpHU+G9xbR7+W3sogte
	 SiL+2ms+/l9c+9e4A9cypYbHjejl2Mu9k14/Ci0tJq0R9y5XSeu2Eo9SQ4YtyHo8baQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqoMzi7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4C9606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqoMzi7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F8E1F0092B;
	Thu, 10 Dec 2026 00:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861409;
	bh=9BvWWr+DgMFeEmKWAymB4CcSPt5v3oyAwWS5M6lhgwE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BqoMzi7Q5mQzv0g7qiuNdMB8ioNIg87Vw9zFN4aQ9roTISbEP/opFfCWtXut2ikp1
	 MXPK8fC32Al+uDmbag0ba+rtx2WToMckqCr7FkB7xr00MnSs7NLrwqbiB2wEHWlRfH
	 n3Js4KnUKixcsBtcMlkBfHkbSs6wU8aBcQc9vUwyvi7iq3AHiAm+IHN0TA2Jv2V7Nl
	 iHF1UbsrwNrXl+2YKfcX4jevhECoIyCGzdnvS/xYQpAySeKTeFEXRcbX74H+43pYJ5
	 gMKZrj0TX0QoIEoyyFeNLB4lv/kxY0MTdJ5vRmWcUgTt0WDpTfX0Gd5FDnaCvgLhTH
	 xGvarlWgApdpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59ACD380AA52;
	Thu, 10 Dec 2026 00:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v1] page_pool: make page_pool_alloc_pages()
 static
 inline
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686140790.2709786.6648807187838220396.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:10:07 +0000
References: <20261204211143.3017484-1-almasrymina@google.com>
In-Reply-To: <20261204211143.3017484-1-almasrymina@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 21:11:43 +0000 you wrote:
> page_pool_alloc_pages() is a one-line wrapper around
> netmem_to_page(page_pool_alloc_netmems(pool, gfp)). Keeping it as an
> out-of-line exported symbol adds an unnecessary call/return hop on
> every page allocation, since the trailing netmem_to_page() check
> prevents tail-calling page_pool_alloc_netmems().
> 
> Make page_pool_alloc_pages() a static inline wrapper in
> include/net/page_pool/types.h (where callers such as xen-netfront.c
> that only include types.h can reach it) and remove the out-of-line
> definition from net/core/page_pool.c. Callers now call
> page_pool_alloc_netmems() directly with the net_iov check inlined
> (placing the WARN_ON_ONCE trap out-of-line in the cold path), and
> ALLOW_ERROR_INJECTION(page_pool_alloc_netmems, NULL) continues to apply.
> 
> [...]

Here is the summary with links:
  - [net-next,v1] page_pool: make page_pool_alloc_pages() static inline
    https://git.kernel.org/netdev/net-next/c/ebe37e011568

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


