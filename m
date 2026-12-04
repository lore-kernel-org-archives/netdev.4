Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394815;
	b=ZBygAMcSRQJDczmgQe1tQFDATSjr8r4Y5fOQpsfCYFm+XwJXHslMkpNkkpdJ/Icluw6E
	 te2QnfsOTcYk2TO+cfNwu4VwomMdL/ZNdDpnNertCfHMHOCXMnmuRKObc2vRMDxPVvp39
	 IVgGrbNFSdnxq2ZLpB//EuRY5JPTB+8s/R2p/ne+T6ms1cdeBkBMpa4t+nIISQxLBsDjW
	 E77faRkMZTs5TcaoA2Npt5BGtEkaHt/1lPy9mA2NYcgrFg7daz4K8kupkNgtgbb8d2kuQ
	 Sh4IVuQPrm/JZlKpu9g9pYJr+1Zfvac0IDDu41RnD7BhklI5ig5VCtw+BVsCuTO8uPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rb1JZyvJ4kT2VxMsrD86hQIv7l33rtqQYGQxsr6jmHU=;
	b=pvGOB/aXzNOD3QJWcKSDcJzSqvgOd7mNo+cxbP1RWxnXoOQv3ReQ7ZPdFQvpSMw54My0
	 icQ3pVUaRsULzm0txG7YKy9G+SBXnthVDf1TFsj2ofwjxVYV6XXZq3DsPYsEHHmLp3wRb
	 CFK9N8oWPy9pQJEhzY0CbehdZIGmCEqaHF6+5JWiA2jX2bLTe4w2oqMlu4WvXsC4eVbfF
	 2Zfo1i+r7AdHWkQknBNaLMJXZEVbjRBtvOpKK8QlTIiFkQYRzIxIipTsimtrDVLuJh6L8
	 5vQxhpHq2Au+q6GiQDTOmKrQwz3CxZKg504es5rUvOQcLbQpBFX8XKcnZG3w99m/nhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy44QzZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C25606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy44QzZs
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1388416a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 06:33:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796394813; cv=none;
        d=google.com; s=arc-20260327;
        b=XYL9YpHm5rSku92Xg/wQSXZjwqyTChjbdJ6XajvsxHNhwEfbTnS8tNU2ldcj6plTZJ
         WJ46CjrX0iBnJWx3nRUPswW1E1RhBgHA4nHd+0cVlJp2iI2d65pd5LI5W+nbOFsZzym/
         xnPTQbpifQeX5vKCt7CHQ9R1QBSnllwRYZLr2NEfEYRrnyVuKrRCRXMhnM1YZ2c+aw6P
         JqnIZ2laBTgtn/xNDYc/q8/vMX/vjZeePco3fliS2JKPjvQ7E7UIJsbO229VNvYv2zUs
         V0btwmIJtck2pcR2l3nlYL9l0Phc+9DXakpy2YiLteTiOJ8lb8DHhHxpEh+EcMQT1gnl
         XKdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rb1JZyvJ4kT2VxMsrD86hQIv7l33rtqQYGQxsr6jmHU=;
        fh=wABbq7riHSVit0m+kbzm+pNPU/r6RK5h3wO67StNYnI=;
        b=eC/O2CAZ4s1rbz6vv4jZ9TMvuPjoejR1HokpYeIzBWAUX4JAiTDI0WXqc0nClnFVIO
         0Io6k0eSQ3pQYmQXXiEvacOkI/HxEpYkQ4aSat7vhULZQgP1jcmVWs+OAgIIg07lfveA
         w6w90eUEoRnZNnkLW322g/7jAnzeabCR3n29bYIZBd+xL4Bg6FPlzuHRzDaC/t/eu15a
         uANZ0jhTZR+BdyC54Jk8d0VEgb9ChYh9wcPKi0+ZnslBlK9WxzyjEzZCqMnsL8a4hb4k
         2BCnm+R5FPtF4mPTUQwmLQppDtrJ7sPEwgfzB+I691UisbgU+zuMN8ZW2AyA0B0d7JIa
         kJfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394813; x=1796999613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rb1JZyvJ4kT2VxMsrD86hQIv7l33rtqQYGQxsr6jmHU=;
        b=Wy44QzZsixVa0QkKHV3afMlKOSNKKPVA5ofrsl9XCjwqUFkFAh4qW4e+iB1q87hqEk
         cbL2ggyklM8+RoPHdk5ygSnfOx+jgsHjci6RIxADaOjPd+e9H3PAYMNrvYhNTDLIJH74
         2MSL5tlQeoQZpPbMn1JyBV1kPeHHIKlToAG30oZi0oKPYEuTsLmeYCp7P1q22MU9yFen
         qpPExXVkgGqJlRoPvkC/jhSAT/DT+1vlYPh8r4hP+GbOAXp0LZwaJOQuOdk60J465G1F
         QFuMwmWm6HiSC6+IhMMLZBHo/acEuv4XE+5NwyUay02zNH0EgoGXTgTlzK+NQhZRekVp
         LWWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394813; x=1796999613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rb1JZyvJ4kT2VxMsrD86hQIv7l33rtqQYGQxsr6jmHU=;
        b=I2v/MI3b/d76TJu2gCPmwWux4I52C9jvVamjmkAywWIMT+csGHvbcAin0Emnd733rX
         uwVu3G+t0K5aDp2IyCCnvsRdqoiKVJe9cZ68UytULb+U542Rpl9EoEIHl4tpklBLryXI
         vFXEkiB+e0N4ZrpwnTTHq2hei1u6o4/C36yW6nL6oPpccKJbMrF8cYgp/P3a+I2ejiPA
         i1vMuLzvxcFNLm8oKwcD7Uxrs0bSyALkkCUALV7wcT5aQUVcskSMGuTQqxWeSGfKUBBt
         yi17POu0YuWM3tg8/V/0IuPWH+OoUKGx+iqfTqc1x/v9BFoy3BcxsN0IC0AWf2XbJuTl
         OTkQ==
X-Forwarded-Encrypted: i=1; AL+hErGMZpsFTVRuSZgXSSygYcOKixV4AVfi5V76kb3bVgxdhScWv8kgB6fn/kslTB8lSFjZ6T6AWs0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KeM52COgrzsqGWcoDUD/yeJdOf7fW/f6/gx5/+Bi1TUS0cYsw
	gHJEyjuqh2X8mBM1m0OAYzWTux0J6vyJapeKs1gqpRmI6vj6fw42ALP9Im00fLlyzrpsh0Xr3t5
	GzFL3mCMcEstYHvqZehv+U6ZU0ey40Jw=
X-Gm-Gg: AZFdTZdqC4FlUJrwJXkWap7gVIMqi//ehBrI73BGiFLTjrm90jHXi8eA65G4wMIrt0E
	CiFA9blfo+sdvn1S6KA/QAg/v/bYG+b+63MUAvqY7ckWv5uOu2R4SFcWa194szr/VsESFEsBzTZ
	2CKtQjkS+K2cevapYQ+r/JEeMsdEaVaQOvAheoZtsm1ZoGeua/FJUca4BsrxotvdTJczpufKYzh
	2sbzwFPqU0wdBhJFP9t6Yytu5DtGn4Bkat4yLRe4BDJaUFLP+00snDgGqPXwQ1eJFtnyvP5QWfo
	T4oafyJE4UVZZX35fjBMV7BrgAXTmVxKpp7/Ejk8pmnkLK25HUc8vPbDESBqr7NKWzQBcKJ/bPa
	vhg05eujOt0TIHLEK2EUIfBHaipMBL4RGUeiSwb8=
X-Received: by 2002:a05:6402:4506:b0:6bc:58bd:2e40 with SMTP id
 4fb4d7f45d1cf-6bcc1c156fcmr1340769a12.9.1796394812916; Fri, 04 Dec 2026
 06:33:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203063745.75353-2-juanagusnicco@gmail.com> <179636888470.3146.9085451232838721319@kernel.org>
In-Reply-To: <179636888470.3146.9085451232838721319@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Fri, 4 Dec 2026 09:33:21 -0500
X-Gm-Features: Aa3M54pqBm0e1TcuOO1oJPbPFmpLCNyZFrKmdVEzGKJHHUBTTMWFPtBOBAkeTbA
Message-ID: <CACQ4AcgrnT2w1XTLvuOf=fs=Aah=VaSeq9EvgxMKJiCcm7obig@mail.gmail.com>
Subject: Re: [PATCH net 1/2] macvlan: drop the conntrack entry of source-mode
 clones to fix a double free
To: netdev-bot+sashiko@kernel.org
Cc: sd@queasysnail.net, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, kyuwon.cho@skku.edu, cratiu@nvidia.com, 
	haseebulhaq55@gmail.com, paulb@mellanox.com, marcelo.leitner@gmail.com, 
	yossiku@mellanox.com, jiri@resnulli.us
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [High] The fix is incomplete.

As the cover letter says, there is a patch for that bug pending review.

> - [Low] macvlan: Fixes tag cites act_ct instead of macvlan source-mode
>  commit

I will take a look into this and respin with a changed tag if the route is =
real.

On Fri, Dec 4, 2026 at 2:21=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Low] macvlan: Fixes tag cites act_ct instead of macvlan source-mode
>   commit
>
> --
>
> macvlan: drop the conntrack entry of source-mode clones to fix a double f=
ree
>
> This patch calls nf_reset_ct() on the clone that
> macvlan_forward_source_one() creates. The clone handed to a source-mode
> macvlan device then no longer shares the original skb's unconfirmed
> conntrack entry. Without this, the original and the clone can both run
> nf_ct_ext_add() on the same entry from different CPUs and double free
> ct->ext.
>
> > diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
> > index 4f8416bb5169b..7fb584621fa06 100644
> > --- a/drivers/net/macvlan.c
> > +++ b/drivers/net/macvlan.c
> > @@ -422,6 +422,7 @@ static void macvlan_forward_source_one(struct sk_bu=
ff *skb,
> >               return;
> >
> >       len =3D nskb->len + ETH_HLEN;
> > +     nf_reset_ct(nskb);
> >       nskb->dev =3D dev;
> >
> >       if (ether_addr_equal_64bits(eth_hdr(skb)->h_dest, dev->dev_addr))
>
> [Severity: Low]
> Is b57dc7c13ea9 the right commit for the Fixes tag?
>
> That commit introduced net/sched/act_ct.c and did not touch
> drivers/net/macvlan.c. The clone that this patch resets is created in
> macvlan_forward_source_one(). That function came in with 79cf79abce71
> ("macvlan: add source mode"), and it has never dropped the clone's
> _nfct.
>
> The bridge path below does not depend on act_ct at all. Take a
> source-mode macvlan stacked on a bridge with br_netfilter enabled.
> Conntrack is attached at the bridge's prerouting hook. For a unicast
> PACKET_HOST frame, br_nf_local_in() then returns early:
>
> net/bridge/br_netfilter_hooks.c:br_nf_local_in() {
>         ...
>         if (!nfct || skb->pkt_type =3D=3D PACKET_HOST)
>                 return NF_ACCEPT;
>         ...
> }
>
> br_netif_receive_skb() then hands the skb to netif_receive_skb() on
> the bridge device. The unconfirmed _nfct is still attached, and the
> bridge device's rx_handler is macvlan_handle_frame(). From there,
> macvlan_forward_source_one() clones it just as in the act_ct case.
> The original and the clone then share the same unconfirmed nf_conn,
> with no tc involved.
>
> Stable tooling uses the Fixes tag to decide which trees get the
> backport. Pointing it at act_ct suggests the problem only exists
> once act_ct is present, and that does not seem to be the case.
> Should this be Fixes: 79cf79abce71 ("macvlan: add source mode")
> instead?
>
> [Severity: High]
> Can the broadcast/multicast RX path in this driver still hit the same
> double free?
>
> In macvlan_handle_frame(), a broadcast or multicast frame is cloned, and
> then the original keeps going up the lower device:
>
> drivers/net/macvlan.c:macvlan_handle_frame() {
>     ...
>         hash =3D mc_hash(NULL, eth->h_dest);
>         if (test_bit(hash, port->bc_filter))
>                 macvlan_broadcast_enqueue(port, src, skb);
>         else if (test_bit(hash, port->mc_filter))
>                 macvlan_multicast_rx(port, src, skb);
>
>         return RX_HANDLER_PASS;
>     ...
> }
>
> The broadcast address is always set in port->bc_filter (see
> macvlan_compute_filter()). macvlan_broadcast_enqueue() uses skb_clone(),
> and skb_clone() keeps _nfct.
>
> macvlan_process_broadcast() then handles the clone on the unbound
> system_dfl_wq. That worker can run on another CPU even without RPS.
>
> macvlan_process_broadcast()->macvlan_multicast_rx()->macvlan_broadcast()
> then clones once for each matching vlan:
>
> drivers/net/macvlan.c:macvlan_broadcast() {
>     ...
>                 nskb =3D skb_clone(skb, GFP_ATOMIC);
>                 if (likely(nskb))
>                         err =3D macvlan_broadcast_one(nskb, vlan, eth,
>                                         mode =3D=3D MACVLAN_MODE_BRIDGE) =
?:
>                               netif_rx(nskb);
>     ...
> }
>
> On RX, mode is a mask such as MACVLAN_MODE_VEPA | MACVLAN_MODE_BRIDGE.
> That makes local false, so macvlan_broadcast_one() never calls
> __dev_forward_skb():
>
> drivers/net/macvlan.c:macvlan_broadcast_one() {
>         ...
>         if (local)
>                 return __dev_forward_skb(dev, skb);
>
>         skb->dev =3D dev;
>         ...
> }
>
> Each clone therefore reaches netif_rx() still pointing at the shared
> unconfirmed nf_conn.
>
> In prerouting, the original on the lower device and the clones on the
> macvlan devices can then call nf_ct_ext_add() on the same ct at the same
> time. One way in is nft "ct expectation" -> nf_ct_helper_ext_add(), which
> only requires !nf_ct_is_confirmed(ct). Both paths end up here:
>
> net/netfilter/nf_conntrack_extend.c:nf_ct_ext_add() {
>     ...
>         new =3D krealloc(ct->ext, alloc, gfp);
>     ...
> }
>
> No lock is held there. This is the double free the commit message
> describes, reached with broadcast traffic instead of source mode.
>
> The commit message names __dev_forward_skb() as the model for this fix.
> However, only the local (TX bridge) branch of macvlan_broadcast_one() use=
s
> it.
>
> The later patch in this series, "macsec: drop the conntrack entry of
> delivered clones to fix a double free", only touches drivers/net/macsec.c=
.
> The macvlan broadcast path is therefore still unfixed at the end of the
> series.
>
> Could nf_reset_ct() also be called at one of these points?
>
>   - on the clone in macvlan_broadcast_enqueue()
>   - on each clone in macvlan_broadcast()
>   - in macvlan_broadcast_one() when !local
>
> These clones also carry a conntrack entry owned by the lower device's
> netns into macvlan devices that may be in another netns.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261203063745.75353-1-juanagusnicco%40gmail.com
