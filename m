Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688006;
	b=rUnN0mrNLGgXQlGq9ek2D4iFOyzkZlctIhvjFg+pSxAgjrBnNTHCHFUEQ5dEoct3P3AX
	 MfafGja11LIZbymHatWY22ZTx6viZ5eEy/C1cQGBBZJZSFetfTY3cw5hBn29Ghv05ljL9
	 iX5KW6lcYU/CloTg9l26FW3i1lIjZoQyLcuQMNN2v2vRg9KPdNbR0/v2myb0+p8Ru9qGd
	 mEwvJuBIrKCGb/vRMbgI0LSzNIkcmmQ6s2+l4H/nvsBXxdk8TCYCWvwpRX80ikFfc3OCG
	 +WwQ1qddA//lEGQ6zXVA0xwWLGjsWTM0+iJ39vDiv3dMPCplLaierVAnUKJjchSQ1Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=UiGDS1MhiJziyWCk8GvT/PnV25S02UUwyHJnQMUu68k=;
	b=NjDn2dKaurYQK5049d5amMlSojrBT16xmncBkrtEV/3WRDcdMrECU9YNWmmdGbYnZLq5
	 BQ2dLm/7kStKdWn1/snG/5u4YNwOnpkdhjrr5kDgUhye03OA64N0Vr/sHZsrxFs/avxvx
	 An7sF6fEWzZvMspQMUd6CY3qOL1WrECK6jkkZwtDDlwv8u4gtSuONMgYiUv+fiegIgQHg
	 azGjg0gvvVUfJxxa9yNjTckl6jH2uJG9Y7NM20CyWhJqoNDY6QoibL8s4Gwl77D1w7TjF
	 nGTMUJTJhzfennWJx9AB12GPt01eoZ0CjGYm1BK5XFxCyJGD14PS1EMtZidNjPbOCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BckxhSNl;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8241C606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8241C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BckxhSNl
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso78077376d6.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796688005; x=1797292805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UiGDS1MhiJziyWCk8GvT/PnV25S02UUwyHJnQMUu68k=;
        b=BckxhSNlOElx4e1OJUfnrKgvyfo8hDra3WdYGa1bC3zrhnqPl9XB+sx/cLLkJg4rAb
         kHWycJKSse2FGGQAQUWrvoMUuN3wwYHzfaFdHUqgB/N7uJwCkfsmbUonriLIqI6E62NQ
         F5edNO8C5zgmlVep+sA3I2Uz/q7bdnHvj+0I5EEx6f8thX0Wr/3ZZB+Ge+Aoo1likaUk
         TM7NqfKPd22G1X3gyP7+2taJU7vAcsavCeGlOAhqpxlEnH9E+LNk7x3XHGmBzdji08ju
         aN8PYBWtecrIL2DjIF93d2B5H71Pi0S/NrPCWzjfZT50lTViLuza+RmPkiZdcUGx0+ux
         PnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688005; x=1797292805;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiGDS1MhiJziyWCk8GvT/PnV25S02UUwyHJnQMUu68k=;
        b=SOl8T8Sbjt4SeUBr5QY74nZ/wMPBrQnc8Iz/XZen072dGIorAlfJkARN300Lb0/bBZ
         gYysPuRlR+OWHKIp28eVzp5rOaOjjwLTtdebhUL1KqnCSgcMtZBz4/4MimvWiM/D4cpi
         w5tCZmiWUIHqcALTYrvk006qns45Vo+LOP3EbuzFLj8MVux5gvl95gXIWDSZVIXmPU09
         nSczFeROC93B8aQ7TUr8Y+aCFvzrUolqonKfkANaz8jjGhT7hmYj11QAekyB6Z9WUqnp
         7zwF9QLUiGWg5bFTeu9ahd7MLtgTO0GYlApid9i2+nn18SnhBDFBMOtUeBT9YBwlvQBY
         SG+w==
X-Forwarded-Encrypted: i=1; AL+hErECEKGI9QjpJa4OZcbyUz/KzdHzWLUD72JvqqTb6kdAC21bdlP8SEn60vUVtlH0Ky/eqgInAEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVlQTMhRShyjt+6BLuc3l7+FX9wsRZ7XfiBJryaERct+tfhUB7
	x76n047DafkzwnJSKC59gqnMrfFoMRd8qzwNh0P67bD/qCMutqwb3SdzxYOeE08n+P6nOWRLViP
	gP38synZJlA==
X-Received: from qvpr9.prod.google.com ([2002:ad4:4049:0:b0:91e:9e07:831])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:6014:b0:921:f513:d8dd
 with SMTP id 6a1803df08f44-921f513dad4mr123023636d6.40.1796688005116; Mon, 07
 Dec 2026 16:00:05 -0800 (PST)
Date: Mon, 07 Dec 2026 19:00:04 -0500
In-Reply-To: <CACQ4AchvFKU4X0_VOeYSdUEKwLFa0Gvu1QNKw6OUDOFKuFOZdQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130050729.893-3-juanagusnicco@gmail.com> <179610295315.3146.15580051983330492569@kernel.org>
 <CACQ4AchvFKU4X0_VOeYSdUEKwLFa0Gvu1QNKw6OUDOFKuFOZdQ@mail.gmail.com>
Message-ID: <willemb.20bb076e6c8b1@google.com>
Subject: Re: [PATCH net v2 2/3] udp: Ignore a connect()-set device in the bind
 conflict check
From: Willem de Bruijn <willemb@google.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com, 
	shuah@kernel.org, tpluszz77@gmail.com, brauner@kernel.org, 
	alice.kernel@fastmail.im, kylebot@openai.com, joe@dama.to, leitao@debian.org, 
	xudu@redhat.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Juan Agustin Niccolini wrote:
> > - [High] The fix covers UDP but not L2TP-over-IPv6, which has the same
> > bug.
> Duplicate of the one raised on patch 1. Preexisting issue.
>=20
> > - [Medium] The commit message presents the cross-user takeover as close=
d,
> > but the same victim sequence still allows an equivalent takeover=E2=80=
=A6
>=20
> Addressed in note 2 of this patch:
>=20
> "- connect() also narrows the local address of a wildcard-bound
>   socket, which opens the same window through the address. It is not
>   fixed here: connect() moves the socket to the secondary hash slot of
>   the narrowed address, so a specific-address bind on a busy port never
>   scans it. Closing that needs either a full scan on every bind or no
>   rehash on connect, which slows down binds or lookups on busy ports,
>   so I leave it for a separate patch."
>=20
>=20
> > - [Medium] The patch changed udp_sk_reuseport_match() to compare dif2 =
=3D
> > udp_bound_dev_if(sk2), the device bind() reserved, which is 0 for a=E2=
=80=A6
>=20
> This only happens on top of the case documented on note 2 and does
> not add anything. Severity is none.

Is that complete?

This doesn't depend on wildcard narrowing (note 2); it also happens on
a specific global-address bind (e.g., [2001:db8::1]:P, same UID,
SO_REUSEPORT):

- If sk2 (dev=3D0) binds [2001:db8::1]:P and connects to fe80::1%eth0,
  and sk3 (SO_BINDTODEVICE(eth0)) then binds [2001:db8::1]:P,
  udp_lib_lport_inuse() sees dif2 =3D=3D 0 and allows sk3, while
  udp_reuseport_add_sock() compares raw sk2->sk_bound_dev_if =3D=3D eth0
  and places both in a fresh reuseport group (with has_conns =3D=3D 0,
  since udp_lib_hash4() detached sk2). Once sk2 disconnects, packets
  for [2001:db8::1]:P on other interfaces can be delivered to sk3,
  breaking SO_BINDTODEVICE(eth0) isolation.

- Conversely, a second ([2001:db8::1]:P, dev=3D0) SO_REUSEPORT bind now
  takes the early exit in udp_sk_reuseport_match() (dif2 =3D=3D 0), while
  udp_reuseport_add_sock() skips sk2 (eth0 !=3D 0) and splits the group.

Perhaps update udp_reuseport_add_sock() to also compare
udp_bound_dev_if(sk2) instead of sk2->sk_bound_dev_if?

> > - [Medium] udp_bound_dev_if() reads another socket's SOCK_CONNECT_DEV
> > flag, then its sk_bound_dev_if, then the flag again, without that=E2=80=
=A6
>=20
> Addressed in note 1 of this patch, though the window is wider than
> "within two loads" says.
>=20
> The case in the commit message cannot race: connect() of a
> wildcard-bound socket rehashes it under hslot->lock, which the bind
> scan holds, so the device cannot be set and cleared during the scan.
> What is left is a connect() that fails and rolls back, and a socket
> bound to a specific address.

