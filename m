Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796945126;
	b=dNdc43xivXRkdDd1J6/sk0sxRnyThx8LCNPNnry2CzL05+Jv+KaALXlebNZlvOwmxhKJ
	 NiMTYw01v2QhR8UGHs724fwewMr6TbXeZm7wNO7lQ51N/hIDFFbzospNCnzh0AsL14XZu
	 nyozr4kzxA2+kLb1bYrTlUOecA7NM4cfJe9cZHgfwOamgxTvs5DNnZckq5D4nuIqTQwF3
	 X/GsfVDM+rf0pkFJ/4plgT+CRnxGuMEs8QQ2bU7wtE4vyP2TMWT1qu8p/rfCdvE7JrEuF
	 li5b1Ts4+Yl3xJPY6K+4+k4IqKwCnIb2voiUaY6sbRauUeaxadboTgacytyYlZeh7lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EWSyMuLG3kGtZsXK7XNzFO4qXZjazGHDIVDsaAMs3Ew=;
	b=LOpamGnLXuMthUib9xM9JticX6n49RxGIKIh7JlFcoM4munYeV5DMTfxPXvtG6z44iA5
	 MT+WZOdlh7pHXbimum9Tb2t/sQpKQ6UnU2mLLFYQ6WmqmNvCzXRx0cHkEF6di7PdyOjCS
	 zel4Wkuzv0xZzpbG39GO2942ufVKXB1VeSFsSYKOceJOoS51aNYnKb2EQ4vPfRcSGSnRo
	 L37vNtgR0Xyqg9YpYUWEv/yHYDfq+isTpNVN34DNjWMZKBN0X6zpB4a8EibMc/bFSHzJR
	 9oZuyY9h5e6CY0D3GKRa/AXLGOjloaIRtr+UP+NWDupXpyZemvjnkCDPrv+ny1rg9rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=JUzxM4uA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E2C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=JUzxM4uA
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso27478b3a.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:25:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796945125; cv=none;
        d=google.com; s=arc-20260327;
        b=JXVgAcAny2w+NXTLJMp88EiPi6yRvKu+wOH9QUFmh13MgXvZlm/5o1OhMjmAKQCCOQ
         +D/9REf6EQO5VFQhX6m3btGGAwldIcrIu7pwh8CO+4907APx7kQnQA2G7czH/MUKqDo1
         q/WULlP3RLYSMofaIh8gsBBmx4wa+PqQr/fvgDM7lLjmg0zZYK/4+PrwP9JxoyJO5OG/
         2f7jwTQOw1HujGUS4LYy9ILYklgqKGoSHnzKzPWOgDm/ab6DjJXPGCbl8nwKNVW4gS1Z
         8dcRh6fN+2/geR2H94WxmQ7vOfrGpUPma08ipCXaAPqy8VNuptvIr0NE2pjA9MgA8qV/
         uRbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EWSyMuLG3kGtZsXK7XNzFO4qXZjazGHDIVDsaAMs3Ew=;
        fh=xSXfmwE5hXJT+ti7PXaSgb366FJOpd1mnxmcHbMXHRo=;
        b=KfZfXDvkz5EFc4+Rqs08ax4UBGlfkZxmn8zUzu1tLvHAjagYr8aCMXMXctzJ2DSJW4
         SLgGFWvGXQCmsPRm4GvZgbwS36uUh8/lzlqtn+M+iUDm25qM1gsGYoav++5TSer87Mvj
         U+wQfU/XQzf+KTUU7hXlghgwMqu4q7fNJLBAKB74uh25W2dL3feDrpHyYFd2Zxb6pind
         Dv8lKQqyZcdWgWYYvh5UXpmCuUXuKOvjGOpzDcZY8t/XzXwKwFa98Ixm4Vy26dMqP6zP
         HKGjKM0ZERElA0kYuNTdraOusSzfMuVl/2lznT7GKawMEpmuu5yGDndmqISaVzSytOgz
         lSww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796945125; x=1797549925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWSyMuLG3kGtZsXK7XNzFO4qXZjazGHDIVDsaAMs3Ew=;
        b=JUzxM4uAFbNKs9vIVcEM1V98hl1ZoCadaz9tKvcYEKJPqoGTdBE5PK2sfKJsTWojKr
         RkuXKP/+IxWYv9uzbstkl4RWiLWf1Gy99yWjiNdwC0hRVVimnHrlR0q7gTW1h5zWtw6q
         PGkQ9DjMrPeMlN7FlFgwYzBfsYgjICeFG26L0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945125; x=1797549925;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWSyMuLG3kGtZsXK7XNzFO4qXZjazGHDIVDsaAMs3Ew=;
        b=IZuEBl0w1Htny1kIU1sbfzLMzbJeVOAN1sORohaua8v/uvr6sdZd+QyaM1HWojguX6
         +wBZOm6GX9CipPHunwiITHzj1XSG6J5lWWBNCRa2cqAmmZknGRvT9p30eqE9SulEewlJ
         7tPJvYIydaw1e46XlRkGJwoc+ndxW7WCj9NQxeFlRoNL5awpwU+5BkTs1JP+7jh9fKnF
         xBwIoaVIXgoeIIm4h+V6eCsOuFPcucwEwv3gJlC/lbSXk12SPnqKmtmDjfV/KTYQ5VPD
         RKjNE3lfCjr8RvpIJG0+gNXZP/vlvCuLYqQWrMt3O37reoI9zEaLfkt5yHjzHmHj/UVY
         vlHA==
X-Gm-Message-State: AB4q+uFGhmuaT00fhOLp2LGmWK/HzTvXfiDy5G38h5jugppNDkpPGvM/
	dtg2RayoOEPmDSYL3OPPuRdtrkpropGlN5hW/xxsl5ISIpgfHfkG4QN++uf1E9HPKLonjsaSqvc
	E28qZXrXeLnSjdQw9C3ldK1xiUN6aQDaTnEjp2i6l
X-Gm-Gg: AZFdTZfkRNYkdSPgAzmTDG1RX2VusvGJtFOnXiTGodVDiJAlKsleDGM+9+6XmZJ0YYm
	6ZUxjRf4um1ZQeloZeYsMiBfzu8T9M0aG3sGuj1+IofqDAVuOCOvjN3P1k+aoOXjXinKpKYJdU5
	u8p2QghRrL4QRL3FeD22/LxlRGv05X9C9V07UHnrNWIZ60w8c1+akCAHTZrZQR6FiK//OWjlZ9/
	ZP5Qwin7RHExPGm/pfAVDb0A//sQPuhWc2IZSTXZtuxtuW54orxJ9Z7iNyvASeEvP+GjHORVd2/
	0+l6ScGM68e0LAxP9ZV8NBsTZRx1n139D+v1whqX3Bt1174TH9Q2dNGfFqYnyKwzMVJFbMyokoL
	8cPQHz1JG78Zri+secwgkOlLSr8JGd8m9Nwr4/vMm49SSntizLurUG0xVNvXXryVrJNpcPaRyJB
	F05pyo4YH15Fc86zy93ptBgKFh/Jf4aCI83B20SKWjRqLrfrCLtxK8MowM8Hi5oUtF1x/rA8YVD
	wxoBEA=
X-Received: by 2002:a05:6a00:f8e:b0:8e0:9bf5:186b with SMTP id
 d2e1a72fcca58-8e7c903ec6bmr814237b3a.56.1796945124659; Thu, 10 Dec 2026
 15:25:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
 <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com> <87mrqds57o.fsf@toke.dk>
 <CAM0EoMm==_rOm5paOknxj-XRU9uHXrAs090wpDW_GiUGCwiyXA@mail.gmail.com> <87ik10syma.fsf@toke.dk>
In-Reply-To: <87ik10syma.fsf@toke.dk>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 10 Dec 2026 18:25:11 -0500
X-Gm-Features: Aa3M54oppJolWYFwTfiWGfec5HWzDeiLpeBHGcEFbJp2FSeWc9hn-m24OYAk9u8
Message-ID: <CAM0EoMnhXay8tPUVuBvqw9p+xq3X6D-DWD9Nn_5z=ud6yUwxsg@mail.gmail.com>
Subject: Re: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, cake@lists.bufferbloat.net, 
	Victor Nogueira <victor@mojatatu.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:51=E2=80=AFPM Toke H=C3=B8iland-J=C3=B8rgensen <t=
oke@toke.dk> wrote:
>
> Jamal Hadi Salim <jhs@mojatatu.com> writes:
>
> > On Thu, Dec 10, 2026 at 7:14=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgense=
n <toke@toke.dk> wrote:
> >>
> >> Jamal Hadi Salim <jhs@mojatatu.com> writes:
> >>
> >> > The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
> >> > ancestors by the headers replicated per segment without passing thei=
r
> >> > enqueue guard, so refuse such a split here.
> >> >
> >> > To make the refusal leave no state behind, segment before the flow i=
s
> >> > resolved: split cake_hash() into
> >> > a side-effect-free key extraction (still on the original skb) and a
> >> > resolution that runs only on admission.  This also stops a failed
> >> > skb_gso_segment() from leaving the set-associative table updated for=
 a
> >> > packet that was dropped.
> >> >
> >> > A split an ancestor cannot absorb is refused, because
> >> > qdisc_tree_reduce_backlog() would grow it without its enqueue guard
> >> > seeing the sum.  The list is deferred to free so the tail segment's
> >> > sock_wfree() never runs under the qdisc lock.
> >> >
> >> > Found by our review of an earlier revision of this series, and refin=
ed by
> >> > Sashiko's reviews of the split path.
> >> >
> >> > Some context: tag every deferred segment with QDISC_DROP_OVERLIMIT -=
-
> >> > skb_gso_segment() keeps the control block at cb offset 32, aliasing =
the
> >> > qdisc drop reason into every segment, so tagging only the head left =
the
> >> > rest with a headroom-sized value. Read the flow mode once with READ_=
ONCE()
> >> > so a concurrent cake_mq reconfiguration cannot extract and resolve i=
n
> >> > different modes.
> >> >
> >> > The reconciliation's length is signed, so the segment-sum subtractio=
n
> >> > cannot be mistaken for growth.
> >> >
> >> > Conditions to recreate the bug:
> >> >   # Attach a held tun fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
> >> >   # IFF_BACKPRESSURE) and never read it, so the tx queue stays stopp=
ed and
> >> >   # the packets park in the root qdisc, then:
> >> >   ip link set tun0 txqueuelen 32 up
> >> >   ip addr add 10.99.0.1/24 dev tun0
> >> >   # a stab overhead of 1048468 accounts each 92-byte packet at 10485=
60
> >> >   # bytes.  4095 queued packets are already above QDISC_MAX_BACKLOG,=
 so the
> >> >   # enqueue guard drops the GSO skb before the split is tried; 4094
> >> >   # packets leave 2162655 bytes below U32_MAX, and the split reserve=
s
> >> >   # 2 * max(segment sum, original length), so only a segment sum abo=
ve
> >> >   # 1081327 reaches the check and cake drops the whole list.  A 6500=
0-byte
> >> >   # UDP_SEGMENT payload with a 1400-byte segment size sums to 66316 =
bytes
> >> >   # and passes.  Setup needs CAP_NET_ADMIN in a user namespace of it=
s own
> >> >   # (unshare -Urn); the payload itself does not.
> >> >   tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
> >> >       cake split-gso memlimit 512Mb
> >> >   # Fill the queue to the window with 4094 92-byte frames (1048560
> >> >   # accounted bytes each) and then send the split:
> >> >   python3 -c 'import socket
> >> > s =3D socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
> >> > s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 33554432)
> >> > for _ in range(4094):
> >> >     s.sendto(b"A" * 64, ("10.99.0.2", 9))'
> >> >   # The stab clamps qdisc_pkt_len() for the original to 1 MiB, so th=
e
> >> >   # split reserves 2 * max(segment sum, original length) =3D 2 * 104=
8576 =3D
> >> >   # 2097152 bytes, leaving 65503 of the 2162655 below U32_MAX.  The
> >> >   # example above (65000-byte payload, 66316 accounted bytes) is adm=
itted
> >> >   # by that slack.  A refusal needs a segment sum above 1081327 byte=
s.
> >> >   # The clause is a defensive bound, not a proven one: the shape tha=
t can
> >> >   # reach it is an encapsulated trusted TSO with a small inner MSS, =
where
> >> >   # the initializer replicates outer and inner headers on every
> >> > segment.
> >>
> >> I tried parsing this multiple times, and failed. So:
> >>
> >> > +             reserve =3D 2 * max_t(u64, slen, len);
> >>
> >> Why the 2* ?
> >
> > is for a "duplicating parent" -  ex: netem clones and reinjects the
> > skb before the original slen is charged, so the ancestors can have two
> > copies of the split queued at once and the check needs room for both.
>
> Erm, but the clone get enqueued on its own and will be subject to the
> same check, no? So why can't we just check for the one copy here, and by
> the time the second one comes around, that same check will trip and the
> clone will be dropped, no? With this it sounds like you're trying to
> preserve some kind of "clones always travels together" kind of
> semantics? Or am I missing something else here?

I think you may be right since the path is serialized by the qdisc
lock. Note, this was not something any of the sashikos made me do -
just my own paranoia around v15, and they havent complained so far.
"travelling together" was not a good choice of words because my target
was atomicity because the room check reads then books, so two parallel
entries can both read the same value and both pass. But.. that doesnt
seem possible considering the qdisc lock.
I will run some experiments but wont do pw-bot: cr yet, let me wait
for the sashikos to see what else they find (this is 30+ files of
changes so there's a lot of corner cases they seem to find)
If they dont find anything and my experiments do agree with you I will
still send v18.

cheers,
jamal
> -Toke
