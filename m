Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607718;
	b=B62O2GioqM7M1LUUzd0Pr0AymqKJZnaIB7kVZVzNl0n8KKUwWP85AjMvxT5A8sEC5kBL
	 7Qiay9y7xUxH6UjhSDtK5fiEWjaTUvEiMlXE4piCjbSotsFO/yJMUcNaeOdCW0iy5H+4a
	 D/AGmkR5x8+vUZDO/5eIT/1YQpT/yRTQGhNX+g+d6ihVxbiM2dDD/S+2HLaYojoOIlRmy
	 7M5pwSy+0fUhJhSYZ4fV7ZxIYgt6Zu09wL/D0zSWoMR+o4hD+Y+Sspsjv0Jm3PXT+rwgI
	 NvovGxjEkdGrDUckGlsGFCU96FuXZ6sFq04nEUQ6rIvLJB5Q/GO7Z14c3ZKRXzjMRZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
	b=UbaHxwQRECSdQPrFdQZ/+ZW0ymXIuzpXZJWs/lUIGwdgRClok5mte4D9U63udp2W8X8L
	 KFkQMAH2hosRcjVMqg9Y6BK0T6ayDmZzMAIuT99fEbYTP2jarwuMlEOLVRMF25j+Pbees
	 5jlogmxrkD29GrsIGNCF02hdOMHZmH6RUbg0q4KZuBYLj4S6mtichlmPi0agA/GXV05IP
	 4LzKagSxNZwR19Y33C2i5cF9gEpDPqVXVoHTBW89Y3EyD/e0l3+gGZozG2LkihdiQcRsS
	 BOU7gIO+khLyWG6RKLZc80Ae7SE9Qa8EyRtcPmW6gAz/+iaIMzxb61itU/FiKBlxUPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B046606A68F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B046606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9243e459b1aso9940766d6.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607717; cv=none;
        d=google.com; s=arc-20260327;
        b=LpY1BuMnUmKiqDG1fwXupy+g6lEKe8Jzg6Yco7NSoKRwbxbRe7acIGbhGdzjmDX8yr
         RLStccP/L8kjecUTpBnukNTQmKwk+3NlncnrLWoz+dHkl+UWY19GE3qIVVbL54/t4/52
         TAf5MvB4n4sRITumpIl98ddZatiOBdg4xJOF2OeqlHIkrn7Ck7/quepI6o7PdEx6xB6M
         afChyEXeryXOjWvNbjLx5PeG1ThyaQvHV2AvhbzLTVwpiVVP8RC2OQGOivx2J/zWUl/q
         RBME+OaD7Mz+lRZhvMmxZYqX544jC0t0p27JiNGVNLKEwBZ+DYNSm2ji7u8PwyNQZCUh
         t9qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        fh=Fg+cc79Q2QHdeB7c5y71o19nMMVbpTJpMCW7lh21FPU=;
        b=Q7NEJ6FjCSrj+kpNT22gJASkmdyNDVYJaDQutkR+FiwNZV5ux1KGUXgPoptACzWsvq
         GnCFJLkNGHVA7fcZU+rOrcRdafzkRimy6uGuGaGzb6Yy51pCkYtj85cKJQuYIu0l+P2q
         tywuKrPDZTvOaYBJWtVFKDnTRzoEJ3w4HBEdc1WKMTnONhytiHm3WusCbocQ+kRSWs4y
         m6oSbeHr5GT8micQYs9BwH6wqWMeJjZmHq+iatnXblu43w1bzjgJpNaye/f6uc/TugDf
         i5O4QnECHeVlDWP/GEVktO7S23WMhUMIlmzoQ0aYUrcZ5o7quDQSpiu6/I0rpmbpcGCl
         q5pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607717; x=1798212517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=cer2G9OgJVQ6FN1RPZBDf7RFM+uWjhBzj07Wb+HyR3DYqImT+qm4hBgLTn9h2XnOeS
         ujsoySIoOMWGoG2gtN5xRKy6bmjalxSzeReUDcat3s6Cp2ucd94lqyILJsyW1POz2nTR
         6wLNKU338593Ycrj9X08ox7rWoW0SELiR+dZMdefv0uLsrrhBMp+DSGZzob5XOW1OO9q
         zl5ys71fQTbXWCgO5/Gw/WdK1V3Nb9bKatUHOGXNY00vf3dv7BQ7IJQMvKrdMgZ8JaYl
         t7iishn17sUTPX2n9QDN6UoXohLWOBaT8pFqehALO/CPdsAB+EN2gUU68pQ93h8Mzr4S
         JOaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607717; x=1798212517;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=l/TrYhtv7/T+bG7XwXydfeypDAHXwPGHrmNhp8XwNaQbirAbRsunRRfdqK9a8iJUo3
         8hh9ZTrgrlCawtXdlQI1our5Vw7LjiKf2Cy24s0WdJbjPvvAt2b/XY37F6VxuJutsCwn
         fVGfHLRIJW9Ba4ck5UyU05qm19L4l0Gbb7r+yRqGaV9wPmQrZtsyUWl1RspHUbIxWXPT
         W90sihUG7yPB5vhVMVxOYvad6ad9yJnrXFQNhYhy9gwcZDqRdoshdFDjPCsLBVRNmb+D
         78zvXTYlUM3I5o6utb6lWTP+k4FmxRtKxAozscvwdws8M4sw2mvq2jLltTUrYaY2UbvM
         r6EQ==
X-Forwarded-Encrypted: i=1; AL+hErHxe0Cyfr16U5yJ5P13tw1SdySVanclDUuVWPGQ/JGNt+Yp49/844AU3HeFTNfZn3X9P7XyVUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf+NBlXZT8bEM4Aw1BudJEyRWLR+BjuWUQFEgAYBM/ERYJUEoZ
	HccDUhp2wIaAQdsLmgkRJleJpEVhWe7VMWTaO0ch56+Cet/2kGVQe8IETgg52AfjlK1/X5MpW05
	nGFKfkeHOB0jMD/kxNZEmSstpQq+um+g=
X-Gm-Gg: AZFdTZeQuq6hm6mImqLOLsuFjX5qMb3VdbrB/bXUcxWsXxO7NYBBBuJTR6KVuALARiH
	CArRiCJ96A2euED2tGRGo0q2TxqVbHXvRdBvxsyqSEBzZrapQ+Gs1GIEAsevZqi7G7MH8xdO8qG
	m+UNH4d5EeMia64O1PftVpZF28o1CbSZW5X6G/XAeUkdHxl2mw8dj3+MGROGWhGVwxdfqmzFZGy
	Yccxzr+e6eYVLSNyD18WIFzxfJvl8X7PiJosDHwQjJMwdFwYoUqkoophSWBbGmNdyo9WDc8KGRs
	JCfcVbLnct7SCvyxLXqlzLjNCrb2W/N0a0duZlqEP7pteJxDm5ImgktRpkYNzvv/UnGyLQiFeJq
	5RSD8SsErUYVOqvH+RMKH3UZx9yBzF5NHaLCQUB9Pqc8IEqH8OOOVzWzq00s=
X-Received: by 2002:a05:6214:f64:b0:923:c1b3:f9bc with SMTP id
 6a1803df08f44-92469a0b0aemr4140706d6.19.1797607717072; Fri, 18 Dec 2026
 07:28:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:18 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:28:02 -0800
In-Reply-To: <179756854528.3144.17912419392224309999@kernel.org>
References: <20261216151816.29692-3-samsun1006219@gmail.com> <179756854528.3144.17912419392224309999@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:35 -0800
X-Gm-Features: Aa3M54q0D0IBacdCTCqoN03vF-KGh9zoBau-kVQwHEOq2Aj7dUjgkZQC1_OwJCw
Message-ID: <CAEkJfYNexwUD9ckjtSgas0yeqJOj64j3Yt6_0ptM2J=bSPnrrQ@mail.gmail.com>
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the skb be passed through do_set_master() to the rmnet callbacks?

Passing the skb to do_set_master() alone wouldn't be enough. Neither
ndo_add_slave nor ndo_del_slave takes an skb.

> If not, could the commit message, and the new comment above
> rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
> userspace rather than as in-kernel callers?

Yes. Userspace can reach the RMNET bridge callbacks via IFLA_MASTER.
A NULL skb only tells us that the callback lacks the request context.
I'll clarify this in the commit message and the helper comment.

This series leaves the existing RMNET bridge checks in place. The
tests described in the cover letter didn't exercise those callbacks.

I'd prefer to handle the slave callbacks in a separate follow-up to
keep this series focused on rtnl_link_ops. Would that split work for
the maintainers?

Thanks,
Yue

pw-bot: cr
