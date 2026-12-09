Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859203;
	b=geh8766cncGhyq/GN7wPHSpd1ny9ri65h9F3ehtXA7IQj/uysLKLd4+E9KmDwaQ3XqF4
	 nYeZSfwNekqOr60HcpDQ/2ztyJeS2CyBNdNVDPM25aRznz1FOK1zKd8gCW64q6v8nfwCz
	 83tiQ8jHb8PFYje5ZczYPtX1ya+gKb3ygU56O5p0ERQQ74qyZikIVkU0i0EXT75rhgVbE
	 YVbrjVT3Q9pjtF+a7Egffoo1hOaIik5Y2ZXto/2Kc1QIQKHh/5U42++1bpQV+pEHite2C
	 i1/TmRfB8rvdF0ksrxZvQkbFuKzYFrHgZu9+MFqsy7VTJB71KkJa8SwMIaksLgq8fRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ugizhs7FKCCoOeXyexxSfnnNPCK0nrIhFdd1cyrfUU0=;
	b=NkaY0f8epSHWuP8XpwVaOW8PSBonkBvcj7AGz0gNMaEJ25PMswOxYN/c7Eg9uVDc+eyW
	 VPT1ACihLJS/cs6meIUZAwuMb3pMJCfUIwWpzOLLugRs9qDdjsZS5kT3GwPbHHZDf/x2s
	 Bs5Z/+Eev1MpltP6kePXRqluH5XgdxxvZNjxT/oSldHQVjRhX+/p58/W1dQ5bJpEZo4AB
	 oBx8kOHdORRyfgCI1cq7CQB4Ih4mSUbIBUuNZLpK7kxD04M9k/x7AzdPB5jdg4uxmYg3L
	 tMakllU0d/gx7S9Gjy9lwMv3E+4l0h1bDFityEGPPgVW/Q3SZzKmMpsEvddyxvj6QUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f335ByqZ;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B13606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 23:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f335ByqZ
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d32919a3so34205686d6.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796859202; x=1797464002; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ugizhs7FKCCoOeXyexxSfnnNPCK0nrIhFdd1cyrfUU0=;
        b=f335ByqZ5hveJSnKuIkwdeL4V3hAnGNHzeuoQ4Y4kFV3QZMoWarRdJl+txIdfjjPra
         dN3yH7rlL6jwJ/IrxWrenGoiVYC4pNebt2Oojyi+otND8F64UVSXkvZTow3LYyw0xKUB
         jnV2cU4CuOPbmwhhgTCBTdZyB9PqJfagDfA39xKqEq8PHyLr9XI+31b94b09AoqX2OnZ
         eLsHgZ3hVCN3DhuvMAXLT4n46ZxXNPT4S0gO8szHI1YUnChlRfASD0lap9xauZjKf6Xd
         A919dsI+j1a0/hu6G8FvOEPaDAFMmEE4eA58VRQekQhrCOLyGW+t+81kcOrtpOTdqvrA
         07YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859202; x=1797464002;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugizhs7FKCCoOeXyexxSfnnNPCK0nrIhFdd1cyrfUU0=;
        b=TY7S5dHAt+bGcrkSqlGpKy2Sfv8BSoO17UuncSe2Dbfw+bkbfRQzwNfjBk1mGABh49
         M4PYeQz0+Eh8tQ09Yd4KdL2srplWfVX/76Dj6eT1muoyfwPojwgP0q+xHa+sF7FT/EtI
         fAEQhEfnx5VVyzxG2aVVHx5mehF+U+0EF+BCfna8sfXgXPzhsoIWLBNVE+BTvuftOY2u
         UmHSzlhWheAp1N80cLOs4dC96GOa9ix+Clg96RQQETES9ImSaIWmDmnu8/Yl3qEc0Q07
         AD5xA9JJSIRMikjhPAJoiYOWf4EHXD2PqwMvdhbAvL+OgmG2eties+YOQKLxiFtDrKM7
         rlEQ==
X-Forwarded-Encrypted: i=1; AL+hErHLtIdB2NJ1iVi8jXfgmnBRkFVlGtvKy7+2wcCHebKWVK/Ec6MPI3VTtwC95yLOFzxr6ShYV5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sTrUk5lFuMdaJI9/yKpkdDoZU82m063uVpsb8bvAg9mcJtanN
	afrgf2uLs7ezngNCQv42DVs3ITl5ivRxK6c88FW48FpkXlpV4sf/m68vCUYrdwbvDhIUnrc+P70
	xfJ4XxJBKaQ==
X-Received: from qtblp14.prod.google.com ([2002:a05:622a:a58e:b0:55a:d364:f88c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:38c:b0:536:6ff4:6529
 with SMTP id d75a77b69052e-55e7da747bcmr70211931cf.64.1796859201687; Wed, 09
 Dec 2026 15:33:21 -0800 (PST)
Date: Wed, 09 Dec 2026 18:33:21 -0500
In-Reply-To: <a418afbc8b6a4cf38a39297bd2bec529@kernelpatch.local>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <a418afbc8b6a4cf38a39297bd2bec529@kernelpatch.local>
Message-ID: <willemb.255cef1f201a@google.com>
Subject: Re: [PATCH net v2] net: ipv4: reject invalid fragment ranges
From: Willem de Bruijn <willemb@google.com>
To: zhuorao yang <alex000young@gmail.com>, willemb@google.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

zhuorao yang wrote:
> Please see the source-side length validation and change log in this version.
> 
> From fc7e5b355339d129b6a61d7765cb32bd43088c14 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Wed, 9 Dec 2026 17:45:17 +0800
> Subject: [PATCH net v2] net: ipv4: reject invalid fragment ranges
> 
> inet_frag_queue_insert() assumes offset is smaller than end when it
> inserts a fragment into the interval tree. nf_ct_frag6_queue() can
> violate that assumption for an unclipped IPv6 skb.
> 
> The shared helper now rejects end <= offset before insertion. However,
> pskb_trim_rcsum() does not fail when an skb holds less data than the
> claimed fragment range, so a short skb can still be queued while its
> metadata describes bytes that are not present.
> 
> Validate the fragment range and the length remaining after pulling the
> fragment header before adding the skb to the defrag queue.
> 
> Fixes: c23f35d19db3 ("net: IP defrag: encapsulate rbtree defrag code into callable functions")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>
> ---
> Changes in v2:
> - Validate the payload-derived fragment range at the source.
> - Reject an skb whose remaining length is shorter than the claimed range.
> - Keep the shared interval check as defensive hardening.
> - This addresses the zero-length fragment case reported by Willem de Bruijn.
> - Link to v1: https://lore.kernel.org/all/20261201031146.56825-1-alex000young@gmail.com/
> 

Patch did not apply to net, so patchwork could not run its tests.

Please rebase and resubmit

pw-bot: cr
