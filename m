Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632536;
	b=ot3hYxq8GJWBrZ1dJSNK74ziupxm2Q55w6Fwnum9O3ZVry0PKP1STdMyiz3L/a/4oimG
	 B0M6Qze0nNJcMbIqkxXFtS9phlWD2b6JgXaC8rtwerkd45TEs3DE9qi7MzIXLPdtSNw+A
	 Lp6zHUJOJ84klx1t1w+9dW5NNksZSBQoD9oNOjbgfgjbwlIjOyRVSBSjDdGTMr7JIRpTC
	 DNiUr3l6pogxUcJQ5omHJZXiml6RZPWDxtm3yfgrKza5Ech9t8cEZVvoRVCxIPxJRItZc
	 r6eJcM7orZMgYz9051HxKzDhqvyERiQQhrrUBQsO4XjFiqy3bjaN5E/+od+j0U8wWjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Sf0VcjB/iiR4pWfCRxLw00L0slz4+VQ7Yyd3HybFvFM=;
	b=qwK9MKNnJtbRSLgaU8wqWUJiYWz0goIxMt8B4hO+4o3DeIUKDLtDR9WQhGrBJfur4YKt
	 6QYa1QgbmsBQWjX8ZH0j/8Ocncq4doke6Ql9xYMt3gefpxTPoUhjzJRmNPSSMutttiPVj
	 /CsfP0eii2bBQ9zSZmQdrCDEVjZ0q+GW8M0WiSQsloM9IOW9iPf4GZVadX5GlUWDs2Jpl
	 5LJnybv2FW6kRpQIfTQKJrDaXWQaC1Yrrmx32DQ9o+F8GrDjEpHJLu9zpBOmM7uE4Lwv8
	 pnvsKvaQTNmjSB92oJeDLsqwrl5IE6oXkUqtLr62qKou3bxF2ZAdA5ZCl8iFbHJszSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQIjWNdp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5653F606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5653F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQIjWNdp
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5364d86f7f0so40457821cf.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 00:35:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796632535; cv=none;
        d=google.com; s=arc-20260327;
        b=jbQ0RcKAFjwGAekAfMKg2zwxf7+EPYMg5empBPCWloMS+g056HaNhtQ98iy9eGNsyj
         2ff8yVEWR5JHLIYZ5UZukE/SRU16jSPmLIwroZv2TG+YFG4ssJiWCuoszv+8aCKAoN7R
         SdrpgeYfUo8pVZGGnzXGOUwpWP1K+Wmn7Hl++ljEk7J/hDJPR1Un8tHUCatYZnm2RPPQ
         sRi2uSQQUmrR9ed9PlKf7WpiV6+vrLxBleTGHfmXfr2iDQK8JYFBcxIgCQLGX4lcFBos
         BEMAGtleUoiLHrYbEqfr6GLXLpJiDXaxDzkVciuoccKsIviMGRZ9/IUuWt+fXy9Z+/mE
         Yrog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Sf0VcjB/iiR4pWfCRxLw00L0slz4+VQ7Yyd3HybFvFM=;
        fh=uNv4BTTND96hOMOMs8tumdUZynh2QUQcto3r/1cxx9Y=;
        b=m1J+DvT2pStfgsNez68uEiV1pkm/nqu2D0vJXjZ9mmOaqqaYpH8eg9heJKuBPOzkg5
         wMHkbNSvPlCLUmd8qcML/18Je0oQEAIJwrd8/nQ3EWHFV/j9QzlvsbIAdep/lCNAf7eO
         Gxjg23VvZlFpFhkICYFk2miyRGJU0A/WvX9VkTGQDrVkhq3XDb+XOoxtvgthJSRJmMPj
         y1ynLoUr9kpQEin2kEIWPAynipNckBf0wSEZOJWAIFItlX2HslQOXM+i3rPxrJrCL27e
         zIiptH7uYxUBDDrrhV+Q3iTZ5BhVKaR9dGXnnAOIuU6gRoNN6ov+hcy5C0dOWxBysoo0
         C3rQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632535; x=1797237335; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sf0VcjB/iiR4pWfCRxLw00L0slz4+VQ7Yyd3HybFvFM=;
        b=QQIjWNdpK/mH2HdfuPyywKVlXyp9KjCBzfnu6HKAmRUOyW4WIycjtq3oWetzTikCeL
         UEC8ZUYGuzHH+7ccfh7M8+SBTPPgVfGM984LhWDklDRSQxxoD/oS7xqykaCDcRvTdQDl
         59X+h7XcBVWI1Q+3hjh0NfA/66XYO0LDAP/W2mcLNzbZC1axiKRFrILohwB56RchKMyY
         Tmtjn4wg19mDvte3+QW5PR7sqaBhWlS4NO08L46+BxE5CFIakIiU5e/haV3qkyqvWaI4
         dBlFk8xOT+f0+/ZAUR+GnBOQ1hnKzr9vSTlbLVAcN2hACSfyoFbKedVYFc5jHaI1F+4O
         pawA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632535; x=1797237335;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sf0VcjB/iiR4pWfCRxLw00L0slz4+VQ7Yyd3HybFvFM=;
        b=d6YCmbUWO84ivqGfCy1jJIZIvCNxxZIfK2kO5gni4z2+WbF+N2YKFg4saGb5JUSgtm
         s+UymyDG/Y2GP2jlI1LlbPAP059LteP87+pfRMvEHHxv79x9DbKKHuWveYu201Ptjqo7
         vQJWb+Q6WD2sc/4rIcVURxSseziOvMvOWMtkx/MCRDU/8sCJOelwtZQ3B1/GsgZDHoxr
         bssu7mPBhO9RcL/tf58HHINHU+zcmNIgzN61oeC5HCn4YajvheMlyljZ3nQGhEC7DQUw
         bz39CuiHLqayHbexN/0Y91YclpBgIMDsqN7PwrmjcJocpZQgbv42bmNapn99jQMPY112
         gJCQ==
X-Forwarded-Encrypted: i=1; AL+hErGCp7BvPsKa1ae+rLqbl4MYwo3BNyid21+NFkSdQuqKhapqe7nDg5a8HXtKnf/C+KiiAokboFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+px3WOtHWVGyAJYzV0pHZPBziokuHtQ+eojz4PUx9VHaT+Dylm
	pKRx4hVDPBZ8NG0nHucAkwqEV6F51SyuMU0i9V1/vSGAiNwEoLnNjcTWa2b1ZOykAAMF7oH9fxA
	1u9j8GDcOw1k+aJfeGrpCOKngj5vW5AY=
X-Gm-Gg: AZFdTZebcxEW91jzdY194y9Nr3l+jkcG3es+wc78B2txCZaIgfg1kjZle2KWZTUrMKf
	bgJ5vPxk3+OoaRnal/y0GcIUwtMI4EUB1TFtGOb0MYrEleHylyT8JjU9yN90FRM4qfGs5SkYtfY
	RjSk0JUbLSMq/vwNNOvNQfNy9EPaKcsMbxnXIltRAqRW85XLBkMxtfDSjXcF6+IJQbOgfL07Cjr
	d4o0lA0aOkpgVqFI4JV/OhVBHHbO6lx3RqfIa6ueCDfdfjVDk0iROxFv3yeyykM0WHGldqOf0Vg
	GVVTmLWajpI4Uvh5s/y0rAEJA0AFIh6H/6lQnRA5/UbaqPRfAtPXJx4VZrn47N8rhgaC+VlJQoH
	gsWbk4ouwvwPqT7lX0tjIGOwpK5N2xfUaEDuGuQ==
X-Received: by 2002:a05:622a:2609:b0:537:f05d:6ae9 with SMTP id
 d75a77b69052e-55e38957a42mr134604961cf.13.1796632535130; Mon, 07 Dec 2026
 00:35:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795767225.git.caoruide123@gmail.com> <56dff40001dac2b78e4d53ff9cdf5991751823bf.1795767225.git.caoruide123@gmail.com>
 <20261206141738.GA106118@shredder>
In-Reply-To: <20261206141738.GA106118@shredder>
From: Ruide Cao <caoruide123@gmail.com>
Date: Mon, 7 Dec 2026 16:35:25 +0800
X-Gm-Features: Aa3M54q5v31rbgjIwL117wshDRynleM85rWzcersUS__s4KmDzZAAa9QoD2yzc8
Message-ID: <CACveakQBx_jLJvpYV-eZU9kRb_q=Uqdzr3ozU5YSy71GDUxx_A@mail.gmail.com>
Subject: Re: [PATCH net 1/1] inetpeer: bound the peer cache across network namespaces
To: Ido Schimmel <idosch@nvidia.com>
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, dsahern@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, vega@nebusec.ai
Content-Type: text/plain; charset="UTF-8"

Ido Schimmel <idosch@nvidia.com> wrote:
> On Wed, Dec 02, 2026 at 02:08:59PM +0800, Ren Wei wrote:
> > -     peer_cachep = KMEM_CACHE(inet_peer, SLAB_HWCACHE_ALIGN | SLAB_PANIC);
> > +     peer_cachep = KMEM_CACHE(inet_peer,
> > +                              SLAB_HWCACHE_ALIGN | SLAB_PANIC | SLAB_ACCOUNT);
>
> Allocations are from softirq context, so I'm quite sure they are not
> charged correctly.
>
> [...]
>
> I believe that Sashiko is correct and this can lead to one netns
> starving others:
>
> [...]
>
> >               p = kmem_cache_alloc(peer_cachep, GFP_ATOMIC);
>
> A better approach would be to charge the peer allocations to the cgroup
> the netns is charged to by passing __GFP_ACCOUNT, preceded by
> set_active_memcg().
>
> I suggest targeting this at net-next, similar to other GFP_ACCOUNT
> annotations, such as commit 6126891c6d4f ("memcg: enable accounting for
> IP address and routing-related objects").
>
> pw-bot: cr

Hi Ido,

Thanks for the review.

I agree about the charging and the starvation. The try_alloc check before
GC is a bug in this version. It can fail even when expired entries are
about to be freed.

I plan to drop the global cap rather than keep it as a supplement.
The next version will charge each inet_peer allocation to the memcg of
its netns, using set_active_memcg() and __GFP_ACCOUNT. It will target
net-next.

Memcg charging is not a host-wide bound. A netns in the root cgroup, or
in a memcg with no effective limit, can still grow the peer cache. This
includes init_net. Is this direction and residual risk acceptable?

Thanks,
Ruide
