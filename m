Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435718;
	b=wBgPaAuYRnXNXsSq/NWGDLS9pBFNwLzkM8yEdDuTaJhaElJd/SWgD22VmEAG9ILONber
	 T4bBioCD5+kdcYzdDPfO9JFlA7YOzn8S0uGe0oI2b2tK1vZ8uQLxcHILCi0PKd4X1Uwy2
	 pFmiCxvcAIy+tjl2lrSsrKe5Vd2lkgvVzgMwaP0yKlOXxytuSHS0bPIeyDdqOlfB6JhWH
	 E3Jbav1LEQSBvNzdIUgx7KnQKHTodESdRyEhvMo/C3fRs1DmORXHNo1ZuRc0+YZKAPMkW
	 XpdIOIjavQQG7Q55YtdkzRQFAdX+KsQ7Hs1HfYqkXCsrnlboczLvexfKSe5JbmxoG7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mudPetovtR//aeTccAldD0Aq7bXW/nJHdvZvo7ZKHA8=;
	b=DQ9yI8ScIOJa3WiTQdG7CyAhtczTp83b4Dd2A5mxffaVdfxzH2ZNL4pg+U4pRT6rtZ77
	 KB/kbcuzyO2UK0cCzExJovpjYa6OyS+v4ixM3zjMXoIk5Q0J+75Pc0zet32zguQ41HXcK
	 Gxe2Mbp647IOTZqcQp8k8XrGm9w8I5Y4AezHy2ow3WqDLls9nxdWGEocfcjVjhBJjf3Du
	 2g1EUc3Q4IEgm5DUqvJ9k56lX/Yt6Ab9iOf2DwZdeAeDSVRb+zuX8mjefK02wchkht7sC
	 2tf9hHvfNQv9bKD+OExe37M8hIXTdJtYPRV6Y4ZKjeSHrvLDUCb0Z5unlaoRe2QVCzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uvhch775;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D0F606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D0F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uvhch775
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-54492d8a988so681cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:41:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435717; cv=none;
        d=google.com; s=arc-20260327;
        b=kT0BGIMqJAevdpxcyOPOl4YNkPC5J5opTQUBpocGu3TOjR9lE+iVrg+6cVaJwfSPMg
         kKmJZ5wUff2aT3C0OHFYq3rjMECvV7kS3hhNRB/KplhYBoiRNsghbGBIOyVfJ8o9ECkM
         4wVjhusogkQpQ+DdM6ksFc1bEdcW5mCQUH0pglv6BxhBvsgSU208QtUOZKFEjOz4dSR6
         xR3hGBbsERiOHRHjDr36kgIMgz9dtqTyrblmwcWnN/LpdEC+xLNLyZ1GwEAw02PK6hUV
         uaGIR5/+mNNoKhR5JT7h9xx12LWbGmGQ0754tr7sthm7NWNHwgNYuDVVcX+ojySfLO8L
         V0RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mudPetovtR//aeTccAldD0Aq7bXW/nJHdvZvo7ZKHA8=;
        fh=S5vdQthlYIMvXY+cZoVRSodX4gJtIRuW7QP160/jDVU=;
        b=VuRKbvqCb3lKns8h46RhoB6HEt46bycIsh2Qt/3//ufgGW7m4akk5XtcX1iwm9q1ab
         YsaDf3by9XgSwYEn8g73o5AU6AARjCJUolU8Fw3eMH26c6B5fupAWa7023ynkWPNCknL
         TtsaexxzFY5X3tBZQEeNKesQ8xRI+xfH6O817mmjUmFBnJ4zOkrn9TqoG2o8Y2ABt3Lu
         WkixIX4G2hf4dzzAwIeOiuXaeO3JGRBWm+vTLs7rAd1MjbRDLSsOEpzkl4wluJMDSY3c
         6QytzyP7Kra81Cy5JRR18B8p/6gXGV2V47zIu0Vfb8IRmWhTdKD+gq0dBL/ISJRDXMVD
         j7iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797435717; x=1798040517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mudPetovtR//aeTccAldD0Aq7bXW/nJHdvZvo7ZKHA8=;
        b=Uvhch775pNzkteB5RTIulIJ5rOrl57b9jpQ8vmwpGp3xbJqhF7xl1zjv8yqEinGz7O
         ysmBDG1Lts/IrXd4OEatOzPez0V/zApw9VW9rv8lb13p7kHghlDVoKnUc2f8FUTFxGSU
         DHwe2P6XsVN8BQ4EthuF4kRWLM5nlPBfD8vhpVgaCO2iV0RiD02vHKOJA5PBpuwgbztd
         cXhp1qqEmdLSWvqVPjqXT07ASUl0BirhDmt6CWsf8+iPmg/JVhMkfwW7OlCh0b6Yz9QN
         Y2mbhurZHiT2efoS0I4CBJxm3LiI7VP0Li64wrOaby44+rhIZJGeHz5Mz3y4A0wNiPQe
         DZHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435717; x=1798040517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mudPetovtR//aeTccAldD0Aq7bXW/nJHdvZvo7ZKHA8=;
        b=qQ9l6e1kn7/bIHu18n69om5HgUJywpCy1z9BMAYNUxICxtUpT5C3OlMnRZl64VY1Dd
         mMx0aRIwEtX5YxenkG9K0B1fi9SMOESVMif5ldDuu4gvb0j+A+eOJIIKItAGs22TY+51
         VA2Q0CS8WoRSyigTTXuuvNiaBdb5JacIDFOG7APusNoXqZuUE6Klrd4SePxsvDSuC/of
         J+Qp4yDUMdl+s9guPGk1Nh8Fr5JxccTDAuhviGiqy8A29xpC2dPZX2WcsXr4n+B5tSy0
         eP1o5+gil8sT4DMU8zUDN49OUVxqqrl4BN7bbvSsmo00nuKYHS8ozY1k0Oak6/Pb9lAa
         xG6Q==
X-Forwarded-Encrypted: i=1; AL+hErHlCzrBSDI8I4pa2FKgaXXpmE0wLAP7Zr7BDFwAv0r2p1w0XxTE3nT8dBvsr7GU89+WwyPfYOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEaaV1cVNOq8WGzI8AlFhdDVol5FJES6sDemSEfiFo33KBC26X
	pbitMChQk8ORopxwAIDj9Dj9Bys9A4YPWZDt0mvvKGgC0rAz2AwNKt7Vj8xc/I8je3oD+DhhjsD
	fP7/wCRSEcmJmMaQVC3FmQRY2pgtK0gOzmav11RU1
X-Gm-Gg: AZFdTZf8drkfD9WZ/HsdRRQUBVYjqTOmk2MWaoovp+NXqx8lboB02Pycj0+9wPIwbC/
	fwO6Lo4dpFNJMMLTmuKQib6FOZr6OsYnOR5qllsO9eEGhF8LVwzx4F+hWLbtXbo9A1Te7lE/+06
	HxVRe2AyQU7Yeg/6prAcHTornjte+PNsqigNjiFJ+yjjIMcomadGbA4PgDJ6/aaKSo/tKMy5Hm8
	gbDx2Kc8IfmbJxmDeZFxfwOcyp5w2qAx9YKUgFbtTy2bQOIhAMLoeMn9QM0YX2z2kUVkynm/QlU
	gStkFDrYOdZgzx3NQ9ggNxFGAQxLSdv6For9I7fNMZYYrXSfKmy3e/GKO8kRpOJt29eOUL31K45
	WPe3+GflcTY3aS6I+OQrFRIO2FB9bQZx3vRBs3NOz8b58GT61eZdp7GjKOK4xlCaUwprEaUft1C
	x4NSSXQZ4xpc/PhhZ9t8gwqFdyGThd4tsW+1FHtjLQ09mkhcz9CNg75W/Fm8UDCRRTcQ==
X-Received: by 2002:a05:622a:4d91:b0:55e:ffaf:1db1 with SMTP id
 d75a77b69052e-5603d78f633mr14534781cf.11.1797435715740; Wed, 16 Dec 2026
 07:41:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216130234.222068-1-edumazet@kernel.org>
In-Reply-To: <20261216130234.222068-1-edumazet@kernel.org>
From: Neal Cardwell <ncardwell@google.com>
Date: Wed, 16 Dec 2026 10:41:35 -0500
X-Gm-Features: Aa3M54p7N6sLdjkuPVLrjesL3l-L1zxqwrDhR4fvL857UfO47ey6Tdqwuq5apro
Message-ID: <CADVnQymPja_3AYt7KkOz9=aA_BzjZiA68AuMqxhed4pfiyAR-w@mail.gmail.com>
Subject: Re: [PATCH net] tcp: do not grow skbs past sk_gso_max_size in tcp_write_xmit()
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:02=E2=80=AFAM Eric Dumazet <edumazet@kernel.org> =
wrote:
>
> TCP_SKB_CB(skb)->tcp_gso_segs is a 16bit field. This is fine as long
> as skbs in the write queue are not bigger than GSO_MAX_SIZE, which is
> 65535 * TCP_MIN_GSO_SIZE: Even if MSS shrinks to its minimal value
> after the skb was built, tcp_set_skb_tso_segs() can not compute
> more than 65535 segments.
>
> tcp_sendmsg() honors this through tcp_xmit_size_goal(), and
> tcp_skb_shift() has an explicit check.
>
> However, tcp_write_xmit() can call tcp_grow_skb() to grow the skb
> at the head of the write queue up to cwnd_quota * mss_now bytes,
> where cwnd_quota is capped by tcp_tso_segs(). The later is only
> bounded by sk_gso_max_segs: tcp_tso_autosize() returns at least
> sysctl_tcp_min_tso_segs segments, and ca_ops->tso_segs() can return
> anything, regardless of sk_gso_max_size.
>
> With a big MSS (loopback) and tcp_min_tso_segs set to 10, the head skb
> can thus grow to 524288 bytes. If MSS is then lowered to 8 bytes
> (TCP_REPAIR_OPTIONS setting mss_clamp to 48, timestamps and three
> SACK blocks), tcp_set_skb_tso_segs() computes 65536 segments and
> stores zero in tcp_gso_segs. The next tcp_write_xmit() then hits
> BUG_ON(tcp_skb_pcount(skb) <=3D 1) in tcp_tso_should_defer(). [1]
>
> All of this can be done from an unprivileged user namespace,
> tcp_min_tso_segs being a per netns sysctl.
>
> Even without the overflow, such skbs exceed the device gso_max_size
> (or gso_ipv4_max_size) and have to be segmented in software.
>
> Cap the size tcp_write_xmit() wants to reach to sk_gso_max_size.
> This is only done if more than one segment is wanted, because
> sk_gso_max_size is not set for sockets that can not use GSO.
>
> Also add a DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs()
> to catch other offenders.
>
> The report came with a reproducer, but does not state how the issue
> was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
> kernel, no error injection): without the tcp_write_xmit() change, it
> triggers the new DEBUG_NET_WARN_ON_ONCE() then the BUG below. With
> the full patch, the reproducer completes without any splat.
> Kernel selftests were not run.
>
> [1]
> kernel BUG at net/ipv4/tcp_output.c:2545!
> Oops: invalid opcode: 0000 [#1] SMP NOPTI
> CPU: 5 UID: 1000 PID: 880 Comm: poc Tainted: G        W           7.4.0-r=
c6+ #4797 PREEMPTLAZY
> RIP: 0010:tcp_write_xmit+0xee2/0x19c0
> Call Trace:
>  <TASK>
>  __tcp_push_pending_frames+0x37/0xd0
>  do_tcp_setsockopt+0xd8f/0xee0
>  do_sock_setsockopt+0xc2/0x1c0
>  __sys_setsockopt+0x8f/0x100
>  __x64_sys_setsockopt+0x1f/0x30
>  do_syscall_64+0x91/0x550
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
>  </TASK>
>
> Fixes: 8ee602c63520 ("tcp: try to send bigger TSO packets")
> Reported-by: Manas <manas@hacktron.ai>
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>
> ---
>  net/ipv4/tcp_output.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
> index aebf26a86863b0d3cb33e4d09d3f5491c4046fa2..a69dd5bb8cfd277478232e48e=
502ce06d84a7528 100644
> --- a/net/ipv4/tcp_output.c
> +++ b/net/ipv4/tcp_output.c
> @@ -1824,6 +1824,8 @@ static int tcp_set_skb_tso_segs(struct sk_buff *skb=
, unsigned int mss_now)
>         }
>         TCP_SKB_CB(skb)->tcp_gso_size =3D mss_now;
>         tso_segs =3D DIV_ROUND_UP(skb->len, mss_now);
> +       /* TCP_SKB_CB(skb)->tcp_gso_segs is 16 bits. */
> +       DEBUG_NET_WARN_ON_ONCE(tso_segs > U16_MAX);
>         tcp_skb_pcount_set(skb, tso_segs);
>         return tso_segs;
>  }
> @@ -3084,7 +3086,15 @@ static bool tcp_write_xmit(struct sock *sk, unsign=
ed int mss_now, int nonagle,
>                                 break;
>                 }
>                 cwnd_quota =3D min(cwnd_quota, max_segs);
> -               missing_bytes =3D cwnd_quota * mss_now - skb->len;
> +               limit =3D cwnd_quota * mss_now;
> +               /* tcp_min_tso_segs or ca_ops->tso_segs() can ask for mor=
e
> +                * than sk_gso_max_size bytes. Do not build such skbs:
> +                * GSO_MAX_SIZE is 65535 * TCP_MIN_GSO_SIZE, so that
> +                * tcp_gso_segs (16 bits) can not overflow if MSS shrinks=
.
> +                */
> +               if (cwnd_quota > 1)
> +                       limit =3D min(limit, sk->sk_gso_max_size);
> +               missing_bytes =3D limit - skb->len;
>                 if (missing_bytes > 0)
>                         tcp_grow_skb(sk, skb, missing_bytes);
>
> --
> 2.53.0

Thanks, Eric! I ran this through an LLM and it came back with the
following, which sounds plausible, so I will pass it along for
discussion:

...the local cap drops limit below mss_now on default Linux loopback
sockets and produces non-MSS-aligned TSO super-packets with runt tail
segments when cwnd_quota * mss_now > sk->sk_gso_max_size. Enforcing
the sk->sk_gso_max_size bound inside tcp_tso_segs() instead solves the
crash, keeps TSO skbs MSS-aligned, fixes all callers consistently, and
adds zero division overhead on the fast path.

...

1. Capping limit drops below mss_now on stock loopback and small
gso_max_size devices

The patch assumes sk->sk_gso_max_size is only unset or smaller than
mss_now on sockets that cannot use GSO (cwnd_quota =3D=3D 1). In practice,
GSO-capable sockets routinely have sk->sk_gso_max_size < mss_now,
causing the new if (cwnd_quota > 1) branch to shrink limit below a
single MSS.

On default Linux loopback (lo), dev->mtu is 65,536 bytes and both
dev->gso_max_size and dev->gso_ipv4_max_size remain at
GSO_LEGACY_MAX_SIZE (65,536 bytes). Although gen_lo_setup() calls
netif_set_tso_max_size(dev, GSO_MAX_SIZE), that helper raises
dev->tso_max_size without increasing dev->gso_max_size or
dev->gso_ipv4_max_size.

When sk_dst_gso_max_size() computes max_size - (MAX_TCP_HEADER + 1),
MAX_TCP_HEADER is at least 192 bytes (and 320 bytes on typical distro
configs), leaving sk->sk_gso_max_size at 65,215 to 65,343 bytes.
Meanwhile, mss_now on loopback is 65,464 to 65,496 bytes, so
sk->sk_gso_max_size < mss_now holds by default on every stock loopback
TCP connection.

With default sysctl_tcp_min_tso_segs =3D 2, tcp_tso_autosize() evaluates
bytes / mss_now =3D 0 and floors to 2 segments, so cwnd_quota is 2
whenever cwnd allows. This creates an inversion: when cwnd_quota =3D=3D 1,
limit is mss_now (65,484 bytes), but when cwnd_quota =3D=3D 2, limit drops
to sk->sk_gso_max_size (65,215 bytes).

The same problem appears even more sharply via netlink. Because
ifla_policy in net/core/rtnetlink.c permits IFLA_GSO_MAX_SIZE and
IFLA_GSO_IPV4_MAX_SIZE down to MAX_TCP_HEADER + 1, a GSO-capable
socket with sk->sk_gso_max_segs =3D=3D 65535 can have sk->sk_gso_max_size
=3D=3D 0, making limit =3D 0 and disabling tcp_grow_skb() even for
coalescing tiny writes toward 1 MSS. By contrast, tcp_xmit_size_goal()
explicitly returns max(size_goal, mss_now) so single-segment
coalescing always reaches mss_now.

2. Capping to raw sk->sk_gso_max_size produces non-MSS-aligned skbs
and runt tail segments

tcp_xmit_size_goal() always builds full write-queue skbs as exact
integer multiples of mss_now (floor(sk->sk_gso_max_size / mss_now) *
mss_now). Because sk->sk_gso_max_size subtracts MAX_TCP_HEADER + 1, it
is almost never an exact multiple of mss_now.

Whenever cwnd_quota * mss_now > sk->sk_gso_max_size >=3D mss_now, every
full skb in sk_write_queue has skb->len < sk->sk_gso_max_size. With
the patch, missing_bytes =3D sk->sk_gso_max_size - skb->len is strictly
positive on every full skb, so tcp_grow_skb() pulls the non-MSS
remainder out of next_skb.

Standard Ethernet (1,500-byte MTU, mss_now =3D 1448, sk->sk_gso_max_size
=3D 65215): tcp_sendmsg() builds 65,160-byte skbs (45 MSS). If
sysctl_tcp_min_tso_segs > 45 or a ca_ops->tso_segs() callback requests
more than 45 segments, missing_bytes is 55 bytes, causing
tcp_grow_skb() to steal 55 bytes from next_skb on every skb.
Loopback with 128 KiB gso_max_size (sk->sk_gso_max_size =3D 130751,
mss_now =3D 65484): Even with default sysctl_tcp_min_tso_segs =3D 2, 2 *
65484 > 130751, so tcp_grow_skb() steals 65,267 bytes from the next
65,484-byte skb and leaves a 217-byte runt behind.
Wire and GRO impact: Because tcp_mss_split_point() still receives the
uncapped cwnd_quota, tso_fragment() does not trim the skb back to an
MSS boundary. The sub-MSS tail segment is transmitted on the wire,
forcing GRO to flush on the receiver in tcp_gro_receive() and
cascading skb_shift() churn across subsequent skbs.

3. Moving the cap into tcp_tso_segs() fixes all callers cleanly

The commit message accurately traces the root cause to tcp_tso_segs()
ignoring sk->sk_gso_max_size, yet the patch leaves tcp_tso_segs()
unchanged and caps only tcp_grow_skb(). Leaving max_segs uncapped
affects three other consumers in net/ipv4/tcp_output.c:

tcp_tso_should_defer() (line 2554): Checks if (limit >=3D max_segs *
tp->mss_cache) goto send_now;. When max_segs * mss_cache >
sk->sk_gso_max_size, TCP can unnecessarily defer an already full
device-sized TSO skb while waiting for an unachievable window.
tcp_mss_split_point() (lines 2364 and 3109): Computes max_len =3D
mss_now * cwnd_quota. Pre-existing skbs larger than the current
sk->sk_gso_max_size (for example after a route change to a
lower-gso_max_size device) are not split to the new device limit and
fall back to software GSO in net/core/dev.c.
tcp_xmit_retransmit_queue() (lines 3805 and 3824): Calls
tcp_tso_segs() specifically to cap retransmitted SACK-coalesced skbs.
In addition, if a BPF ca_ops->tso_segs() returns a very large count at
64 KiB MSS (for example 33,000 segments), len =3D cur_mss * segs in
__tcp_retransmit_skb() (line 3672) can overflow signed int and bypass
fragmentation.

Capping inside tcp_tso_segs() handles all callers, preserves MSS
alignment, and avoids any extra division on the common fast path:

static u32 tcp_tso_segs(struct sock *sk, unsigned int mss_now)
{
  const struct tcp_congestion_ops *ca_ops =3D inet_csk(sk)->icsk_ca_ops;
  u32 tso_segs;

  tso_segs =3D ca_ops->tso_segs ?
    ca_ops->tso_segs(sk, mss_now) :
    tcp_tso_autosize(sk, mss_now,
      READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_tso_segs));
  tso_segs =3D clamp_t(u32, tso_segs, 1, sk->sk_gso_max_segs);
  if (unlikely(tso_segs > 1 &&
               (u64)tso_segs * mss_now > sk->sk_gso_max_size))
    tso_segs =3D max(sk->sk_gso_max_size / mss_now, 1U);
  return tso_segs;
}

Key properties of this alternative:

+ Zero fast-path division: When tcp_tso_autosize() returns bytes /
mss_now, bytes is already capped at sk->sk_gso_max_size, so
(u64)tso_segs * mss_now <=3D sk->sk_gso_max_size and the division branch
is not taken.
+ No division-by-zero risk: Even defensively, if mss_now =3D=3D 0,
(u64)tso_segs * 0 > sk->sk_gso_max_size is guaranteed false because
sk->sk_gso_max_size is unsigned.
+ Handles non-GSO and sk_gso_max_size < mss_now uniformly: Non-GSO
sockets have sk->sk_gso_max_segs =3D=3D 1 (skipping the branch), and
sockets with sk->sk_gso_max_size < mss_now (stock loopback or small
netlink gso_max_size) cleanly return 1 so tcp_grow_skb() still
coalesces up to a full mss_now.
+ Overflow-safe across mid-loop route changes: Even if
tcp_transmit_skb() triggers a route rebuild that lowers
sk->sk_gso_max_size inside the tcp_write_xmit() loop, the pre-loop
max_segs already satisfies max_segs =3D=3D 1 || max_segs * mss_now <=3D
old_sk_gso_max_size < GSO_MAX_SIZE, so tcp_gso_segs still cannot
overflow.

If this approach is adopted, the doc comment above u32
(*tso_segs)(struct sock *sk, u32 mss_now) in include/net/tcp.h (line
1414) should also note clamping against sk->sk_gso_max_size. If the
fix instead remains localized in tcp_write_xmit(), limit should at
minimum be floored at mss_now and quantized down to a multiple of
mss_now when capped by sk->sk_gso_max_size.

4. Strengthening the defensive assertion in tcp_set_skb_tso_segs()

The new DEBUG_NET_WARN_ON_ONCE(tso_segs > U16_MAX) check is helpful,
but it remains silent when an oversized skb is created at large MSS.
For example, a 524,288-byte skb at 65,484-byte MSS yields tso_segs =3D 9
and only triggers the warning if MSS later shrinks to 8 bytes.

Changing the check to DEBUG_NET_WARN_ON_ONCE(skb->len > GSO_MAX_SIZE
|| tso_segs > U16_MAX) catches any future path that builds an skb past
GSO_MAX_SIZE immediately at large MSS, while still catching any
hypothetical mss_now < TCP_MIN_GSO_SIZE bug via tso_segs > U16_MAX.
GSO_MAX_SIZE is already in scope in net/ipv4/tcp_output.c.

...

Eric, WDYT?

Thanks!
neal
