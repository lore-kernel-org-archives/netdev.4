Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164771;
	b=cGAnKHJH0bt2mUhGdgi7nTdMhG3qgZ2vlAhp0khTIR5j4n3HDh1SP7lwOXLm4VjBluno
	 klO++Ry8qhRhyvEivrmimlaaDdKC9g4ClRgtJNgwuUBIvIX19HCTUgXS2T95q3H3ZHkja
	 pqnMF2An9uKh4lba144xeMt3AguM37jw51ExNVj2dsJFU/MA66qXMbSMeJ4j6XlloIiJq
	 RkIQ3XG3QrRqLlNLG1f9iekdQLTC3OWanc6tTVaScaY7/soGi2xqWrv8ctdToEiF24fL4
	 a0kQNkyUfJzC2VyYu5TkbST9txnOr5yZopgSnf5TZBCacLUnW5eVggeEzqsqlzhFDYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RO8opxYMmtCFrB7dvH3k6vWeCt8gV/NvGcX2ptFwj18=;
	b=GrZN4z8K6DwOFWBgEleFEzBbvoA4zuOuBBn5TQxjomkuZ2eLJ773oK+jOyS14pAaqnMs
	 7LDimf+pyj9YcEKX8S3e28wkqmoDWK3ckrf3HOC+VJxFEqJlQY5pQR0DcRg23cCcZMxCd
	 dk4+QK+bYUQeEBA0Ws4iKm96khqAkTNtZ16LAxuY5bH14FLn2jz2G78oYZDBABNAWzT10
	 1MZEdcGL+lNR58+GDZcrCA57vUgUVYlLA7zkcTtfepv0W3RI6+Vze85jOOZMyJkzzdfN7
	 xgIPHoZjJejTqnLWQ/aFgpWET2skRfHccawqZLdTBJJ5pJf7/wSOMPEaaN+HRlGiHcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gt0SMIoQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C36606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 22:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C36606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gt0SMIoQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so18683995a12.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 14:39:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164769; cv=none;
        d=google.com; s=arc-20260327;
        b=AE+5im+DeDHCVCnvk0BtdI1Cm3QOgSqUX75cO1gjnEhP/iV+kxGAkGmdHBP/AhtsWI
         zJSTxItGbUYhqjSzFphIbv4KC9Tz4uCqU1Es5GIV/kxRDmyQW+kfDBlhvY+oKLlWqUQY
         1ECdwHcrzTknriqijnzv7+0jU2DdL7WPcaM/JU5GBh1+u1pBTCWTD+Jp56Xe+JcecEUK
         nHzeyod2+wnLgRVfah5/Z4aHRgZWn88I1npkSKA2pso4XjI7QIFh0aK1uVDcK2/B9Evm
         hylmO1OJFUGcR3TuIUBRytgCEJKNzRGB0KruVVSXiPRhJpAfhy1qTD+I9u0lpR/cYc4Y
         NAtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=RO8opxYMmtCFrB7dvH3k6vWeCt8gV/NvGcX2ptFwj18=;
        fh=hglOIiH79rVNg0K3aUUx5RcYXUSXJ2T1zr6IiCA0JCY=;
        b=ASaezlkNJnFKx0HD8Ul8b46Hjb7TGmF/BtMa5EswIvg7TFXhpS3fh1vVqMPNZ5wcnK
         6QTjL3bnD0tBynXFbUsHmlFtXYJKoQ6c/+84JmCMjGtCGmk2C86L0ULJec3X6blisscB
         SjmXrMnfwe4Khc1AhNJx+ur2rpYHlI957ux0D2f5RDJ9b5cU5hhYaODTiZPu7qZhnTDX
         OyAlyzXb4jDrUfcuDJHbe/WtP62KFHWgGmI9f53fQoEhGd87l4U62miyJyOC/x4iEHTv
         iqEC34/nKc/MSGf0FzYpBSYN+CoaIjD2bg1eN0baOfxV9CSf9Y+u+WJDOTSlKNlaBeyf
         YbHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164769; x=1796769569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RO8opxYMmtCFrB7dvH3k6vWeCt8gV/NvGcX2ptFwj18=;
        b=Gt0SMIoQwPUTo1F/4iUUmy96k4cAM0tR3obrFRBxhJR7Qx4pVjjQ5D0zIs37lE3btY
         9YjESfBV0MraiUhDFUmANalbf7ZGA6i93aNcI/lSyEA67uOutCEgH3KLmeSB8X4LfQ3w
         PMl9qa3HgRoVbp8i6ShkGSE16ljjxcG5PFJpb+5Zyj4hEZHq3dduZQjktBPUuUpYO6mp
         KPO8bQ/6kZCODVG2kRkpnlMOEZsMuCOAujzmW9rEM8E3lHlZIYhg0Ek6309ACgYgVJJb
         sThNs7MyWZnJqS/dXai7clR/W4AOGOZP7N4jYNVJ9HmOowIqBcIUK+M6mAs/XIFLYX1j
         sJFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164769; x=1796769569;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RO8opxYMmtCFrB7dvH3k6vWeCt8gV/NvGcX2ptFwj18=;
        b=p/wijUNkrTkjq0tHNcsA+F4eb7XHLyBbVZ9OWrp+I8mHHvWkz4My9jAdpHCRBXXp1i
         SEnxMeH12qkTy948O/ViRfeovnGxeKdUjINGIJLgtM+CzUK7F2Vlh8IHWAjLS+2SGLGY
         6OGOyrlbZAHKszRM70haGylq5Pn/dy7yjrhDGj9KcMcFpVF3OpJof3ZNcOe+qKfah8Ej
         YAAZXByZCCqzLzSB2kEYa7/N3RTFvYA5lJrkSpvqREJPCmK+qXFNa1O9qADd/YLGVRuj
         YySGafrllbfFM48toXi6IKxwn//7vyzA/kh7k1xfJfGrY62vXRwLyd0yHjSiEPTIlfqH
         QTxQ==
X-Gm-Message-State: APuU4Z9w2h9yMBzvl2WVDv3vPOVyvf0ZnweGheXEoMQQkgV8v4EuB3Mg
	VPJ847qwX42ChRyVUW2lOn0UY0538vri/PSNDvPOc5uHp5DONtfRpfOfE44KkhIxdzPGBrHS4/+
	WS/7xBmda/ihHWWNFwT33t7VdaXiYUun0bo+y
X-Gm-Gg: AZFdTZfVTgUW4mOLQKPUIYPmErt+4Osd+QaPBHGXJBryXt/kfk65cKbkT1CNEqFPbKF
	I8bxqlHeyd6WLgkhgzljEwQVw1D6+nJn0Yj9ZJPahxcjJ+8vweN/7weyrncGMMYMFW/X/8DYs2p
	Ose2OeriAnDuSHUkvmKutERYu6FWJauXL6K+eYgwYXyN/qQwDnJsWbgp25/YujQHikgzwFrnQ7X
	KNh+hSkIAmRSWDDtI5el6/R17lZfKfsujai2vx3Ub9nZbOM4c2W3SXzOaeWvnQ5OcREPcxEcDXy
	315BDA81vm9TMHQRtq5yYvPmwtWVee+fPXIX5PzERW9F8WLEm71K2BP6kJN0Ke5F/MWW0okon8R
	5u1fliquShfPWguetAv7Qj8fK2/gbIMaV32pkIpxnXwdJ9UlmFlvTPCuODtESs3X5tkNuNYC44+
	OsFS1UxZZlkjmts/CIuj8nt2QlLgy064PPEJ1vbVb5/VxhStStkYSYcX6fUJiq/t9SupWr
X-Received: by 2002:a05:6402:42c4:b0:6ba:1355:1b3c with SMTP id
 4fb4d7f45d1cf-6ba37eb19f5mr26977262a12.16.1796164769471; Tue, 01 Dec 2026
 14:39:29 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 17:39:28 -0500
In-Reply-To: <eb393b07-f5a4-4c75-8069-0f1729c3d511@redhat.com>
References: <20261124013823.96835-1-aviralyash27@gmail.com> <eb393b07-f5a4-4c75-8069-0f1729c3d511@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: aviral srivastava <aviralyash27@gmail.com>
Date: Tue, 1 Dec 2026 17:39:28 -0500
X-Gm-Features: Aa3M54qAObV4QNTi1Kvwj1tPCHAMbjDCJj4KNjlnYzxfg2YqeNys1KqdE-zYoOk
Message-ID: <CAPPYDrAFFAuyPeD7QzWLhwR1GkcUG=tfqCrfge2ibv33gw2WDg@mail.gmail.com>
Subject: Re: [PATCH net v2] udp: gro: do not match tunnel-processed and plain packets
To: pabeni@redhat.com
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks, Paolo. I've shortened the comment to one line and sent v3. No
functional changes.

Aviral

On Tue, 1 Dec 2026 22:28:42 +0100, Paolo Abeni <pabeni@redhat.com> wrote:
> On 11/24/26 02:38, Aviral Srivastava wrote:
> > diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> > index b77ae2f00c62..a9368a6abde2 100644
> > --- a/net/ipv4/udp_offload.c
> > +++ b/net/ipv4/udp_offload.c
> > @@ -723,6 +723,19 @@ static struct sk_buff *udp_gro_receive_segment(struct list_head *head,
> > if (!NAPI_GRO_CB(p)->same_flow)
> > continue;
> >
> > + /* encap_mark is set here only if an inner network header
> > + * was parsed (UDP tunnels, IPIP, SIT, GRE, also when carried
> > + * over FOU/GUE). udp_hdr() then points at the inner L4
> > + * header and the network offsets describe the inner packet.
> > + * FOU/GUE carrying an L4 protocol directly clear it and
> > + * leave udp_hdr() at the outer UDP header, as for plain UDP.
> > + * Never match packets across the two cases.
>
> The above comment is way too verbose. Please condense it in at most a single
> line.
>
> /P
