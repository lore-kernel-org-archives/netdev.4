Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039284;
	b=4XVmH622BZ2bK78adCzqTvgTgXM/Kv7j/6LMqCpoAaOzYbUgBeUlM62LgQ05RKTnjlOY
	 F9byq70A8DuXfphxQNLPRT/D5ymfyo0IY4cWVuwLFSCouAh1gtK2IPVGE9DrFeFqFbq7Q
	 gXsiE/nf8Jr7PTV6/4zvInWV7LxH8bnZAwkdI9IKRZ37190QW5unf1ai+oVBe2yie44r6
	 1rFw2SwKWioajTyLq8d+qFmQWtHhSzGKczj/OzQKhfjgS3zbgwspoIcprmfIFdMhzb992
	 WeBYft/bWKcfDzRK9yLGCgErrRoUS8zBzV3HA/vFrGexct4nU/0u+PbW0rXLH3vmOFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Urfdy6fhcmnSa8jptbwEnH5cd4aq1bjrvOYUMWWOXow=;
	b=eFRJQKElKMLj8fQ9dzlBiffUZ4JT+Y+aS5aTPOhWeJbNa7V2EnPnn5d+wFIhWZXv3Ecf
	 aVK++P0HB1gEKmp+knRKup9PYpXpvRifR8kvVkVs5qmnhOh7w42HUobilFfdhMYFn5pN/
	 0fCpIStt8igPtDz7NASjBNwvgCm5h6CBheRzerCSfwCyk40emi9j3zk2Ky6qbkb79VKWb
	 P2vxcnnmWPuqQa7+4wHGtIdWrV5I/9+MaULt8WaOpWfbQEbogIrK1BRkA09sFaBEvAXMX
	 dp5B9v4UR0tPz77XqyYrarvGvd2vO1GrJ8047N8YW8p0uCHprkb3WO0BqJOezbdwn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm1 header.b=o0hi8MrW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=lw77Gycl;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEDE606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEDE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm1 header.b=o0hi8MrW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=lw77Gycl
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id A2F7BEC4EE7
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 06:48:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 06:48:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796039282; x=
	1796125682; bh=Urfdy6fhcmnSa8jptbwEnH5cd4aq1bjrvOYUMWWOXow=; b=o
	0hi8MrWGEkHktNprpHOmUN3d7zjY8x6mMuXoQiKPXliRZscG3pB5NqFne4kjoVc2
	b/5ARtPDa7Kr7UujXoxV3BPmvn8oCjWbcQChK4tVyeT9YBJ6mgWX57+hEDQ2y8IK
	Mo5KZUzVIbQI8O409ZwlBl13DvA8BsIjddXroqeS0TKP4A0aCTm78/a0mtYIC64+
	6E6C3gBy4tBgUPrn/mO2M0+zwraICH+bAEXjrkYeeQPFyzjUafFSt1rkqFPj29rj
	wz+CtRYKUUx7Lpv97DL/hrh2xEIICmcpzYlxQOwmgFBBqwNGSmOym1csDE/PgyEW
	ZnkCEQKVD0CxTfZUD5sDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796039282; x=1796125682; bh=Urfdy6fhcmnSa8jptbwEnH5cd4aq1bjrvOY
	UMWWOXow=; b=lw77GyclWY5ZryjY5YhPGvoW+X1jHHCHJ+lNP9uDUh+GA4LMiVe
	xvUmtJBspdf+GmjnR5/CRxJRq7d0kCvDsKPVmpTJiEGsueiRe6cLIYFd3mJIhl6s
	vIkfFRbsmsE9+3pFN6Q67hdSeYZL8sxJXE2rAElsynnsaO+SHAj+vruQAV36N5rk
	/qxiFeiSBV6K+Ks2lEiei0ODvAgFP+C6zG31JEN3N/7UpgsDTL+a8uq7YcyD0wV6
	sZFh+LXqmzcI84eWSFvPyyklp54z0cJ+626ec+xfrYPl4Fsf2rxCoWDIHMLMxL0T
	WvirZXHuU7YJC6abxPsVD6H0eu//hqSA3gQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796039282; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EhEYylvAg94ZH/6cAqhoHRlvqjeF7KAYZwduSZkrs4zXPCK
	AnYw4gGkSEwEZvuw0mwZnXMm3kIHoLm65QvWpubHgopG67kFP2yN/HsT23UhNF13
	R830Px90HnsqSN4IxDYMGfvsB5Y/cxMBEhPNXxZR8GbCaOxmFY6fNLum4kauohzC
	dsP6tGsBDFNUNV6HjLUmPff0DnkfATbs/Mv3yPQp7p1zj43LdOc0W8Dv2JUQ0e6n
	zrtoB9G7pZztuTo9KLo6AFCuRhe4heIcgEc+8K7feBINrkWklBrB0T1T0CRHwYZ8
	fAtYQsHCWxTqc0IcMrwnvobs13jUAUntBeWt5pw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hQ5MqqgLrgddG1uyH70/FkvUBaqP//kFW7oBpCK/rjY=:Eldivoc9tD78mogKTwgpr3qrDzdJJJ+4BHKaHFaVeuU=;
X-ME-Sender: <xms:cmINa1FzF-hzIhwkybWYaNifnNNyyiEfRPZmHnOeWEa6ztG0-L5LnA>
    <xme:cmINa86_9qKrWe1UkK0zpgTB3UW7at-ty0oWOR80Xwfc9MT2kdeWhr2oRkwVcOdh7
    ETvhJzApVtmGGBWWqhWhVlzUU3u5HX1qMwSFbGeKs74UdLsnDZIAzjy>
X-ME-Received: <xmr:cmINa6yTaBCu7wenkTtz_7l45VYt7OX1krRbTB-d0bs1pvLI2DBlSplpMiA>
X-ME-Proxy-Cause: dmFkZTESonloU7vmNX29/o4UtAB4eriurs+dBnobOx7W4N6elHH8DSoGgqulUF00+BgbWg
    BrH0NjSyfZ9EYL1gXcW48dLFqWWcGRI+Dkyjhj0mGPaVqtcR0KjBZ037ayv+x+uqjlsffX
    ljLaAZ97H8OfoXrxVcjTE35lIXCRI1z4Dt5+bMNMh549jKuLki6PzccLjzV5UvAqzONFqM
    9EeGN/08OvHpTUA2ougZ+wiaJznJ4EmHNR5BaZJkA9fzPS1n1iHIKzCd/lSeiifZdNYv+4
    n5pwsS4VnubFE4DxSSZ98PuG17sTqz9T8v2BDmcjnpCzaL69yHbP4fOZti1/YDumr746sU
    nMzNEzvBNCxenPClaJLYU6YYp7qF/rruccVam1cpc4Ks/wTXi7bpj3rH7HbF1TdkPaAB+T
    Z13vsD7DcPjn0sSkGd3R1WX65xDhJTTG4m2FNzdOpLLkbQSGaQvuaEus5TtMfzyvvbWg3b
    M+63PWRdj73crTn7cCyE1sw98Guc9YFx1XYpReRENccpzXFYxlnbmzxbQ9s6I5xk4dG33V
    PdmsiEwZoJ2WDUkmrd79O/M/Hu+1SVktPhr2UcnRGEzM7EhMIEdga/x/OrHd9UObxdoTXS
    B61mnyLu8JTYhUCNM1Relip+q+ML9Cq/iaBZN7NU+7UmJGkm6uIVCwre4ejg
X-ME-Proxy: <xmx:cmINa7MdUEka4UsCGs-vkW6YYB3GRglJKNTS_s2crcTwuIiRYyU6yg>
    <xmx:cmINawmnT06Ne7xU9BjLL1BVVgkGNGtEYT-m0z0s5An1QiB_0XtFIw>
    <xmx:cmINawTr6cNDFhKn4ABzuL3A0PDLZv05eY7hv0aJxRLEVFrc0CkxeQ>
    <xmx:cmINa_WkdXyDccKbAz8f_-KmGjoVzSvpEOfFOj5emNIbg0Eyzcqaww>
    <xmx:cmINa3yXB9vLYTDEsVxr5LARLY-3ufF_cbCJmrkAk37CS_U9vjCqFyIv>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 06:48:01 -0500 (EST)
Date: Mon, 30 Nov 2026 12:48:00 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] tls: avoid recursion in tls_rx_rec_wait()
Message-ID: <aw1icK1OSpeezog9@krikkit>
References: <20261127-ktls-recwait-v1-1-81155599e61e@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127-ktls-recwait-v1-1-81155599e61e@certik.com>

I don't think you need to bother security@kernel.org since you sent
this publicly. Dropped the cc.

2026-11-27, 14:01:16 +0000, Dickson Wu via B4 Relay wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> When a ready record disappears from the TCP receive queue while the
> socket lock is released, tls_strp_msg_load() returns false and
> tls_rx_rec_wait() retries by calling itself.
> 
> The self-call was expected to become a loop, but the wait entry is
> address-taken and live across the call, so the compiler keeps a real

I'm not clear on what "address-taken" means and why it makes a
difference to the compiler in deciding tail call vs real call.
(not sure yet if it's worth adding to the commit message)

> call. GCC 13.3 and Clang 18.1 both do this on x86_64 defconfig and on a

In https://lore.kernel.org/netdev/20250812062825.391c030c@kernel.org/
Jakub said "both clang and gcc get it right", I wonder what
changed. Or is it just old versions being a bit dumb?

> distro config, with and without KASAN, costing 128 to 288 bytes of
> stack per retry. A local user can keep draining the queue with
> TCP_ZEROCOPY_RECEIVE while a reader waits and overflow the kernel

Or we should disallow this for all ULPs? I think they're all going to
get confused by their data being stolen.


[...]
> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 226e0f176fdc..363aae36ac69 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c
> @@ -1104,9 +1104,11 @@ tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
>  	struct tls_context *tls_ctx = tls_get_ctx(sk);
>  	struct tls_sw_context_rx *ctx = tls_sw_ctx_rx(tls_ctx);
>  	DEFINE_WAIT_FUNC(wait, woken_wake_function);
> -	int ret = 0;
> +	int ret;
>  	long timeo;

nit: reverse xmas tree
https://docs.kernel.org/process/maintainer-netdev.html

>  
> +retry:
> +	ret = 0;
>  	/* a rekey is pending, let userspace deal with it */
>  	if (unlikely(ctx->key_update_pending))
>  		return -EKEYEXPIRED;

-- 
Sabrina
