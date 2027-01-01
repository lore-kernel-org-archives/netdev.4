Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798773670;
	b=V0vvKkgIkmQckknwWwz3xx/N/YromAbFP0ugC+JZXvS1C0s3LIhbHvdqkUzcwHk64Vt3
	 YWLXK97a36QV+MPj58N0tEPABqU2rVriDNU0xo7iAmx48vDcnf+SRJI4+biHQvhPJj8zE
	 VBsSy6OPS1KRWbJLI9mNs+5tRZfTgdye5KG6zjCfGrb6vI2pJSJswFelJ1RcKrd/o/KMp
	 I+BbHhND1a6ba0bUy7zhpu+HlaFeL6fxND1fVLWZjYTk2XtwknjQbfZaWo4CeES8YkFw6
	 bn4Nv9O4HGhmO4ECYc3Z0zswNJ0i0ssNUtvac/5fOmfTU0DBkXHDNld71jkkGQyXpuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cnZ+oxH4mn+xPX7X44eDNW+nIYlNuDSGFum75VktDko=;
	b=WRkWsvziFK9hN7He+J5CVrxjZ1Zq1iuzn7jblMWcAbGs3I3WYzYqu0vb4u618f8uDNaF
	 9OiJo9Lp+TTiDsl0RoXdgN8mlU6L72lTzQfq0u/L/OJphNy15JyYLo0Tvwmvh1SR8YClq
	 GgXG5713E1FPM8LVXXYBOZaFMY43D/VAsrDRlXK3h27+/rQYoWq5EnLV8G+MAWAXKDOOP
	 92TVv+f5IqV6a1JUeWiymG5eqEw3HuG4WLbR3n7+TrNvQ89aFHg2tCTaUZWSewbVsOsIX
	 MaUzRRN75f+el6DY+LTtVxoXo6ZUzL7SV+XzUn5tTQRAyPhcFyYh0OEUKimJroGpvng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRsgsrtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC28C606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC28C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRsgsrtQ
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so1002052a12.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:21:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798773669; cv=none;
        d=google.com; s=arc-20260327;
        b=bMBXXJJIRvltJNOy9YDktxomAjmcF8IZjabq+Ep/xBRu0vLlHolGUxNNT2qi2rro13
         wgAQH1r8N4Lz6U5lnosqIaY789RzqUzz7lmSJeMfngBtR0mBMpRKz3j4ozW+xBBYUD7J
         /rZJUKYDoS6xcbOiRXYf797l2cioCWXnO8QFXJNdAkXK8NzsR7VeEP/GiXo1eXVT1x+g
         CrGoRPrMtm7H8PIV8y93PXJe2ZFr+ce4A1Hhj4cVQnQlKgR1KEImF+7jO/5yeaW/FYwO
         SHMcubJtHED38FERvlof0ddX7VXn5Iy3CrKJ+Ke6e+Z5KjXODG6r305EcA4Gxc74hAIf
         i2YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cnZ+oxH4mn+xPX7X44eDNW+nIYlNuDSGFum75VktDko=;
        fh=YTHydfci7DZoHo0xpIbkIK3mA50GGKWJZMPsiYhQwMc=;
        b=eJ46HJQ2uuJdnbcVAzW5/1upFC/psCjoq+U90es8ATG9+xIgMF2pceCQNiabGUQu9B
         oIx1IQBg6tIJ/KZxGvNuyoJNGscrFDWEwVIByrMHHsI06q9/caRCBcTbA4eLtDh2hmpS
         1PpSocs1DMgLEiUYM8mChJpJdVJIHdOFt9ysBHDwuV2XUot68WGrunOiUAdPnyJ7eBQ9
         lzTDKVaY5V8Vih3v16/NDUXvs/HR9gtnGakExmDpzopIzxWyhxxETs4HcfA0yB7eVUpz
         itwg3oS9AfLT/xLF9PNDn5Bex4tEVSH+8gRbBwa11VR5QMSFZJwkncB4cMyG+c7jQfUp
         7Yvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773669; x=1799378469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cnZ+oxH4mn+xPX7X44eDNW+nIYlNuDSGFum75VktDko=;
        b=kRsgsrtQ0OAn6FRkQM1YmeU3biNVvSnHqJPqP4waO/dmsK5wX6G9NgQAQgcoghKEo9
         oVe6z4eNqvEFfwvYvs+ungcJx7Z24UNNmKuDLJ+XJ58B/4AigBVTp6TR4O00OfbiYadQ
         pdSU0ZFECJC7YEgLELDUgksN62KP1VtmnmvLNsrTw0rbNLHWtXtS+jGjs35T9aguQ+pg
         TGaBbIzlmfZZwfktOALWmDZPJwnBBynbdosyZgMJ9AwYiuooFBzAD4/NJtPPf/W2SMhf
         Iz+DejBWfg2mpCfZ4bIVZDfbrEfO4CldVbrXcdftUUGwmb30qjXhXaJagBXJh0YO9ns6
         XTzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773669; x=1799378469;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cnZ+oxH4mn+xPX7X44eDNW+nIYlNuDSGFum75VktDko=;
        b=salzCyh0QlElSBQfq6+Z1sJSZqj6XqtGm2Z1wBh91qMfpjx7vwaa4N+CIry/p5K+OC
         2e13GCczNeJbv2v8ym1h04uPl6GYHhf6Hg53Yo3qses6qLTWUdZvL0u+TetxK1PH0fP/
         hXrLRfGEz8/5KJj3lkIL/0UwpRDZyrSl4epRyfBxhu8Eo7qmr9KTQbyw5WO6ntEjyogo
         tM69Vul+B8GTJKto3ZpELxeVYsaa2ZYIvo1uIp+IVS4Iscckvyu+TSUwlYzmWU+g2AYT
         ly6geMddzkCH7i/NJisIeP0KJTYrYu5cWyZnadJPrcnTuiG+20XQN4wgsvTWrbL+n6KE
         l5DQ==
X-Forwarded-Encrypted: i=1; AL+hErHc7ImPPKr2DHvYINXuPxbDlJoInYPolNg6mC0UAC6uAJjBSVj/BsIGPFi+ZZQmwoV68FpdxNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcXI1WFER5d/6NdoyPIn0pOK1+dYJ76awjbcqefqc8w4mKh9iZ
	eoL15q6k4QHHSiYCS15+ZFlP2rXmsyfj/3nvHVG3H6N8gIj9MtDdBoI/ZzYVKk3tK3sCAh0SiGr
	XNpByDKKSSNMtCuXcayW9OihJPVINQNk=
X-Gm-Gg: AZFdTZeqAmTOuzqn4LyOTAWqAlQ5Jt5qjdLeeSNsRXcWIvmgxf+RGdRY8oXYaCc9GyX
	KKG2z8170iDQpNU1lYCAa04tXdYgoMrutL0WUw4QQQlL6kGKS78u1BXU01JH6yWTZQwFjrIOrMC
	N/9aIF1fhj59sNWRxSlWA6A/VZLDqnQy7VR06R0ksfH7Hx44RTHyXCIYEzGe81nCoB/MXgO2eIm
	BKQIItgkP9OTkY6LZT0nC2Bpw6ryqqWbgeECAX2ySdM1Cwgq28E6LHaV+rXxZSqL575G/AKfp1z
	qtJCwvI6GB55HJumBlCdG+7jFO000VPHVWGHtDFfcQ/Zq1wgcbki0EMtCnKGJMamyeFgZQRJxsA
	iuvPL5BIekE46FsXaxFy6RSMFzwujtEkeQkw1eCYbn7+9T0Gb9gxmfpU=
X-Received: by 2002:a05:6a21:8b0c:b0:42a:1e28:9980 with SMTP id
 adf61e73a8af0-430daddce55mr25716419637.13.1798773668656; Thu, 31 Dec 2026
 19:21:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798598102.git.rakukuip@gmail.com> <0f73c1d3f895b68be0b374b3c66e140bae242cf8.1798598102.git.rakukuip@gmail.com>
 <20261231143142.GA2107207@shredder>
In-Reply-To: <20261231143142.GA2107207@shredder>
From: =?UTF-8?B?5b6Q6JO86JCn?= <rakukuip@gmail.com>
Date: Fri, 1 Jan 2027 11:20:57 +0800
X-Gm-Features: Aa3M54pLOx-oIRZ0UwDA6HhYbnF7mUpzzr2Gvh6xgOATqzJbRO5cbtXUBTwuQf0
Message-ID: <CANZytUzwyWXhyYn3Gp=GXkcJkuovQFBD_iZDDwKoOvnyR9ZNCQ@mail.gmail.com>
Subject: Re: [PATCH net 1/1] net: ipv6: rpl: isolate dst_cache by direction
 and flow context
To: Ido Schimmel <idosch@nvidia.com>
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, justin.iurman@gmail.com, nhudson@akamai.com, 
	andrea.mayer@uniroma2.it, mboone@akamai.com, alex.aring@gmail.com, 
	vega@nebusec.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ido Schimmel <idosch@nvidia.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8831=E6=97=
=A5=E5=91=A8=E5=9B=9B 22:31=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Dec 31, 2026 at 01:29:20PM +0800, Ren Wei wrote:
> > From: Luxiao Xu <rakukuip@gmail.com>
> >
> > struct rpl_lwt maintains a single per-CPU dst_cache (rlwt->cache) share=
d
> > between rpl_input() and rpl_output(). After rewriting the destination
> > address to the first RPL segment and inserting the compressed SRH,
> > rpl_input() populates this cache from ip6_route_input() while
> > rpl_output() populates it from ip6_route_output().
> >
> > Because ingress forwarding and local output can resolve the post-encap
> > segment destination under different routing contexts (e.g., ip -6 rule
> > matching on iif or VRF separation vs. local output in the main table),
> > whichever path executes first seeds the shared cache and the opposite
> > path blindly reuses that cached dst_entry via dst_cache_get(). Moreover=
,
> > even within the same direction, a single per-CPU slot without flow or
> > context validation allows packets with different ingress interfaces,
> > source addresses, marks, flowlabels, custom policy rules, source-specif=
ic
> > routes, exceptions, or multipath nexthops to reuse an incompatible dst.
> >
> > Fix both cross-direction and same-direction cache confusion:
> > - Split struct rpl_lwt.cache into separate cache_input and cache_output
> >   caches (struct rpl_dst_cache), initializing and destroying both in
> >   rpl_build_state() and rpl_destroy_state().
> > - Record the per-CPU flow context (saddr, flowlabel, mark, iif) under
> >   local_bh_disable() alongside each cached dst_entry and require a matc=
h
> >   in rpl_cache_get() before reusing a cached dst.
> > - Bypass caching when fib6_has_custom_rules(net),
> >   fib6_routes_require_src(net), or (on input) rt6_need_strict() applies=
,
> >   and avoid caching error, loop, RTF_CACHE, or multipath dst entries.
> >
> > Fixes: a7a29f9c361f ("net: ipv6: add rpl sr tunnel")
>
> So this never worked and it's not a regression? If so, why not target
> net-next when it reopens next week?

Yes, the shared dst_cache in rpl_iptunnel.c has been there since the
initial RPL LWT commit and is not a regression. Retargeting to net-next
and dropping Cc: stable makes complete sense.

>
> > Cc: stable@vger.kernel.org
> > Reported-by: VEGA <vega@nebusec.ai>
> > Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
> > Signed-off-by: Ren Wei <weir@nebusec.ai>
> > ---
> >  net/ipv6/rpl_iptunnel.c | 187 ++++++++++++++++++++++++++++++++++------
> >  1 file changed, 161 insertions(+), 26 deletions(-)
>
> From the git log it doesn't look like anyone is using RPL. I only see
> tree-wide changes and fixes for bugs found by audits / LLMs, not by
> users.
>
> Given the above, why not just remove the dst cache instead of adding
> more complexity to code that nobody uses?

Agreed. Removing dst_cache altogether and doing the post-SRH route lookup
per packet is much simpler and avoids adding per-direction/flow caching
complexity for RPL LWT.

I have updated the patch to remove dst_cache from net/ipv6/rpl_iptunnel.c
(along with select DST_CACHE under IPV6_RPL_LWTUNNEL) and verified it
with both bidirectional/multi-flow tests and lwt_dst_cache_ref_loop.sh.
I will send v2 targeting net-next once it reopens.

Thanks.
