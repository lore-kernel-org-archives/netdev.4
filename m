Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798658018;
	b=vwLHaQwCtfCeJpGQ0NGrb2v1t9yjvkc9pkQykXGghi4kyv3ZfriWyDE5hjFcvaLCT+MQ
	 PqPjsbJ7ZhBa2ruMpVCEmqbBZZnm6M8WVpp8hUNbbfIwwpZyGCQxugVPJ3UjBkF/OeQ2e
	 toCjCet2io1uUqGVIbLl1H6Kwy5aLTKWeJKly6ks0IoG+Z92HUOehz3Umokzu+Yi5ulr7
	 d5/eTQk4u7RiLXGjqwFZSLESQGLAB+Zlx9+cuYE8r+3wPaMq1e7fC87DluBuXvvqWo8So
	 LRLhDFM0ISA2j3tA47PvtpDsIJFwMuk7xsNaxGUu8tJm4lz5wlAigd+cOOTI9nx0zdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
	b=0rLRq/h18hinkT41i+XTkGs5ErgY2wRf2lDyzOTifM3ovuSfRXcmoYhbqRJcfWJqPvZo
	 HfK2//dlI+SiVuboZLXSnvDF9dOHfEuxUizYXbpE/QPXAHIUEYZH1pqGa9U6Y4npoJKF8
	 5TI/FVmgDAg0UVB4kfWliciHj7Djj7KxStWiNwqdiziUnV0NaieOCAQR8218gVy3TA25s
	 hhNZEWMogwoDhGfzPMGXqE0/xsijRm6m6GbZaCFNiRza2c1/P8PuQXIy6T2msGfM/5Mx9
	 z4hHFYdj6NvxxLP9EpjXSdLSvFEQszSjN2WKPbZ0APbwMiclAHNPkv0eyRJAyrutg3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu2RJJqn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA9D606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA9D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu2RJJqn
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfd7870927so4481617b3a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:13:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798658017; cv=none;
        d=google.com; s=arc-20260327;
        b=SQTihJKav2UzO1jTmGqrGwiff9uclZfRc51koAvqoZizO7x/tBEyq/dGOL7xb6WrRZ
         NUS9rEIGX0gemPinLFelz6p50Nap0psZzCEbaPim+rO/iYgXCAmg6ZBohLsmkeMmRqpF
         xpgjUVkH8/SQ1Rxr3n7FKTmgcSi6n/ZvlTFuYuP82m9sk3B77zIx5I1fOYmX8tLRp92m
         zZMlmDWU1vUrhnavKh5wRfXa1eDPQ/D+fMpaZEdNZ8heFilmFuuFDUIEGhDJq8VmM1H2
         gaX9b+EsihxxRKxVckQSbOXfQihkjtH7ri7+er/c/KcZ6PSIW3MZ/Cw0hF6mEmHNHFtG
         6hFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
        fh=H9og6EJBlkVdqHLt0Vo73APz2l0FSDQuewtUQv9R3hA=;
        b=PFs5J91RGmiPH6TyZNgropjxo8FGEcpoi/Hoe3s2MJgCSQu7ldss95fJO8Eimmdz6N
         tV4hEeztzZZZrCKhtSJWJnAuLPDsYK/621TWyv2/jOBvym7P+7FdCy+uuyoJnCF1AnK0
         8e1Oif+UQ1K/LuqXxn8JnGSW/DFdcu0+dXFPfoLQK4Dg9SB4BA/M4WzGXWZ72JyrP2Ux
         9lwLpxqLl5gJeaBd5kOMF8nq+VKLNQwijvDiQ5NS3m8IPxDYJ7Rac4HIRGp5y/LatEnl
         BVBHww7mVnRk/onN/Xt1mn/HVnEKflemWRkh6OHmLZ0uXbFglWC6smABvoIsjBJoFogY
         nk/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798658017; x=1799262817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
        b=lu2RJJqnhHBi8Gk8xJOYHgArmQZ7GeLqLELwNpEgV5WiB5fJHwHMMUbTOd7wvzz2P3
         KFpY8/FdHX+9kPpoq/dU2PRjNfT/r0ktmmx1J7dOfzydGrOLhWiNJbBIZDPROfJnLGP8
         zCT4xFxBJ6qdJUqSYqzgXwEJEUUJIvlzSAJNzg5k6QoSooKWaqMW1jfvsnpXqqVn7nfc
         lQbOAafTOwRG7UfmNyFXCtw819z8ulb4EsUYf2j9h8u/RGsjdvAMEHi8Vcnp0FO+gE9Y
         EeWY6JRv0x5twl8abxhDnFeQZzN7UTVzNddSnrv8tAIQolEPqY2Jxl+fDbpC+0k2J9zv
         Z7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658017; x=1799262817;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
        b=Bv4kdJADji2p034tc0lN4w2m0YFauN7v348T8br2bvTNWLmi6yIQLEw7hRFtzzdJH/
         uHu72NxbQp7KM+e4I3lmQpZdBk+qRjRmaiB+sM3HjUrPFHr9xFpmcyC9D6fLs7qsMfeB
         /NJgosPFdiqnGK5nfCLvKvW8e+B1VI9pM1b/KSuu0iVmXVsOBaL6vHQinDX/XkCw6X7U
         P92LgZ0Dd7hgRqnQlqj72ECZJeq0GBmvvT+V7eQsQvFEl/xhVQjkABYHBTu8IvtiLOhw
         QR1LWMbn4RM0I2X6WEs//YOhFyReRWX9FYCCUiQ/EGbzZ0r9UvKUyHDRQk1ZJlTH57Pf
         mxYw==
X-Forwarded-Encrypted: i=1; AL+hErEjFCFVekBaX3L8jcenEnkftDTPE7Xqjj6vzQBgq2k9aahmNtM9+Ae39rUmdpBLJ2xrpDu4pl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdcYG+eQbFjug4QGQbi5ONZLgSrWbtY2n2fM2LaTujVSJ3K94N
	nccYBJc79bXgedZBKtsoMuD4O1KiAu+6t1/Ik+25nBbP0p4YJAfdfS8OBnF33R21ScSskUHvuf5
	i3LbBGDr19PvMRli5XWSn4IpLxM5P+mOGMAHW
X-Gm-Gg: AZFdTZe9k4j5O4nGiQ4l63LyQ25TdNc3Kp2XwZO6FWfTvrwvIosocDotaFLFnyIc/Yd
	ixMAboQ7CQEN9S4bxrt98LjgWO+oN8zZMpX8WcykFXECgzLqaebjEaDuC9E9A6Fk12CuFCiF9rC
	5NYmJHGxhXLeLCe2cTZR0c7vBhkAwYkI8pvBX0WYd4IyhxvpPFEbWQdibR7Lc4fI9QegLA0IVxG
	3DGery2wYEKJXAmFkllQXlD2/bVWmTvWUbIvhseFz+H34VTppEI8ogj9pnb+72SdcEJVBuSk6mo
	iztemSTlsLwlQxuc9me+UjaFY+fvxPQ8ePBiK/ucb/kQzjj7Kp+dYwcz03c5zoP9J+3YIBXFTtm
	yG6GY/7towtO/oNk8Li7XLSwFHNsXRT4GAGHQcoJhToxR3/eBLnohiYkoSK7Q/Lc2tla13CT+SF
	M9KX1CuBYCtkfoctaBN4HRfcytmbS6BZmrerTMD9a+nfy1e0aehHgVc811/g==
X-Received: by 2002:a05:6a00:430b:b0:8e1:db8a:55d7 with SMTP id
 d2e1a72fcca58-8f274c0944bmr21964871b3a.8.1798658017367; Wed, 30 Dec 2026
 11:13:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223012403.3843534-1-zhenwenliang@google.com>
 <179833607844.179043.18280164425399343473@kernel.org> <willemb.10e81cb3fdb4@google.com>
In-Reply-To: <willemb.10e81cb3fdb4@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 14:13:23 -0500
X-Gm-Features: Aa3M54pRUgk-eOt2MWKwlr6NO5A9sRR7L7huSreRw12xH9wq-Zi6OQRvVDjTw6g
Message-ID: <CADvbK_fRj8VRndkXtU9+jtKtZ8jOQOZAECa=dkJEiASEfOVw0g@mail.gmail.com>
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is freed
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, zhenwenliang@google.com, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, marcelo.leitner@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 1:43=E2=80=AFPM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 0 (1)
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The fix does not cover a peer abort when the association is no=
t
> >   freed.
>
> I suspect that the issue is real, but also pre-existing and as such
> not a blocker.
>
> Also, the Sashiko mitigation itself is likely faulty.
>
Agreed. We should address it in a separate patch with more testing.

Acked-by: Xin Long <lucien.xin@gmail.com>

Thanks.

> > Pre-existing issues:
> > - [High] This problem wasn't introduced by this patch, but a sender
> >   blocked in sctp_wait_for_sndbuf() on a newly created association is=
=E2=80=A6
> > - [Medium] This problem wasn't introduced by this patch, but
> >   sctp_wait_for_sndbuf() (net/sctp/socket.c:9353-9381) can consume an=
=E2=80=A6
> > - [Low] This problem wasn't introduced by this patch, but the comment i=
n
> >   sctp_cmd_new_state() (net/sctp/sm_sideeffect.c:895-899) no longer=E2=
=80=A6
> >
