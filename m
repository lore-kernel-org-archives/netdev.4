Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559171;
	b=nlLNljSlIvW4u7gYDK/6lseVZt37aS8STFwby6A4ijyZVEsEfHOVoK1Jr0JlNZLQNDJO
	 XC42TkrcaAthk1N/E84yYPiBbcXmbv13ZlPS+6g1SCfW73k/I99LZFUcuDukLoz3EiWpd
	 ft7xRefq7f4+foKLvrSydazSYuOMp1/dho4Ff6CAlMS2wjalGtOYSqra2XO0CRnzc+6zn
	 cRiZCmiEaOE9MoWQ9yCea6xTodo+DkV0HcHryZMDco2UdwxG1rgG0NASnDYVYK++nuoSw
	 dbtRM9vI0jeNPHWWXzK9M7bebmTWNe0nsATgIPmTvB0mO+6BndwUxXe9VK3V0y8OrQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FK/m2LPXihyMz9/0+J9vIkhXFEVzMTOA7t1CtlJjVzI=;
	b=zczrohMOl+Yy8V81TA3Xa/bCw3/DHCWgoZjL/43wGQp35b1JUDyKnrbX+NNVCZIxoo/N
	 t6mQ9HymZPEE4QnJJUJNoGXppOy50dqVBybbuwbaNi0uz0Nyx9YN6/AV12NxFAnOFD7/N
	 YMMH84AuDg6QDoszIEQdDwlbKdeHkULl76a8liLyzv4sROcQr3ctW7SKM3PrGEclA1nkV
	 QIE25PRfDLeApjPGB67KHFxmBG3rR4BnWo+EvnqshBfxlRnwJeVg3zDv5IGDKMBdKxNMN
	 sKQNgF0FN+0++jOfl4mX0pGZsSaIDPOv4zqJ9EoXd9DZjlqQWXZ4eVgebu85Eb20dVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=expDyxsX;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1C9606A6A5
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1C9606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=expDyxsX
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so3899095c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797559169; x=1798163969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FK/m2LPXihyMz9/0+J9vIkhXFEVzMTOA7t1CtlJjVzI=;
        b=expDyxsX0V/1b28yX/pcOI43kxHMljM/bALRPmI+trhc9orxPPhE2E60KaWhyaZmjs
         VkwVtSZCHDjNMUfRyDfj3TRJq8Bfhgk8a7bZzlqZI7sI/x4OzkV0t7K7Hg/bfV+BoC1Y
         pV3468VhnMGiIYu66UhRjMGRNJvGOwxk+P95rOXXevOxAoPhcc+aoIl4QMM0RDvJKnmf
         kjawYO03J1Muvvpc52Fu4+Dq2oPqBtLziQCzHV2g5nvKJ6y/nIT1mmUggRog0zFVCPAQ
         +7qiY4L66DSD3TPLcl3pO5SEaQsl9pSa+PDn1ow8ZLM3UxduZDlGyeCZL+ThnZoyU8jr
         d4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559169; x=1798163969;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FK/m2LPXihyMz9/0+J9vIkhXFEVzMTOA7t1CtlJjVzI=;
        b=TNHnaxmqdjkaxCeDxfW2vZ6wj2Tq/BpKYWr04farVLegN/zJXvpq7MxEVvuImUf6Fq
         iJeFPpktPw9u49ion+CKPx9Vi9kdUSeVEonpdClJc3QdSLERxVVuNQyQ/WnlI4r3kR7D
         SbiD+dFp90hTFp1T7E6usbpuFelYtKdpmgN+3HX5uQvwFytPLYV3CAnrATVAGhF5e8VS
         eOS6XWHJOl7Jy61usFTY+rBHfz6Oh6/41nD53kowHjOikx3Wh/r6vINcK/Mtx0844A7U
         jWys71e6mq+vT3DYGA6CKrsONpfN4+59J1jJqsMCExpD/Gnv8GZG6My2gQoi4nZbTU5U
         G0dw==
X-Forwarded-Encrypted: i=1; AL+hErGz7BjqrGtK8DgJRj5cZLzHttjac6sNXlUt0qt/OsBmggiySuXKmod5rL/szjfgdf+cWdA70hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcQ2hrNtESjTd33+X0gQHgeiiK1eQ4k5oz3uSqgoS+tgz/kpx/
	L8ftCsfxXLLuaTbI8MeG10A9QLN0lq4TUWlXnZj8/hRaoPFx15lVQNtBd+5ZTE+2fu3DBXBR1jk
	59/YWlA==
X-Received: from dled7-n2.prod.google.com ([2002:a05:701b:42c7:20b0:1b7:770a:fdf7])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:d204:10b0:1b7:721e:ebeb
 with SMTP id a92af1059eb24-1bc0a40cd3amr3789587c88.10.1797559168967; Thu, 17
 Dec 2026 17:59:28 -0800 (PST)
Date: Fri, 18 Dec 2026 10:59:28 +0900
In-Reply-To: <CAL4WiiqdA5qwGxDM8bGe1trfBBUK4Qjcsr1-S0fhig-jtPxToA@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-7-kuniyu@google.com>
 <CAL4WiiqdA5qwGxDM8bGe1trfBBUK4Qjcsr1-S0fhig-jtPxToA@mail.gmail.com>
Message-ID: <aySTMBk9CZDxr5kj@google.com>
Subject: Re: [PATCH v1 net-next 6/6] selftest: tcp: Add test for reuseport score.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 12:50:04 +0100, Eric Dumazet wrote:
> Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.=
com> a =C3=A9crit :
> >
> > This test creates multiple listeners in 3 orders and checks if the
> > highest-priority socket processes the connection requests by closing
> > one by one.
> >
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > ---
> >  tools/testing/selftests/net/.gitignore        |   1 +
> >  tools/testing/selftests/net/Makefile          |   1 +
> >  .../selftests/net/reuseport_priority.c        | 404 ++++++++++++++++++
> >  3 files changed, 406 insertions(+)
> >  create mode 100644 tools/testing/selftests/net/reuseport_priority.c
> >
> > diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/sel=
ftests/net/.gitignore
> > index dfba4e133210..d43c137be290 100644
> > --- a/tools/testing/selftests/net/.gitignore
> > +++ b/tools/testing/selftests/net/.gitignore
> > @@ -33,6 +33,7 @@ reuseport_bpf
> >  reuseport_bpf_cpu
> >  reuseport_bpf_numa
> >  reuseport_dualstack
> > +reuseport_priority
> >  rxtimestamp
> >  sctp_hello
> >  sctp_ifwdtsn
> > diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selft=
ests/net/Makefile
> > index 5c9bec88f8cd..bd4bd32d1af4 100644
> > --- a/tools/testing/selftests/net/Makefile
> > +++ b/tools/testing/selftests/net/Makefile
> > @@ -201,6 +201,7 @@ TEST_GEN_PROGS :=3D \
> >         reuseport_bpf_cpu \
> >         reuseport_bpf_numa \
> >         reuseport_dualstack \
> > +       reuseport_priority \
> >         sk_bind_sendto_listen \
> >         sk_connect_zero_addr \
> >         sk_so_peek_off \
> > diff --git a/tools/testing/selftests/net/reuseport_priority.c b/tools/t=
esting/selftests/net/reuseport_priority.c
> > new file mode 100644
> > index 000000000000..5b13ba1bd0f3
> > --- /dev/null
> > +++ b/tools/testing/selftests/net/reuseport_priority.c
> > @@ -0,0 +1,404 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/* Copyright 2025 Google LLC */
>=20
> 2026 ?

Ah, I actually wrote this series last year and forgot
to update... will udpate it :)
