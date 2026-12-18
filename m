Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624410;
	b=Fd5vB/QTQqkTyJNjem37ZBn3Qd6kLDNcTHgqS8+ptuJOOhqWn+ZHFlVg6xMFsBeVJhXz
	 AB2CuCOoMResPi5F6Huamzt/DpoV4gkC7g8JPTaPKDXEyQKBl9usX6yVK1+3xIEuJgzHz
	 5CXeKda33SZO/vD0Qn0RG09O3M5A3arLOeZMueq7eB8MIjSG0XG39CN51t0kZ7MCqvec8
	 qcZWyr2pATyW3jHHpSMIPgQOPcBtUKLPS820WGJ85vugLqk+WRAhG0Rc75z1tJN7huNSc
	 HvhG96D74ic1AXMwz6O5oC38rsbAb4H/UbmX8hbpuWyfuhzFXjt1+sBNjpwMboWSxHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fZuHSqvLKi+XOeDXoU8DzdzPeFjAuohlc891Bx0RmnA=;
	b=AiQ6oTehx1l68c2v/q4kDuU77eSMJ2lQPLZhxvspP8bR4L18KQaskjIMa9aiyrTHWyZd
	 6FUY2COssNZag3bMhuF3DJ158OAYekxvUsja8O7Obw+3+6Kdf/8WpcmKUk8CFtcW/KwIy
	 ZzATcSxjqzgS8qMEr5Km9G5cKhPSBJeGlDOS35o5h3suCugg6zeNqa5nV0KE/SGco6w0s
	 pVNRivwX8kynyyCexrIp/XDBvB/rc9ggtHLnUGI23Oal4NouV7JcVAyq+EkwXrywAkCLo
	 cq1ttnrxaKQh9Teh3kB9j8qusgfkSxQ3Lt3DLOoxTqWTmILkdWFtyZ/B4YMJlhObglg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sCMEKLhI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44CA606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sCMEKLhI
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1140710b3a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:06:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797624409; cv=none;
        d=google.com; s=arc-20260327;
        b=Ec5eHBND64eBIfhOLuVC1jI2HIFgmD5xsjOnX3hoqdb9qIN/VzORh14lATSp9Jbsd4
         ++9xfNRO+rGXKbhW146bFeAIjVSAfg/cTHAxhh3lqVQS8b1zBFarRDiXq7UN7Ym6411d
         6iTt/UeZfhDB+QeUrFikPyQZNByZbQTSwm4YXpzULPZz6qSIuGYdbsNkiYuPztqENPL4
         uc0zLMdMDtChfnPFNQWItHaNyex96ouFVyJ8VZSJdDaW1szqW8M4DmvfMbSXRwG4r+SP
         FPr28xQ817CI/Uq5CurA58IF0DfYrS6o8XEaiTUmUaP+hv4TeC2CMmhUwNqw0Xaeno4k
         R0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fZuHSqvLKi+XOeDXoU8DzdzPeFjAuohlc891Bx0RmnA=;
        fh=/xfESyhgdXXk8qwgnWG+KemgiBxVfCk3l2YaUtttEQQ=;
        b=JQ/CEZEN9Kqps8SVJOr1sgPYQYzs4nMHAM4ob5QbyJSvynZbhN3ImtL28ewZfWP7gy
         If+zWTi4S75E/zfNoFBpuwevUAaIhgIC7u/N1pF83AmJF8nYfYLTEHyKgXldQAB/91yz
         mWfnzWOt0Eb/T+DpEtLgIo1DWruwx2YJUmE47iTl1GWMmLVjFfeGXeFIz9YxgRysj666
         Yo/6zyEzECnKSnUdGfyBx3oGNhH22ISyYHC0YRTXshDStaVoIbrZ3Tgs/wrHeB+DQV16
         wCojpoIiZjPXvge4sR8qSM1PFoUDMDEgn+X/Rup8n09WI5zRenTQrcNYglY9nzF08Aav
         g1wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797624409; x=1798229209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fZuHSqvLKi+XOeDXoU8DzdzPeFjAuohlc891Bx0RmnA=;
        b=sCMEKLhIFD/2d9ROYbwKjpLRAxeMVZqdsKs24TJDhx69d5u7R2Rt3cx8j9z6ORSKyI
         i0buxbBxENTmnYDvH88iTl0qL1k25sqlfSRnJiYc+7VehD2lkIm3Z1QliZwL+Mw5faKr
         30PH/Qc2A6v7EkkpNtHaYVODb7KMOiZWrwKK8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624409; x=1798229209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZuHSqvLKi+XOeDXoU8DzdzPeFjAuohlc891Bx0RmnA=;
        b=q6seHxG4iIM4ns4miMI38mvWiDoE5Y/xvHq7eGl2gnLVPnSu+uDJnwzmDMAStHTU9P
         XHOjWPrHBcc2i7WBUdKIm5o3cyboi4p0B/a8mDSBa5O836QX9VGCZIGckBZ7nrULr1Hp
         QEdgucwiv6lROnhhe9HDWdE3ylukDRkg6EuobPAAiYA0jwKQ4t/VdnriPLJCqVZYGp5O
         FLgYr8AldydBVFyV0ktRsteog0XNHyV+85YySgO2C7yMNGfVj4hPK63diS3QquCT3VtQ
         mfg6ZZ9kPDOZTJk5Q5/LeEimXGV6pPDs/7eOK62haB9x2FFqrtdOkbd/SYdQr6LZTEO+
         Zo3w==
X-Forwarded-Encrypted: i=1; AL+hErELCytwFZrTZnK/i4kLlgM2neoyJryYiOcBv9PghVUphFDuNfEX/2Jf4t/hJBz2ZRYC/ATN/m0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgqgDKdt2YHCSsFzw2iA2hlc+ZJ2lfuYGUsX7GoyPdGI5TLkAK
	TFd2D+GvkwNglKYw3YOsdXA6hOzduUCBAx75GIvrMYCgDq/SYfhRTLFHytbMc+ZoYhvza/y3UL8
	U+Mu5VTAbkHO0+fg8JqLqWaCWz3HDTwKgMRMfzOtQ
X-Gm-Gg: AZFdTZf6d0Bx2/wlZXLUUmCryk0hXgCLYYvWcaPTReSSp8nsOaj6BXYXbUkXC49fHSJ
	+B0YDdFr9I6SLueAu8sO6/RANeZfygwYM+ZlSQfuVsbswUnGGdBaWKeyninsNL78inFEmlZlfRj
	fsXn4oYHnoNRRv6Tl9MgxZAqGoFfTHNh5u4J+Hr3y6/tAld0Jc1wWrcR8oQSyHkIW819cb6GCj+
	nyQtNzVIOkYLaCz32el09B/ky9NASdlZrVynVbf4Jg5kc2c6SWkavzlAm92LmRIoPHweXy6iwOq
	0lgNAW4B0qWQ4qeBfentDc0tiwLLh5b7QoKlxUbpRoSIdLbi/TDPFIyx21ZOrKs01/hX027hG7r
	eJ4aXNCwHxOF8PD6IALQGk54SnkanqzB2vq8QoQTj4LLZzeBkABMCOm5b/stJlRlA8odIuFKOYv
	THxW6S/kE53pWpXlYQ3hEEWOrAd8NW1FYjW3IIuuCjeQq/wSt4yEjTU6JeGvEt3kzTxsiRl0Xgv
	XQ7skJP0bDLUZF+1SBB55BjqLiK
X-Received: by 2002:a05:6a00:a12:b0:8e2:1c28:59b4 with SMTP id
 d2e1a72fcca58-8f21061bd01mr5445285b3a.28.1797624409001; Fri, 18 Dec 2026
 12:06:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218102225.148646-1-z2ad0nam@gmail.com>
In-Reply-To: <20261218102225.148646-1-z2ad0nam@gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 18 Dec 2026 15:06:34 -0500
X-Gm-Features: Aa3M54pxXIkhy_jQp6TtyhSfzWYx-5TFpdd6jvJXyjM1HdPXx1imGoBqiDIkkyU
Message-ID: <CAM0EoM=BachVqO8M+Fk3Y4QW_BCs1rhhpDvz9=4HE=VpD7a+kQ@mail.gmail.com>
Subject: Re: [PATCH net v2 0/3] net/sched, openvswitch: fix skb state after
 conntrack defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Aaron Conole <aconole@ovn.org>, 
	Eelco Chaudron <echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>, netdev@vger.kernel.org, 
	dev@openvswitch.org, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>, Aaron Conole <aconole@redhat.com>, 
	Eelco Chaudron <echaudro@redhat.com>, Yossi Kuperman <yossiku@nvidia.com>, paulb@nvidia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:22=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> act_ct, the openvswitch conntrack action and the netfilter defrag hook
> share one IPv4/IPv6 defragmentation queue per zone
> (IP_DEFRAG_CONNTRACK_IN + zone). The skb that completes a datagram is
> turned into the head of that queue, so it comes back carrying the state
> of the first fragment: its tc_at_ingress flag, its head and headroom,
> and its link-layer header. Both actions continue as if it were still
> the skb they pulled.
>
> Patch 1 is v1 unchanged: act_ct restores tc_at_ingress. Without it, a
> mirred redirect in a filter of the egress device's root qdisc gives the
> skb away and the qdisc enqueues the freed skb.
>
> Patch 2 makes act_ct push back the link-layer header the reassembled
> skb has rather than the length it pulled, and drop the packet if it
> pulled one and the reassembled skb has none.
>
> Patch 3 does the same for ovs_ct_execute(), dropping the packet with a
> new drop reason when the reassembled skb and the flow key disagree on
> whether there is an Ethernet header.
>
> Patches 2 and 3 are based on the patches Jamal posted in the v1
> thread. Changes to them: act_ct recomputes the offset only when it
> pulled a link-layer header, instead of on every egress run, so that an
> Ethernet first fragment completed on the egress of a device without a
> link-layer header (tun) does not go out with the Ethernet header in
> front; this also makes the saved `ingress` flag unnecessary. act_ct
> now drops, instead of pushing nothing, when the reassembled skb has no
> link-layer header. The openvswitch patch checks
> skb_mac_header_was_set() like the act_ct one.
>

Hi Sanghyun,

I tested v2 on a KASAN build at net f35ff5412227 (contains your
210f0db78707 base). Your reproducer is clean with patch 1 alone (bug,
bug6, ctl, ctl6), and the full series also clears the act_ct and OVS
geometry reproducers.
Patches 2 and 3 look good; the tun-egress condition and the OVS
mac-header guard/mismatch drop are right.

Looks like you will need to send a new revision. Two things (consider
them but wait for sashiko who will find others):

- Patch 1 still leaves nf_skip_egress from the first fragment.
skb_morph() copies both tc_at_ingress and nf_skip_egress. A completion
in a qdisc qevent (e.g. red_enqueue) ends with nf_skip_egress=3D1 and
tc_at_ingress=3D0, so skb_at_tc_egress() becomes true and a following
act_skbedit queue_mapping latches the per-CPU skip_txqueue; the
reverse ordering clears nf_skip_egress inside sch_handle_egress().
Please save/restore skb->nf_skip_egress alongside tc_at_ingress in
tcf_ct_handle_fragments().

- Patch 3 has the same flag copy in ovs_ct_execute(). A first fragment
queued by act_ct leaves nf_skip_egress=3D1 on the reassembled OVS skb,
so output via dev_queue_xmit() skips nf_hook_egress(). Save/restore
the flags around ovs_ct_handle_fragments() there too.

Also please add Suggested-by: Ilya Maximets on the OVS patch (as
discussed) and mention the push_mpls before-head write in its
changelog

cheers,
jamal
