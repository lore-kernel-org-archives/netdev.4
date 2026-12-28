Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443719;
	b=HxhdesoN7gILCJuj//2a1niHFa+CoRXRQ6QHlbuky+g4umTLNIiSDeZ8NUG68JFObHy9
	 XiGAms1XJLq0qqmA4QQxUiBaNXsBvQ9vAC0fFL9rf3/O3J2ejsJC1TLVJWtfy4/vR/WOy
	 Cixn+QtLyv2CN7DVdrKT7TePgAsQmsIgiN9WY1irw046/9vaf2HmtLkNsVtdzCYS8nG9a
	 uM0NrG3Edn7p1M2DCxs85glmUEdTpSEctgudZFAduVb0ev9CKiou6q7IC66j5HgWDy23t
	 PE8BidnpGZMvw8xj935qgyvA1VfW1M3HvT51dpBG7U0vHtZAlj+Wb58x+zSaeK3B4qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
	b=JhNLOStlUXyQuo13JnVdjE0bu7EJPSgbjpLIKwZPL23rMs65bTNRcpvWcazPVfp5O33n
	 siRNWRUWfTLmXUcUmCrTjrE5zssS8lM8fQ0rEgZuI1iYl6Gr4m8Y33UhKmsoCbrRP/a83
	 hQkBe+NeMTgyURJ5/XHmw0nwjSzFNVVtNKHpKqEC1N2bIkMXMBeD2hIFzLKVBmahl5WvW
	 frNe/DQuyFEf7h/yt/1NFSMTsKkRSan6nvJ7S2fSFkKu3JdTjE6BGOA3Oo5i3TXuPQvKp
	 Q9sSFhRdbIVVKLN+fiNTGU/hIEAJAL7MjAscFavI39hsK5xeLPTbNdZsJzfO5ixZe1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A646606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A646606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b91030a189so41372907b3.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798443718; cv=none;
        d=google.com; s=arc-20260327;
        b=oGptM4v2Fxy9TBWjyf0CW0pkDK5nmHCDG8BN5wtySGddTTQLsWxI+c+U7cG4fJrCMg
         BFsCKd6ytkS6Wgpq9lMqhRZpiNVfkXLqoXX4rzNTUBpSBeM/geg6J7lcrGNwdAuMrKv7
         Sv3xFqsuPPrlgXJgFlRDyBdxK6ZsyYFWbVBVikwC3VXbwk2MtkdEtNzxT0W31dpZlmmK
         DBhWj2OoRrXIB5ZDEKyc8l3GEjrSrr4/KfXJ6BGJpaZSCWwpU0czAf8diTbxljs0hKL6
         nXTTZhz/7q2JQaBMDF97281A9lxLS8keJy2+jZVzZld2/pj/KQGbEobnfJetmgeuiKQS
         DTeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        fh=RZcsdvXi4xdnS1brz9lv5AD3kOMJf6XoHDLWFaYjyuw=;
        b=AONGQuGEdx4dYuzn5xiPQpHSmHKpd4msVndbRwoJ7L29N8LpDqwjXRuXZk4iW59NwM
         8d/M8jUVrEodoCQPaMz0v7mcrAV/RosQ6/gbxfbQQ/KCrMpU2d3Esg641pJrSjWsaC9V
         PXqyjrkkpLP5fWLQuJM8TDJV4pJcF5zGk5p+phCDkcT2VMz8NyrlGoVICe6AVMtcpq7w
         skFcymC6xK3klmEPqfuSGn2dELDqfO4AWCxb3E/niAHCq7gmyiWKmhtMHGFbGwEV4x1U
         5i5g9bTwfhVyLNMqjJi/VA5VEDyzhJ6sKTj4G9fJwnnqGJqKF7kEp9qApzPy+qGciNiS
         f1Fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443718; x=1799048518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=zK4F2d2ATUejK9mQDIjHhrfLhkK6lv35WEb+FixNz1YRIBEHrx9cfrUBMiMysPvwsm
         wGmUYw9eLCgItghLYUWEjGs3efpWCb0dE8EI3ZYyDko25KusmIVfomWZZRhwT+ZMsbsc
         /Xu8xldvM7ZD8jZsLvFpsZ9RQm8SeM1122iwVyfTm9gQtvi7SymjG0PurKQRBlIltYkr
         xtXbV4i1PhgMuBl35Dm6D87drXNCQHt67wy3nidq1713Xm9QH5820a85M+0d2JHPJif9
         CMoT0zEcJ/Whtod/gBy5S3KrDincUL/gH2riESOo3nTsUJWC8fZ5vqYYWtUV0K+mDLxG
         sBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443718; x=1799048518;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=Rz7GneNZr/XI+cGqhZ3k28b7ZnE+J9ODc63wmqHeHf0DyQ3Lihh46X6mdhMqxkYOpg
         v5YOGgHrSOifsWeJdeHObmyDeogE/J8XCh3NylPoGzl96Q4iUtMwyDTwyqvu4hQkXF6t
         5Dek7DGeasuamL23f8tEkAw6FcNRPsqZSjc/f/qV0bozV/p+1Gow0M6TKuLpLjiCiPAY
         KAPuLrI/nFG8FgibOK1NgYp4XfV2ew3ilftwbJymGy9hJe7U13uhwDdXiVPIAgKG795F
         ya+7y3fDt4xH+DgndagXMeqdBMSQB9g/TNzh0zq9BTRtwV8obAjvBiVbPB3dPkFp6xyx
         imAQ==
X-Forwarded-Encrypted: i=1; AL+hErF60fPq7bNLZZ7jEMDmXrwXmd6DA4/NjkzS2NiZMx8eLJIAFFc8FjxoCKoG14qJvjn0AVGtl24=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqeSQUNI3JJQPDMTbs7AFKuVTvQu2C1/FwnqEwEXWCEjN0tj9F
	lvktUVmMUyktaLSw40zkMBIKs2NiUbG84T/DEKhUtXo6Rs0QhlCg5eyA4/u8e4GGbobHvqe5fEy
	50YtwGzTKSpBoyR5OXlAklc3UvcZQf/4=
X-Gm-Gg: AZFdTZeU/OpdooxfXtDIZ5kg7nvC+DPvV1dVFy5crlKWZZNrIwxCigjuHxlFjMF+6lP
	veSBen9piq7QNm3vLUemeLU2/B0dcfe7rkXTwPxm+vcnSCFZUJFnMaaHKnE1hp1AGo6vg8S3WFK
	GQslpxKtA8oaD2qa/UZwQs2kzcttjkz1BaX9RPldLZoTDfwAgWgkBCuU9jFRynjJHwzUxKUcZe3
	h9ZocpBzEDGP9/4XAUiFwtGe24gQn3vqoLmF59ruZkP41yUm5Q+O9V1AwDRgammPkmw8/+sN2mL
	c5lrX06+Ry5PZ6qZVI6dF8ePQdNCXw8yVzN5bNhxQVWFD+jVGxg7taFYrL2AwTqBkKvUl1IvG/o
	/eDARQEV+QAuw+sd9/xjYTtiU9HiqEydb2e6T0EsI8HbLzfaIbcfvNDvQKQHSq2UwzEGIKwEnNA
	sJRIAHOEjfrxs56S0=
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id
 00721157ae682-8b94207ceabmr27359367b3.62.1798443717992; Sun, 27 Dec 2026
 23:41:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <20261227103423.GA3890513@shredder>
In-Reply-To: <20261227103423.GA3890513@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 15:41:21 +0800
X-Gm-Features: Aa3M54qaJR3rSeMER9qdqiXiD3qBjc7YDLpbeEKrogVk94OL9TVLihRlonqcDzI
Message-ID: <CANgPUi3aot=Y6=BaWFQsSBtHGy1QCMsdL=2FSf-paGGBH2Q2ww@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Ido Schimmel <idosch@nvidia.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	bpf@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:34=E2=80=AFPM Ido Schimmel <idosch@nvidia.com> wr=
ote:
>
> On Sun, Dec 27, 2026 at 01:28:28AM -0800, Weiming Shi wrote:
>
> [...]
>
> > Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> > NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> > encryption encapsulation while rejecting excessive reservations at
> > device creation. Found with LLM-assisted review, reproduced on an
> > unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> > reproducers and tools/testing/selftests/net selftests.
> >
> > Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}r=
oom")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ido Schimmel <idosch@nvidia.com>
>
> FTR, I suggested adding the limit. Whether 1KB is OK is up to Nik /
> Daniel. FWIW, it makes sense to me.
>
> > Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Thanks for the suggestion and for reviewing the patch. I'll wait for Nikola=
y and
Daniel to weigh in on whether 1 KB is an appropriate limit.

Best,
Weiming Shi
