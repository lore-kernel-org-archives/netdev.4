Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963392;
	b=c0R3JKyiHFhswzU0r4MJGpMNC5y8I6PxUvNjd/74ffGx8/P3byr+7Faot3gWKg6Ry+AE
	 /WrZSrr86ygTPuedhk4WcEEIvTUqYb7WAdRud4md+0GH1sl3vw28CBlySRP5iRNHO3a8r
	 AGFrDQRtr3w91DGo/s1KNfyt15vEJjlR8hW4/48Wg0iuiatiHVlaGm7kwNOyiXCqW/86F
	 pGzUhvtgxvGRotgwgl1mIrX6OfVFNyCQMj0NElsncSjYwduXVp/O+GgbrsSvFJkuwG7VX
	 DHB7ADMMQvHX5C1WA9rUvr8HOFxbiXBAFFVyNdGnMpwZ0ZMaFu+ywQONHzZExUCQi3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status;
	bh=4v8mi4W3qb+CiENGBnSJfb43TAh4L05pE47Q5zMqR0M=;
	b=eI/0w14mC/Z9Pyb3rh1KzL9471+1qjaY0FL1MAedZJoHP/d5KoNmfLcYEE84Efu0+08E
	 VTrLk9DUpge6kRIGMMXeN2R2rQqWvzWLxUw2lvsUYDCpTjEDF2fy3+ew5dVwALeAeA5Po
	 rV6ozaIqEiEP2/lOttcIrhSOgDTsKzyUdlzT6RhHhLYR7MVkWVzN/FdxmdGo/I2hTUB2X
	 dDBiIMOIfWL9DqYBDNeoUd0QXqugcgyAtp/m7o6mgVa4Vn8aZQhPp3BL+2GNd6SsNRJo7
	 11dZYcZ5cDBT/tNTaODWeDrajHDO/FGuyonTin0P+gO9gWWtLT7CUO68adOX5fq+myw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=DpPvJifj;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=msCDbomu;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBD48606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=DpPvJifj;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=msCDbomu
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BMIFdMZ017689;
	Tue, 22 Dec 2026 19:15:45 +0100
Received: from [192.168.50.174] (unknown [160.80.96.8])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id D172C1202ED;
	Tue, 22 Dec 2026 19:15:34 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797963335; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4v8mi4W3qb+CiENGBnSJfb43TAh4L05pE47Q5zMqR0M=;
	b=DpPvJifjdll8sYUdCzU4pM0HkLgQFCb25/QTWQWPopyJpZ4jOdU88AGRD0AndVXAhELV2c
	GGyt2ZrXJvmtzQAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797963335; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4v8mi4W3qb+CiENGBnSJfb43TAh4L05pE47Q5zMqR0M=;
	b=msCDbomu7sl44+hNQuAKea+IhH++nueew6HNek8KN5NcGqj9FYC5x+lUlxialS+TAgUs/w
	s2JLHvWwXcy5mQ7452H/C+jXMsRqKw7fJ/O/viwYFOTfyNGUKt/qWlSgxe0gxoBz37tBId
	lj5Hl18/O5s5CzB6YVu36AN/ZW2Jas3OwkXeHmt69gjxVL9oenJn1VpnULDRNOy/rBGYeY
	A8Z0WE2R8S5WB4NAiMtx/zRPjuCPkdfZymOIHHgwydv75C2D2kbmzmUakwy6eXTaT9pgD8
	gEVGcfVepacfx/k008gQbjpvWZT+zhNOg0cq/fMcRvis+nHcP/VyN+AIIhi8tw==
Message-ID: <28320abf-cd89-41bf-b9f9-86a4c213a1dc@uniroma2.it>
Date: Tue, 22 Dec 2026 19:15:34 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/2] ipv6: sr: check destination address during SRv6
 HMAC verification
Content-Language: en-US, it
To: Yunzhi Ke <1578597627@qq.com>, Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
        Ido Schimmel <idosch@nvidia.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>
References: <tencent_DADFAA718BBD8FC3999352E0425323411505@qq.com>
 <20261221035653.c1a4f50297b167de355f0de6@uniroma2.it>
 <tencent_D00567AD8090267C8205BE52E3197B0F4706@qq.com>
From: Stefano Salsano <stefano.salsano@uniroma2.it>
In-Reply-To: <tencent_D00567AD8090267C8205BE52E3197B0F4706@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On 2026-12-21 09:27, Yunzhi Ke wrote:
> Hi Andrea,
> 
> Thank you very much for testing encap.red, l2encap.red, and NEXT-C-SID
> on net and pointing out these regressions. I agree this patch is not
> ready as-is, so I will drop it from v2 and follow up separately once we
> agree on a design that preserves existing working configurations.
> 
> Regarding your specific questions:
> 
> 1. "or at a different segment" in the commit message:
>     No, that wording was imprecise on my part -- thank you for catching
>     it. Since RFC 8754 section 2.1.2.1 intentionally excludes Segments
>     Left from the HMAC text, HMAC verification cannot prevent skipping an
>     earlier segment in the same authorized segment list. What I meant was
>     replaying a captured signed SRH with an arbitrary destination address
>     that does not match Segment List[Segments Left] (for example,
>     diverting it to an unauthorized End.DT6 SID or local address not in
>     the segment list). I will fix that wording.
> 
> 2. Wire compatibility of adding D/RESERVED to seg6_hmac_compute():
>     You are right that changing seg6_hmac_compute() unconditionally would
>     break interoperability with existing kernels using the draft-05 HMAC
>     text. Any change to include the D/RESERVED bytes would need to be
>     explicitly opt-in (for example, a per-key flag/attribute configured
>     via netlink, keeping the current draft-05 layout as the default for
>     existing keys).
> 
> 3. Preserving encap.red / l2encap.red and NEXT-C-SID:
>     Your testing highlights two constraints that make an unconditional
>     daddr == srh->segments[SL] check in seg6_hmac_validate_skb() too
>     strict for current Linux deployments:
> 
>     - For reduced SRHs (encap.red / l2encap.red) with the draft-05 HMAC
>       layout, the first SID is omitted from the segment list and the D
>       bit is neither set by iproute2 nor covered by the HMAC. At the
>       first hop (SL == Last Entry + 1), a receiver using draft-05 HMAC
>       therefore cannot cryptographically distinguish a legitimate reduced
>       SRH from a replayed packet with SL raised to Last Entry + 1 and a
>       forged DA.
>     - For NEXT-C-SID (RFC 9800), once an intermediate node shifts the
>       argument into daddr without decrementing SL, daddr no longer equals
>       srh->segments[SL]; and as you noted, at the terminal SID (End.DT*,
>       End.DX*, or a local address) the receiving route may not even carry
>       NEXT-C-SID flavor metadata.
> 
>     Also noted on the ordering in ipv6_srh_rcv(): a future check should
>     not silently preempt the ICMPv6 Parameter Problem returned for
>     SL > Last Entry + 1.
> 
> Before writing another version of this patch, what direction would you
> prefer? For instance, would an opt-in mechanism (such as a per-key
> RFC 8754 HMAC format flag that authenticates the D bit and enables the
> RFC 8754 section 2.1.2.1 DA check, or an explicit strict verification
> mode for non-reduced / non-NEXT-C-SID deployments) be acceptable, or do
> you see a cleaner way to protect the DA while keeping mixed old/new
> nodes working?

Hi Yunzhi, hi all,

one comment on this point, on the specification side.

For NEXT-C-SID, I think that the open issue is in the IETF documents
before being in the code. As far as I can see, no RFC says how the HMAC
destination address check works with the NEXT-C-SID flavor:

- RFC 8754, section 2.1.2.1, compares the destination address with
   Segment List[Segments Left].

- RFC 9800 defines NEXT-C-SID: inside a C-SID container the destination
   address changes at each C-SID, while Segments Left and the Segment
   List do not. It does not say how the HMAC TLV verification works
   with this flavor.

- RFC 10094 (November 2026) updates that sentence of RFC 8754: the
   destination address is compared with "the address created by mapping
   from Segment List[Segments Left]". It does not define the mapping
   for NEXT-C-SID.

So an implementation has no text that says which destination address
to expect after one or more NEXT-C-SID shifts.

I plan to bring this to the IETF (6man and SPRING), so that the
expected behavior is specified.

About the direction for another version of this patch:

1) The replay with a modified destination address is real: Andrea
reproduced it. The question is how and when to address it.

2) For NEXT-C-SID, I think that we should wait: the first step is to
see how the IETF decides to update or extend the RFCs, so that what is
not specified today gets specified.

Until then, I think that the handling of HMAC traffic that uses
NEXT-C-SID should stay as it is today.

3) The above is only about NEXT-C-SID. Without the NEXT-C-SID flavor,
the expected behavior is specified in RFC 8754, and I agree that, in
principle, Linux should get there.

Personally, I do not see this as urgent, because I am not aware of
any production network that uses the SRH HMAC.

Within a single SR domain, the HMAC is not used in practice. The
domain is protected at its boundary (RFC 8754, section 5.1), and an
attacker who can inject packets inside the domain can do much more
than replay an SRH: the HMAC would be the least of the problems.

That leaves the inter-domain case, and I am not aware of any real
deployment of SRv6 across domains over the Internet.

But I am genuinely interested to know if I am missing something. Do
you have a use case or a deployment that uses the SRH HMAC? And if
anyone else here is using it in production, please let us know.

Any change in this code has a cost, so my opinion is that the
community should first discuss whether it is worth merging.

Assuming that it is, the open point is how to do it without breaking
the configurations that work today, however few they are. I think
that this is what you should focus on.

FWIW, given how many configurations are affected, my suggestion is not 
to send it as a fix for net. My personal preference is an RFC series for
net-next (subject prefix "RFC net-next") that describes the design
with its pros and cons, so that it can be discussed and tested before
anything is applied.

The RFC series should include the detailed results of tests with good
coverage of the configurations that work today, also with nodes with
and without the change mixed.

Thanks,
Stefano


> 
> Thanks again for the detailed review and measurements,
> Yunzhi

-- 
*******************************************************************
Prof. Stefano Salsano
Dipartimento Ingegneria Elettronica
Universita' di Roma Tor Vergata
Viale Politecnico, 1 - 00133 Roma - ITALY

http://netgroup.uniroma2.it/Stefano_Salsano/

E-mail  : stefano.salsano@uniroma2.it
Office  : (Tel.) +39 06 72597770 (Fax.) +39 06 72597435
*******************************************************************

