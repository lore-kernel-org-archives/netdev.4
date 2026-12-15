Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332297;
	b=CIw9JJWh6NphtSA5raKI6qBeibS1x2Qy0yVyzdST0S7lueixjlHVLDY5nD/fzkDAlgos
	 RpAJgeI48yLundNahRC+8OccUT5gfJLwRShEDR0GDL2DWH9BVSDhHbMr6lnoBl1yz7G0b
	 k03+B4EX+ySqrQlhbyOFbr4+H1XDEH655tUTQwJd65x89+q+6xdYviqhfMMQJAch8zKuf
	 d2NTBzSshXyQjySl25YUAE+9jml6m/nZ4ko+dcTV2nwjWxNQ441VMFmLXeX6fz+24ISF3
	 Ij9SiGL2tner1rzxitLJ+M0o5e44lOBubfWecacdN0DiwWPSzYceCJxr2EPiLkxBh9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332297;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
	b=dIoAPvcEc8wM7Fq9GeIJOOwwKfU5PJjE+U+TkkOAWkkAJxs3WpyylRLbIUD5LYq6DvS7
	 AWtnTRFxz+ZxWTarKXj1YEUuoB7J5FL0lvY8wOnWJaRUafw3UOZNE+F5A3QaI0OzGLWMv
	 jFYoT63e7qK2D5UVzQPlG3hUxOtBhuA+o+l+tuizAfaUYtNt6WyewPEvZyfWBX1gZo7ej
	 UNfqBKhyPhUOjiNv1Vp+yMCemM95yA+6YfS2aO2Og5MsUa9KPLfAsfMcVYguW0TVJd7ve
	 gENxDfQH3XfIdZ2hGhmmuZFcWeehGK+t9qsx7jXeVnFe6TwvYE3Ro68wARyqYokEWJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W+0N8YR0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aeNZykk2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF92606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W+0N8YR0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aeNZykk2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797332295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
	b=W+0N8YR08bfQnkmV6yM32HKqGzim07Xa3L5Ooh88b1CuYw7lwM/ZApvn8iRPvnabU6rAg1
	mxp1i8EOjpsj8fQb8VgYR49YXQX6NcHXZfx+Dlnut/kZvp6foQTTAdyIHlvHDw8fh58qyi
	DUDVpR01TmpAGi5Znzd6tZWzz/b1SYE=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-111-cWDEORmTO2-z5ox8BhzZEw-1; Tue, 15 Dec 2026 10:58:14 +0000
X-MC-Unique: cWDEORmTO2-z5ox8BhzZEw-1
X-Mimecast-MFC-AGG-ID: cWDEORmTO2-z5ox8BhzZEw_1797332293
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91f2f304414so934056d6.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332293; cv=none;
        d=google.com; s=arc-20260327;
        b=XV04ed0LQe9bb2P6p2C/bjwmEk9iPqTvRL44VLnGVJKx2fxaJeM53fr1jyrHi0kGuO
         1chjn5ImEM+coXNI+XWaqwv54vpcK6cg68XLQPEaaedRtwlOSUWHi5yYCqFngLHjqPtG
         FQEYG5YCoo2o9VIlmL++93an6UTPvlHXEjJVLi2X84gkZk8BCstwKszjCx/W/ApXOQpx
         RgL5vkLmJRwkTe+WA4BePKoteXHf8ZcLue4W29g4XcaYmOhFGdi9SaRqUTMDk3YGMN7H
         F9R7gaeUKChRk9XX21xq/BWTV7Xc10WtebagOapWuhwUoHt6gT3QtQa3EqQPsQjZSIxR
         ZmKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
        fh=CHIlIZ2ifgFoVJtyguiI3ebqAbC3tdSLxblRnaCU/c8=;
        b=GT0r91xWULtthK23ZgHXd73KwqiNKPQLlzrHhhNKcSY3BmFbKsDNDcPAHtEdpu9JGV
         E7BtlJnUDvwWFoXn1izQa9YINZ4v86b5F9TMfkUyEa64vSe3TtQRqzHUF7ALJrsD38BZ
         1YE3ouCZOefGjLcrgdcpDqk9A9vzBmmo2EqeTYJKDqK53ofSzn3WQ8hn53z5jScwXGu2
         G0iZQbCnh6VfmRTWSqTYGg88M/hmnp8IFHCUvTRxsCSDvXGFXxCkBYrZ1rDp8b3Tcx0F
         H2HeOZQDP+1CYShvqLQ4X0sWzAzlWoW8vZvYbX767wj2kvFEB9izj73UUgRNZCjAZmgT
         GkBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797332293; x=1797937093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
        b=aeNZykk21bew+GHovCy7E7dbEoW9JtTP9rDN+IfdRr1WjP8hfJIA6YkQYD0zRU7Exi
         L6Xt7lnTfRc8DBm9NulhsvWfJY4xZ/+m/VN7k4xztps9s4tDKa0rFE4B+NohhQSJvfpG
         HNm45aeRtAYAiXepKV+AuR+F6bG6g/jU7vJrVc1t9qjoO12yIUwKC2UOByF3yaMT7r2Y
         G6gNjDqElnu6N1eaP5jg1zbfzx1FW68MrugAwRMJCzS5s46pw3QAiNouFbT6f4er+uox
         7zxxPzD3aDIz2cKxssFZUrNO0hFCsstbdsEwWUxhJQMYoxQfokjWHizhWrAxu5mYEbRd
         rjhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332293; x=1797937093;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
        b=NDNR+7ZevbVRenVV8J2YwWzLYLiAahmrpJmur2rQU5Ee033GEGXMxJVBbDBZHkiDkQ
         hlaAqFuD1Cu9Oh0r7klQqlNEu7dYHB+1fZ/x4ffPyGBZvosPRi349BPvGpKwSJCN0HDw
         RIKhySpoIZU2X3Qpb8WubJ1n4ivP8W5YyX/tEEdue5T9tZbnuT4ZvYOcBhOSU9xPW122
         lj+HQaeVl2VS2derfTqphhJqKBOcGtVi6KxJb6yAIMFVELzIzsvXccm9HlfQm/dZG4mV
         H8Sjs3rBHTBj6Le5QN4Mn/aW73tSBzwUaFQSxnBHNP2gQUW6ii1vymIdmKPJGMdl+qxv
         472Q==
X-Forwarded-Encrypted: i=1; AL+hErHeRLi7mJ5v2Ik5WY8jq+rI4xVjSYvOVC9dSwyd9uw1M/NXljz4AZnuAw8fVuzX2nJWdfXkuuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAlyAI/DM6ev8gBbuxIybdk9ZjlBSIDtneRwr3YAuty7TQEsX/
	pzdOpmmRLOec0ZBtJHJwJlVon2NlbbUUJBS5zDM+KiUMabxuilIFedehIPQjYQoCwr6BEX7AdyT
	ImYpc3q6eM9/NLh5P3BCMZ5HEBa4hHoluqLi+AfpqVbvmlku/z0Lr/U4H7w1l9I3mjuPaSjfwjh
	L3v7Wi7r0xNvgrGoRGK7e1gxQQ6AKzMyzY
X-Gm-Gg: AZFdTZfnXxpNLBoxf7JZ3kHWjsrjx2JJb9YJAreAluEvlX0sStn9YKena5Qayo0A5Jo
	vpRNFc8fvIZD+iF95H8tPPZ1f7FWG5gFPRlIxnj7WaXnatFz937W5G585ohricmwdK8Sj+jy7pd
	JCEv8Q7VJmNhea4kr1i2klvUbio0Eb/PgtItntRUtycplb5J37lez/q26TXGYucgunfm0=
X-Received: by 2002:a05:6214:3c98:b0:924:241e:d1ee with SMTP id 6a1803df08f44-924241ed29emr37534436d6.4.1797332293207;
        Tue, 15 Dec 2026 02:58:13 -0800 (PST)
X-Received: by 2002:a05:6214:3c98:b0:924:241e:d1ee with SMTP id
 6a1803df08f44-924241ed29emr37534066d6.4.1797332292635; Tue, 15 Dec 2026
 02:58:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211170758.91995-1-sstamou@redhat.com> <20261214140518.72466-1-sstamou@redhat.com>
 <ayCMrZAohDvgUHSP@fedora>
In-Reply-To: <ayCMrZAohDvgUHSP@fedora>
From: Stella Stamou <sstamou@redhat.com>
Date: Tue, 15 Dec 2026 11:58:01 +0100
X-Gm-Features: Aa3M54qQNYXSeRZ_fqcwRDFNMRo7aKECbm75PSE7c1rFozObLCfVPZQBDXS-ERs
Message-ID: <CANf_8NGXrrzh4ck3EKvyvwzh_RzaKw_3bbyX6fFC5EpdKib9+g@mail.gmail.com>
Subject: Re: [PATCH net-next v2] selftests: net: nat6to4.sh: clean up network
 namespace on exit
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	kuba@kernel.org, linux-kselftest@vger.kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, shuah@kernel.org, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin,

Thank you for your review.

> > diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> > index 0ee859b622a4..f22c608c950b 100755
> > --- a/tools/testing/selftests/net/nat6to4.sh
> > +++ b/tools/testing/selftests/net/nat6to4.sh
> > @@ -1,8 +1,14 @@
> >  #!/bin/bash
> >  # SPDX-License-Identifier: GPL-2.0
> >
> > +cleanup() {
> > +   ip netns delete "${NS}"
> > +}
> > +
> >  NS="ns-peer-$(mktemp -u XXXXXX)"
> >
> > +trap cleanup EXIT
> > +
> >  ip netns add "${NS}"
>
> Nit: maybe trap after adding netns success?

This makes sense to me too. I will send a v3 with the trap after netns
add since it's a minor change.

>
> >  ip -netns "${NS}" link set lo up
> >  ip -netns "${NS}" route add default via 127.0.0.2 dev lo
> > --
> > 2.56.1
> >
>
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
>
