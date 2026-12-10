Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915368;
	b=rhUoIqJmYawu/axJQt5bZm8q865/IlL2oc6yN8E49RTNndsoYUh6tcqkd0ECvP5/YqIM
	 Y9gzGksJA+mCrLH/G7KvKxhw6uyY+leJUBpyzj+U5k9lcGImhmM2qA+JQi4se4CKwTC1p
	 9ZPP3297l06MKBDkoPR5TFIxpYt9ENgSw2Lzwm0bIGu2IIcFFS2ylJb/Ow/2XPx36CJJF
	 kuWsuxH/4Pku5cwvsdHpJ9FJLm7bwjCB7UYUYAWhKt4eU/k235k/LP/L3DSyh/d+nu6WV
	 yt+SCU77eO5cxHoR4mzMxlvHu/wcoir7scQ9sNO+zobK6u1Z0pjmSTTkE4CDziUDx8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pUyVM9SzoYJkh8K/4YPg0oh6epbCzqY/vVq4SbEmwrk=;
	b=rxUsXyzRr+kwCVVRDuKlU5aoeB1YZKASqD83rzhzpLMH2F42CzDQKq3IfrwfhuGv/eaF
	 Wo0UuQLIHNHfOFqZyyWGVv8U2Q/izBUaZHsN/ujoU8LIbhkaNQmfaM/tHzuAwUekcJpiJ
	 Z+eaeXuJ8VwZOQlCEQ5k0lx9/0dHCVYWqabFnY8yjsU5F0K+okNcf4BxDAREIPXtIPYAX
	 5At6Ro9a1L5xgeTmq1JXf281DDRsns5KIY4ErYYGiYUm1rQ+NfjA5UOerDRn0pZexYYXT
	 6PETwUHxN7PiivEsMtJjDbBj9odUI0iXnuTQskLyANiWX6HLzZFEj/styGEH8Ss2YMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Toewg07d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DFB606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Toewg07d
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso655562b3a.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:09:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796915367; cv=none;
        d=google.com; s=arc-20260327;
        b=Qs5e8NNbUt74hcK8TxlVaOJC/O2bFu6Qs67Ej9X3vCQdzUzhFvVUyLYOQjWNrPtC0o
         jB/yNEINRjh23QrMQ6c/VbVHWjjLdVAtssQHz58Fqa4CtVGYtKCZyWpBCEKJSp1eVicK
         AWCSDuzLmUOQ+sp8DNqRJcPJ91dGONLfIGCW7aAUzFqfQQr/6yWvvRnlvUcV5hQF5b0O
         S8UgYnuz5clGpQhvcHFQGe+0yA/maXFcNzaA18otG7nKp6inNPZ5uy0h3LckupEbCoDm
         qVi+2NiytYOfG5N9BP0cJ5K667GiJToXB6UUS8UbSMQbg7QJgx6VW+lxFCjvWiPH3nhJ
         0g/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pUyVM9SzoYJkh8K/4YPg0oh6epbCzqY/vVq4SbEmwrk=;
        fh=xSXfmwE5hXJT+ti7PXaSgb366FJOpd1mnxmcHbMXHRo=;
        b=A2DmpWFu5D5okD3jfJc6cvdsVpYICmALIPLnGty0IfNpS1fQI2H9TkqlAFzsU/o7UJ
         ev/FAkAZZT3o5Tf/rJbhf9E6dgY8JS5djLdbq4qAEaxLbe0PXO5eCg+8eacrpXovOHRk
         JNkaEhqpUH17tYPRB3LWLcEhGGrW7pz7A7+pL3XxYB+aErS86XEJYglcXdzOt4yETn1/
         7w9j4216TmiDZBWvuWtgN/FRnylGJOSBEcyxA8i4C1eC9EEWfiMJUlU/b/C9xhQKWu8n
         HWAxME0RJ6MWIXzfS1MRC/7NNH+rpAXhZkwZ4eklRe8co1U25heR2cq8qrye6IdzQngQ
         /Q9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796915367; x=1797520167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUyVM9SzoYJkh8K/4YPg0oh6epbCzqY/vVq4SbEmwrk=;
        b=Toewg07dLqHmeKVvcW1/xc5Wd6aLf1bIBO4GeiOxWPq+a7CfU+X18nUByBEuLR1NS/
         isuxmkQpfLipAAJuHsdgRN9eQbPet1DHHi9EvcMYEcR+Oe27hsifcUb7u/ycCfA8DuSx
         pwbCZKmFOe67tSp9cd68jTrwtHhBx+636W8xE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915367; x=1797520167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUyVM9SzoYJkh8K/4YPg0oh6epbCzqY/vVq4SbEmwrk=;
        b=BQUn1ml0s/QpZLyl/P/RKa0lDoOC60TdWiMFkGPdjYwi2PWUz9ZDKwXw83pZ3vh12d
         adLtd1YzcZ/2uIQ+8SyWXoSH7v/lF6dMsRRKC+hXTa287teN90LZ6N+N8g11PSFkIzX+
         O/Qa6UrytdqaG9ZbKwo+pmfwo/pEWgxCT6SYG/gxkyti1mjzqqaPJbL8QzumwLPPlcB7
         LWaPTQYTBTCwxFikoBmQ3dJ+/xhVh327Fa1sXdD3RVsWi4hQLeSzZO5CN/UtHS9gu/zh
         yn4r+wG6ZkW15zXTm0fw1jLkYwFQk+LyhtZICJ52KnSiuCqVkwYRZadRaXy6+EHFfv6P
         9pdw==
X-Gm-Message-State: APuU4Z+UWG4jH+MkoWs608eJX2S9GauEcw8SnfcBGLAP7aUTdXS2pJK1
	Yfs6QVDTjLZ7IqAhB+5XrGcCYTPV04o97ab+nTF8+gkgNX20EziMQSP52YVCRBESVE7GWktC4ml
	LsQ4M/Nm3sTTtDXWBVIHDmttWigXjMhENyUSk/yUP
X-Gm-Gg: AZFdTZfwFwHMhY+Re+7iyGLvcMTJvUITY9kyqpGoLotBaJ48KpnVufo3FgNq34GAnoX
	CHqB4gqK7vjUJcmi0CdrmlSGfOenrS/tN6hHcLWpoHxH14hcViJP3Qe7b6BAdX58Xhc1UPFAFmh
	Dp1pPpmSgJHN4dbECU+5vkKonLjNKkctAlnT6MRV0qN5UvxRpuvWcyLh8F2wphRK42qQlAYdgjD
	/RYOpn1dC2xSB4aTzcUlZKHGQY0Qr+mjOQSyIsC5MYyL15XoZ0IsJ6RdErnDJH33walxOlX89OB
	Cj4E+fL3u6yPo8WE/79cY+U2BI5UC47962h5niwRPFybPmqMo3T5izbAOsqIitKtF8lvMDIFPjg
	nTyaT0umF47Hl5iviT3g13OywBGHSOQDm0shwyfkzAne2/T251e9NAi7ousuvtkyrLDxERT1tlX
	ergY7tNEXC5FvtY6qO2vspJAOG0/wE2GnfU8gb6B8X7SPOYcka5OysacbWfELI026Bte5S7jtte
	Z/dLQA=
X-Received: by 2002:a05:6a00:1d98:b0:8b9:227b:bfc with SMTP id
 d2e1a72fcca58-8e66643db9cmr2094985b3a.1.1796915366879; Thu, 10 Dec 2026
 07:09:26 -0800 (PST)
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
In-Reply-To: <87mrqds57o.fsf@toke.dk>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 10 Dec 2026 10:09:14 -0500
X-Gm-Features: Aa3M54rP2108KgMqn4FZGjtFkA5YDQH2hCgYTu59qBDASJ-A7igDecrdn3jaQPE
Message-ID: <CAM0EoMm==_rOm5paOknxj-XRU9uHXrAs090wpDW_GiUGCwiyXA@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 7:14=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen <t=
oke@toke.dk> wrote:
>
> Jamal Hadi Salim <jhs@mojatatu.com> writes:
>
> > The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
> > ancestors by the headers replicated per segment without passing their
> > enqueue guard, so refuse such a split here.
> >
> > To make the refusal leave no state behind, segment before the flow is
> > resolved: split cake_hash() into
> > a side-effect-free key extraction (still on the original skb) and a
> > resolution that runs only on admission.  This also stops a failed
> > skb_gso_segment() from leaving the set-associative table updated for a
> > packet that was dropped.
> >
> > A split an ancestor cannot absorb is refused, because
> > qdisc_tree_reduce_backlog() would grow it without its enqueue guard
> > seeing the sum.  The list is deferred to free so the tail segment's
> > sock_wfree() never runs under the qdisc lock.
> >
> > Found by our review of an earlier revision of this series, and refined =
by
> > Sashiko's reviews of the split path.
> >
> > Some context: tag every deferred segment with QDISC_DROP_OVERLIMIT --
> > skb_gso_segment() keeps the control block at cb offset 32, aliasing the
> > qdisc drop reason into every segment, so tagging only the head left the
> > rest with a headroom-sized value. Read the flow mode once with READ_ONC=
E()
> > so a concurrent cake_mq reconfiguration cannot extract and resolve in
> > different modes.
> >
> > The reconciliation's length is signed, so the segment-sum subtraction
> > cannot be mistaken for growth.
> >
> > Conditions to recreate the bug:
> >   # Attach a held tun fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
> >   # IFF_BACKPRESSURE) and never read it, so the tx queue stays stopped =
and
> >   # the packets park in the root qdisc, then:
> >   ip link set tun0 txqueuelen 32 up
> >   ip addr add 10.99.0.1/24 dev tun0
> >   # a stab overhead of 1048468 accounts each 92-byte packet at 1048560
> >   # bytes.  4095 queued packets are already above QDISC_MAX_BACKLOG, so=
 the
> >   # enqueue guard drops the GSO skb before the split is tried; 4094
> >   # packets leave 2162655 bytes below U32_MAX, and the split reserves
> >   # 2 * max(segment sum, original length), so only a segment sum above
> >   # 1081327 reaches the check and cake drops the whole list.  A 65000-b=
yte
> >   # UDP_SEGMENT payload with a 1400-byte segment size sums to 66316 byt=
es
> >   # and passes.  Setup needs CAP_NET_ADMIN in a user namespace of its o=
wn
> >   # (unshare -Urn); the payload itself does not.
> >   tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
> >       cake split-gso memlimit 512Mb
> >   # Fill the queue to the window with 4094 92-byte frames (1048560
> >   # accounted bytes each) and then send the split:
> >   python3 -c 'import socket
> > s =3D socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
> > s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 33554432)
> > for _ in range(4094):
> >     s.sendto(b"A" * 64, ("10.99.0.2", 9))'
> >   # The stab clamps qdisc_pkt_len() for the original to 1 MiB, so the
> >   # split reserves 2 * max(segment sum, original length) =3D 2 * 104857=
6 =3D
> >   # 2097152 bytes, leaving 65503 of the 2162655 below U32_MAX.  The
> >   # example above (65000-byte payload, 66316 accounted bytes) is admitt=
ed
> >   # by that slack.  A refusal needs a segment sum above 1081327 bytes.
> >   # The clause is a defensive bound, not a proven one: the shape that c=
an
> >   # reach it is an encapsulated trusted TSO with a small inner MSS, whe=
re
> >   # the initializer replicates outer and inner headers on every
> > segment.
>
> I tried parsing this multiple times, and failed. So:
>
> > +             reserve =3D 2 * max_t(u64, slen, len);
>
> Why the 2* ?

is for a "duplicating parent" -  ex: netem clones and reinjects the
skb before the original slen is charged, so the ancestors can have two
copies of the split queued at once and the check needs room for both.

yeah, this text description could be better. If there's a reason for
a resend, I will tighten it up. I looked at the commit log and only
3/4 mentions the justification for the 2x but vaguely: "The split
books the segment sum, not the clamped copies, because a duplicate
books its clone twice.=E2=80=9D The cover letter would have been a good foc=
us
point. There are code comments all over the affected qdiscs, though
(dualpi2, netem, etc) but they are also "vague"

cheers,
jamal
