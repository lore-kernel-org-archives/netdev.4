Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559000;
	b=tsSoahsocL/bMU+1BvPt5W9wcuxY7vBDPOCqZdPz8d5366AkbjVD/CzzkwoZEuJG4NZY
	 xal3Bbs16zl5/pHmSyq2rEM77eT6XKp5CVjinRAuNfgkeL8UtTivLJNtQWwtOaUj1P1Pr
	 BGdGRDGlpXZvNdI24k49Q7qW9JOjKOZmNTAtcD+b1ZvkHCafAQIDssKGmivTmxu4miGdg
	 qabGWy1K3g9UKV0qu8FCDypOpW/5PG7KqSReTGrjlqNtLaB+Id81AaoujQqWjyYlyY4JS
	 4eqNxdRMhfW4+QybYJiZT6B7Tp0c3xdH04lprkUfATsQkh7JZhrTlJhPWbHyT7nmnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=d5A8gDfkDRWMbC6UC+H7K7NY9zG/JztSH1AAI4mNcSM=;
	b=3umeqhQio5azOTCeGu1AthsxMopgCrBoRTd9n7OlPGUXTXSbGUR+zR7pE24LkB5pAM5d
	 aqbCocFW9npusGPQqmS0TopnEm0sAaiSSqa6TFR1FFl1bDXnDaSgXju28UJ4+BweJ4XIG
	 X7IL0g/CxST73oL3Cmt63AsAUgoKAMDPXT7u72rBtioS66MBzo1tipsjc7gdYPkqdLLl8
	 LQazNpV9SPB6ONY0R9Xfma0Q5bzuvhegpU3nSUTI0vguwAPWEq4Ak5vDNp7Eq1vS8pvIb
	 iC0pS47nLcrSkYvv8AUYDLfmv/P1xzqpKB9cIfC4LGgloWQ6C3WNBqkK6nGBANQEckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="NzccaX/t";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D6A606A681
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D6A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NzccaX/t
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1418245a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797558998; x=1798163798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d5A8gDfkDRWMbC6UC+H7K7NY9zG/JztSH1AAI4mNcSM=;
        b=NzccaX/tAZOxUDNv4SLPYBuL8bDOAfRwaFlgAf1YMPb3BUjkzN+QBk8iG1SA5uPq71
         H+NYSfdqdyr0q0QVRtCzSk29qr0YBSt66uAqP0gf14lxAuExLkO92zqdK6Vfqtl9P7HI
         ShSVDGPsbZvbffIn4hYP+pPNyrYCh/y3VwRuk5hl/v7qqDy9THkEqqB6zjufAQ2rW4IS
         uQhk7e37Orir/SNSGW1sPpKr2d7nmdthoSbmFxiVOriacjAFDVX54oamBmO6iZ94I1AY
         7jyeumlZmSdP5usesplQYn8r/5Bt5oNzhZoJaJsc3bQUGgqwlobO5KzUqk+pxaoZdKCf
         20eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558998; x=1798163798;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d5A8gDfkDRWMbC6UC+H7K7NY9zG/JztSH1AAI4mNcSM=;
        b=lzdalcpBY6aLBaFPuN95VfCoTVej6Uj5J3BpIn5iuVcMUU0F0rSUH1COu+hrWwYStR
         DscQ3H3Q1uFIgFC9WjqY+ph+e8Cs9A9TzyINISzQSMWMmuPv3JtMPqknjQCYnxR9aozy
         WIl5Zt89ymYUteCJgC9AghdhNrzu9gpfWDUewBPzwUfou+zC05YMWocz/apcA/9vxArL
         Vewu4A431PAizBIlZXM4VfljU10DJhWGW429fYxoWeKpO2050RDcuD7CvHbCWcYv6N6C
         9V9mtAVcLPOkpTvQb+L98p9zB3tYSWXXCkLU2z+z73ON/yBA469G48CR7xgyrPPg/5et
         cmkA==
X-Forwarded-Encrypted: i=1; AL+hErG9W0DWlpcNTPKrR8IqUN23I4cF0mqh94qQmw/fSr9UD09X8tfKJBP3UJfnu8RASDvN+8Lgjds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSrXcla0Szhbe739rINmQB7GEa+4rIqBabSOpGvJ2b8yyKPhVp
	ZtIxjfyYSFJT8rx7mim52ETXuJarN/VkOy6Ocp5nJ9svIFm2fk2NffXbtduxq40GV/1L0FG9ypM
	XSa78pQ==
X-Received: from pjbsd6.prod.google.com ([2002:a17:90b:5146:b0:3b6:dec:89a3])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:f945:b0:3b7:e613:3408
 with SMTP id 98e67ed59e1d1-3b98f5dbd81mr505637a91.4.1797558997768; Thu, 17
 Dec 2026 17:56:37 -0800 (PST)
Date: Fri, 18 Dec 2026 10:56:37 +0900
In-Reply-To: <CAL4WiiqybjJq125h4ier2BvoNNcDmfbuH3FEARXmUm04u-43nQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-5-kuniyu@google.com>
 <CAL4WiiqybjJq125h4ier2BvoNNcDmfbuH3FEARXmUm04u-43nQ@mail.gmail.com>
Message-ID: <aySSmX2SznWBhiSr@google.com>
Subject: Re: [PATCH v1 net-next 4/6] tcp: Define priority for reuseport attributes.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 12:12:43 +0100, Eric Dumazet wrote:
> Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.=
com> a =C3=A9crit :
> >
> > inet_lhash2_lookup() / inet6_lhash2_lookup() calls compute_score()
> > to calculate scores for listeners in lhash2 to choose the best one.
> >
> > However, compute_score() does not define clear priority for each
> > attribute.
> >
> > For example, the score is incremented when address family matches
> > or sk->sk_incoming_cpu matches.
> >
> > The next patch will sort listeners in lhash2 by score in the
> > descending order.
> >
> > Let's define the clear priority for each attribute.
>=20
> The changelog reads like a refactor, but this changes which listener
> is selected.
>=20
> Before this patch, for an IPv4 packet:
>=20
>   sk1: AF_INET6 (v4-mapped), bound to a device, cpu mismatch -> score 2
>   sk2: AF_INET, no device, sk_incoming_cpu match             -> score 3
>=20
> sk2 wins. After the patch sk1 wins, since the ifindex bit outranks
> both the family and the cpu bits.
>=20
> I think the new behavior is the right one, but please describe it in
> the changelog, since this is user visible.

Sure, will describe that in v2.
