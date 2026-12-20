Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763002;
	b=RxP3Ai2WtMayUGiVf9hT8M929rHXloDB5v7VjnP8HEluk4+FteuB5TY4+0+H+nsi+A12
	 82U/ptNPuGu1gMMcoHHbHHVtbGH1+2TcFEx9G4PmiJBbldh6d9Mk0ItMCYJdxPWMQfn2m
	 uXKUXgzgGDh5hV33czv7/L6S3j2MWZmLQl+wMiz/RubO1Xj5Ag7u+kD8bE7g4KcGGHUXV
	 Gzj47fv709m/1UvZuybGTKPNwb7tR3kOI3R9/yprMxvtaUa5YUkODB3cmxAGQziZIKaY2
	 j+wQo3EyhIS0GVJTw0XU+PCtgSqW9mpFrjJMZswwQ09zqIBIwWa/0Foue+804OA+GpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763002;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R3zMhd+axTrqdaPrQJsEJuETUbTtXFDmZD+RRE1MTCw=;
	b=goFW8agLNDmAPSlzBkgISRcSczdlW35R+Gjd6Z3+LqD7HTOJdJxX+i5ZG6vS2m7/hlTQ
	 vE51l62j2u1d8kE/ZEErSvTjiKkYRbnsTRNy739SHWVOopVy1BM0nvVAP8bLmC2ms+7xf
	 AKnMNVyTPHgKQ5M5Cd41tIFw0EfuVN18W5wQliLA/cCrwQ4NdTkZCRRTpBkx1BedwH5IA
	 FuW1vidjt1YOyUaIdVLVrZnNcPQy7DImY9zDTOsinBIlzo2dTivNMnod40RnMMkAWj9R7
	 CdpYOnk8EkzQUngolYJUzPfGNLZT2ZA0z2iMcUZMlNbQ1N2YoUeFLJxxEQ+EQA1PyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBDl25B5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBC7606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBDl25B5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D351F000D9;
	Sun, 20 Dec 2026 10:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763002;
	bh=R3zMhd+axTrqdaPrQJsEJuETUbTtXFDmZD+RRE1MTCw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GBDl25B599YSN2XpEKg+BatWPcfz3WivnyFb+qsXgsEBVd7LZGaENQli7ZiT5712X
	 RKvvs9NJ8lNSagBCmj5RFD1QONW3mXOCGbVi2eGi/mQ1t7L/lr7x+zHR3xvjmfOBgT
	 FrUf9UhnXaXZWl4QF5mvi1s1EMGIf7Df3oQyUhgwTmyc7lVtZimnq2koiruzPt8RAk
	 pADf3last0RXdAOHB7dXjN1KVPFu8um923fJlVai4TeueMHj29i2vXJ8ZlNZcsBOP9
	 wKRJKOY0nv110XDT0woJH6CefHIPSBPzLMaGmX7VygVw7Rsc3fBP9YMj2ogRwloyIq
	 vpJufVLu0dyUg==
Subject: Re: [PATCH net 1/2] seg6: reject malformed SRH during decapsulation
From: netdev-bot+sashiko@kernel.org
To: 1578597627@qq.com
Cc: netdev@vger.kernel.org, andrea.mayer@uniroma2.it, dsahern@kernel.org,
 idosch@nvidia.com, kuba@kernel.org
Date: Sun, 20 Dec 2026 10:36:41 +0000
Message-ID: <179776300117.3147.8854140924587268819@kernel.org>
In-Reply-To: <tencent_542041B32001187FB9B1859D84C39E934E05@qq.com>
References: <tencent_542041B32001187FB9B1859D84C39E934E05@qq.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, decap_and_validate() in
  net/ipv6/seg6_local.c drops some packets it used to decapsulate.
- [Low] seg6: inaccurate Fixes trailer cites 5829d70b0b6c instead of
  140f04c33bbc

--

seg6: reject malformed SRH during decapsulation

With this commit, seg6_get_srh() returns an error pointer when a Routing
Header is found but cannot be parsed or validated. It still returns NULL
when there is no Routing Header. The seg6local callers now reject such
packets, and seg6_icmp_srh() and the BPF LWT helper treat error pointers as
no valid SRH.

> diff --git a/net/ipv6/seg6.c b/net/ipv6/seg6.c
> index 8c2b156c227a7..2c694bd63c097 100644
> --- a/net/ipv6/seg6.c
> +++ b/net/ipv6/seg6.c
> @@ -79,20 +79,23 @@ bool seg6_validate_srh(struct ipv6_sr_hdr *srh, int len, bool reduced)
>  struct ipv6_sr_hdr *seg6_get_srh(struct sk_buff *skb, int flags)
>  {
>  	struct ipv6_sr_hdr *srh;
> -	int len, srhoff = 0;
> +	int len, ret, srhoff = 0;
>  
> -	if (ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags) < 0)
> +	ret = ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags);
> +	if (ret == -ENOENT)
>  		return NULL;
> +	if (ret < 0)
> +		return ERR_PTR(ret);

[ ... ]

> @@ -100,7 +103,7 @@ struct ipv6_sr_hdr *seg6_get_srh(struct sk_buff *skb, int flags)
>  	srh = (struct ipv6_sr_hdr *)(skb->data + srhoff);
>  
>  	if (!seg6_validate_srh(srh, len, true))
> -		return NULL;
> +		return ERR_PTR(-EINVAL);
>  
>  	return srh;
>  }

[ ... ]

> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index 27157a4456b54..b76e98effd74c 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c

[ ... ]

> @@ -256,6 +256,8 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
>  	unsigned int off = 0;
>  
>  	srh = seg6_get_srh(skb, 0);
> +	if (IS_ERR(srh))
> +		return false;
>  	if (srh && srh->segments_left > 0)
>  		return false;

[Severity: Low]
The Fixes: tag points at 5829d70b0b6c. Is that really the commit that
introduced the bypass?

As far as I can tell, the ambiguous NULL return already existed in
get_srh() as added by 140f04c33bbc ("ipv6: sr: implement several
seg6local actions"). There, get_srh() returned NULL both when there was
no Routing Header and when pskb_may_pull() or seg6_validate_srh()
failed.

The same commit added input_action_end_dx6(). Whenever get_srh()
returned NULL, it skipped the segments_left check and
seg6_hmac_validate_skb(). It then called ipv6_find_hdr(skb, &off,
IPPROTO_IPV6, NULL, NULL) to walk past the bad Routing Header and
decapsulate.

d7a669dd2f8b ("ipv6: sr: add helper functions for seg6local") later
moved that logic into decap_and_validate() unchanged. 5829d70b0b6c only
changed how get_srh() finds the Routing Header: it switched to
ipv6_find_hdr() and to a pskb_may_pull() based on srhoff. It kept the
NULL-on-error behaviour it inherited.

The follow-up patch in this series, "seg6: enforce seg6_require_hmac on
decapsulation without SRH", already uses 140f04c33bbc. Should this one
say the following instead?

Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")

Both commits went into v4.14, so this does not change which stable
trees pick up the fix. It does matter for anyone who uses the tag to
find where the defect came from.

[Severity: Medium]
Will this now drop packets whose Routing Header is not an SRH (type 0, 2 or
3) and has Segments Left = 0?

End.DX2, End.DX4, End.DX6, End.DT4, End.DT6 and End.DT46 all use
decap_and_validate(). It calls seg6_get_srh() without IP6_FH_F_SKIP_RH, so
ipv6_find_hdr() stops at the first Routing Header, whatever its type.

For a non-type-4 Routing Header, the type check fails:

net/ipv6/seg6.c:seg6_validate_srh() {
    ...
	if (srh->type != IPV6_SRCRT_TYPE_4)
		return false;
    ...
}

The call chain is:

input_action_end_dt6()/dx6()/dt4()/dx2()
  -> decap_and_validate()
    -> seg6_get_srh()
      -> seg6_validate_srh()

seg6_get_srh() now returns ERR_PTR(-EINVAL) for this, not NULL. The new
IS_ERR() check then makes every decap behaviour drop the packet.

Before this patch, NULL meant "no SRH". When HMAC was not required, the
later ipv6_find_hdr(skb, &off, proto, NULL, NULL) walked past the Routing
Header and the packet was decapsulated.

Commit 5829d70b0b6c, named in the Fixes: tag, added this check so that a
non-SRH Routing Header would count as no SRH:

	/* make sure it's a Segment Routing header (Routing Type 4) */
	if (srh->type != IPV6_SRCRT_TYPE_4)
		return NULL;

RFC 8200 section 4.4 also says a node must ignore an unrecognized Routing
Type when Segments Left is 0 and go on to the next header. The comment in
input_action_end_dx6() says it accepts "either an SRH with SL=0, or no
SRH".

The commit message doesn't mention this change. It only says that packets
without a Routing Header keep their current behaviour, and that
seg6_icmp_srh() still ignores non-type-4 Routing Headers.

The commit message also says:

    Return an error pointer from seg6_get_srh() when a Routing Header was
    found but is invalid, while keeping NULL for -ENOENT (no Routing Header).

Is that description accurate? ipv6_find_hdr() also returns -EBADMSG for
truncated or over-long extension header chains that have no Routing Header
at all. The ret < 0 branch above turns those into ERR_PTR as well.

In decap_and_validate() that second case matters little, because the later
ipv6_find_hdr(proto) fails on the same chain.

The rest of the series doesn't change this. The follow-up commit "seg6:
enforce seg6_require_hmac on decapsulation without SRH" touches neither
seg6_get_srh() nor this IS_ERR() rejection.

Could a Routing Header with type != 4 and Segments Left == 0 be treated as
no SRH? The error would then be kept for malformed type 4 SRHs and for
non-SRH Routing Headers with Segments Left != 0.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_542041B32001187FB9B1859D84C39E934E05%40qq.com
