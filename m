Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932290;
	b=MzCnMh+cY2wePkyHS0kg7VepzEmK2VDFe++dN9tcWgiL7NOR6vT8boBnpIdE4tivlMZi
	 /knqdkXllUnqqSjqGVVzY4gWlG5feunKFmp28QIDXHwhdTD3wt3cgQC9q78nYEvqpgW9z
	 sy1P2W74hXI9ZFULkNJPuZNkFkjrC9W67BaGpw+CQrTMK/NPNUJ6AGO3N27PJKLOsu9q4
	 5MA1wliwod1p1BfHCfVWM1Twn3ww7S5KRDXlJcff4nI1q9/xWVwoTPw0/slz9PF1TCbr5
	 5KKhd/UqJIpVGK4FgWspdCZgmtP4mnwIePGW9HlhINcuQnHI8Ejq3vmumUpnD28NAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932290;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jV4dfFHyj1IuGZCEl5cls8H9YCN+VWnUGwJfGQ2TJXc=;
	b=BUMrTjURguj7Jh9G9KUVLtMz7fES5ANnsdAYUNfjcLGRxGeN7jyy27h0khVaoZE7IwT5
	 +XeCKsGiH6/S1qjwxJjJBtalKcZKuqW5C9V2aDKNdKWR7IxJz5NM9SnG8KJPkVpHIG8SN
	 GfLjRinvVdE8NnrrOHhaZV7FcHzGHBcRc+3BUfQPQ4bZZcSp2/oJV9f+B2sOFm/Gbyfwz
	 4o8gVco7gIu60DXHCaJHe06I/NQyOeTv5eyjlkZC6CQVHPxO8pbcs39E9j9TmKU1vaEcG
	 je0dB+BytOyNH0hHvpipX2vgSK7VfQM9VpQQ2r+xXwMhqkBpoIrzrGfBltgJdzEUgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=HUi9oxzs;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8F7606A680
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8F7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=HUi9oxzs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796932286; bh=Ny1+oSC7XtZ32eAEtbfDpZzkZHUpOqtJhMyIFjGeSUY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=HUi9oxzsOCV4c54RDizB4k/GFRHJRlyo30uZbkSXcfFEgTVKHjKkxlR6k4TvAqDQJ
	 4Ask3sbXJ+zA6Ef/E+fCDYo0qvaERu5wyTYk83Hepz93EgM+vRl/fncQQ0Q4i7JqFH
	 +tdorNWid6VGJeq/r8h52VmkJcUCXieX5LV1UDllSZVZ0R8N0qI35IG6SORDFRiDfn
	 H6pSmhsA902PTyQsA18GBLAuHeYJVLiAihVtk+o2Eqyggx0nQCXqxsKLSDcyrB/pke
	 uYeh3nWsBSXErgCQZtMZpW0KlGousQyx28nLfbCnkrzc7fSJzc9WwXq59F1gc/9/RN
	 WO6U12PLipzDw==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, Stephen
 Hemminger <stephen@networkplumber.org>, Vinicius Costa Gomes
 <vinicius.gomes@intel.com>, cake@lists.bufferbloat.net, Victor Nogueira
 <victor@mojatatu.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Sashiko
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
In-Reply-To: <CAM0EoMm==_rOm5paOknxj-XRU9uHXrAs090wpDW_GiUGCwiyXA@mail.gmail.com>
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
 <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com> <87mrqds57o.fsf@toke.dk>
 <CAM0EoMm==_rOm5paOknxj-XRU9uHXrAs090wpDW_GiUGCwiyXA@mail.gmail.com>
Date: Thu, 10 Dec 2026 20:51:25 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87ik10syma.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Jamal Hadi Salim <jhs@mojatatu.com> writes:

> On Thu, Dec 10, 2026 at 7:14=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen =
<toke@toke.dk> wrote:
>>
>> Jamal Hadi Salim <jhs@mojatatu.com> writes:
>>
>> > The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
>> > ancestors by the headers replicated per segment without passing their
>> > enqueue guard, so refuse such a split here.
>> >
>> > To make the refusal leave no state behind, segment before the flow is
>> > resolved: split cake_hash() into
>> > a side-effect-free key extraction (still on the original skb) and a
>> > resolution that runs only on admission.  This also stops a failed
>> > skb_gso_segment() from leaving the set-associative table updated for a
>> > packet that was dropped.
>> >
>> > A split an ancestor cannot absorb is refused, because
>> > qdisc_tree_reduce_backlog() would grow it without its enqueue guard
>> > seeing the sum.  The list is deferred to free so the tail segment's
>> > sock_wfree() never runs under the qdisc lock.
>> >
>> > Found by our review of an earlier revision of this series, and refined=
 by
>> > Sashiko's reviews of the split path.
>> >
>> > Some context: tag every deferred segment with QDISC_DROP_OVERLIMIT --
>> > skb_gso_segment() keeps the control block at cb offset 32, aliasing the
>> > qdisc drop reason into every segment, so tagging only the head left the
>> > rest with a headroom-sized value. Read the flow mode once with READ_ON=
CE()
>> > so a concurrent cake_mq reconfiguration cannot extract and resolve in
>> > different modes.
>> >
>> > The reconciliation's length is signed, so the segment-sum subtraction
>> > cannot be mistaken for growth.
>> >
>> > Conditions to recreate the bug:
>> >   # Attach a held tun fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
>> >   # IFF_BACKPRESSURE) and never read it, so the tx queue stays stopped=
 and
>> >   # the packets park in the root qdisc, then:
>> >   ip link set tun0 txqueuelen 32 up
>> >   ip addr add 10.99.0.1/24 dev tun0
>> >   # a stab overhead of 1048468 accounts each 92-byte packet at 1048560
>> >   # bytes.  4095 queued packets are already above QDISC_MAX_BACKLOG, s=
o the
>> >   # enqueue guard drops the GSO skb before the split is tried; 4094
>> >   # packets leave 2162655 bytes below U32_MAX, and the split reserves
>> >   # 2 * max(segment sum, original length), so only a segment sum above
>> >   # 1081327 reaches the check and cake drops the whole list.  A 65000-=
byte
>> >   # UDP_SEGMENT payload with a 1400-byte segment size sums to 66316 by=
tes
>> >   # and passes.  Setup needs CAP_NET_ADMIN in a user namespace of its =
own
>> >   # (unshare -Urn); the payload itself does not.
>> >   tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
>> >       cake split-gso memlimit 512Mb
>> >   # Fill the queue to the window with 4094 92-byte frames (1048560
>> >   # accounted bytes each) and then send the split:
>> >   python3 -c 'import socket
>> > s =3D socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
>> > s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 33554432)
>> > for _ in range(4094):
>> >     s.sendto(b"A" * 64, ("10.99.0.2", 9))'
>> >   # The stab clamps qdisc_pkt_len() for the original to 1 MiB, so the
>> >   # split reserves 2 * max(segment sum, original length) =3D 2 * 10485=
76 =3D
>> >   # 2097152 bytes, leaving 65503 of the 2162655 below U32_MAX.  The
>> >   # example above (65000-byte payload, 66316 accounted bytes) is admit=
ted
>> >   # by that slack.  A refusal needs a segment sum above 1081327 bytes.
>> >   # The clause is a defensive bound, not a proven one: the shape that =
can
>> >   # reach it is an encapsulated trusted TSO with a small inner MSS, wh=
ere
>> >   # the initializer replicates outer and inner headers on every
>> > segment.
>>
>> I tried parsing this multiple times, and failed. So:
>>
>> > +             reserve =3D 2 * max_t(u64, slen, len);
>>
>> Why the 2* ?
>
> is for a "duplicating parent" -  ex: netem clones and reinjects the
> skb before the original slen is charged, so the ancestors can have two
> copies of the split queued at once and the check needs room for both.

Erm, but the clone get enqueued on its own and will be subject to the
same check, no? So why can't we just check for the one copy here, and by
the time the second one comes around, that same check will trip and the
clone will be dropped, no? With this it sounds like you're trying to
preserve some kind of "clones always travels together" kind of
semantics? Or am I missing something else here?

-Toke
