Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689197;
	b=ulI8FdStCIvG7xUnXAaEqUuFtPcA2qwtbSBb0j43fMggjctgONRn9MYm1L8HhFRZe/uI
	 tDJqU5xMc3OgQ5DRhdtFOCgNCfd55iNaviKSZCDFq0STN5yE7tV+5naEjYUBnr5uU1Oic
	 A+dFmtH4e2RNGW8kwKMKcaJN8icUXKHiWn4KGf1AYpocIu1hEDTDzGElfGD7bYlMd22Ok
	 xoFaJ+eunUcAuCpXX58GjOSjjxBAxbfU8Fmg/ZYChhuudLj7PH1s9buCYpp1xSoeDpkeZ
	 MMy4MCRG1biAMCTku2IWtIEvwtO6zWflAl5841NLzrjf889B4r8BD6OUy07nyTr+iFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689197;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qxwKq201RvHeojxgyK09LXHKtSfJXPkHyXvgLtvEwgI=;
	b=O0LaZ849xzYo9dFj4fwp/7sYUYDTHvjGoGY+tguYSfYwwP3NL8ooxUJoq0uoYUQfNRta
	 Jb9g8FFnsfKwfwhEIOWxuuVfqkBBOypAGIZJ2r0ea+K1FV4CCV9BHX77IMvhRQQJB3EJF
	 0llHgj/xZgHqWKawfTQAokx9QKpuBI/dnJECf3mc5BbVOZWIN9MJtXLszEn3kTydi4qNu
	 OwZFd2RexYbKMmUVZWQAKshAF9VRF7ypHygNlkUWXIK2odG51FMYdZa+jZa2tOKCYGDCA
	 WXmUzAy5+eFZ7v6QCjZj4bP6ZYiuxARBePwZKvdVaJZR3XmH28aDmzJyDQ1XXVZaWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dY7mwwcJ;
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B423606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B423606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dY7mwwcJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798689194; x=1798948394;
	bh=qxwKq201RvHeojxgyK09LXHKtSfJXPkHyXvgLtvEwgI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dY7mwwcJvswaCauCIVqFFg6IvUmA3mJ/dx2XqJDzXdwUIYW+KatOVExdbmHuKpQN1
	 rVVFYTnksSaKfjO25WkVwFwh0DcsaPvAOJEHe7+u7tQMuxSO2cVbC6nu3coeUyOyou
	 cwT5Aiy1rzCzSZGEKLBo08HUgieYe7RbIlaBpcw0ILCkKhksVuuYfQqTy561nN5ht6
	 d0DAWCX+dJURp5wH8xAzE/TGy3lpZvXDRRYg0pBPVKxfJHOdupVL9NGy1NmxJ4ZE5X
	 BbcFvEFgQC4kG3sBdZziRi3zoryw5wOQ1+evmyZ94IqMHyLUjJEOk3OQFQxDEAMUMs
	 TAiyGcKwgJF0w==
Date: Thu, 31 Dec 2026 03:53:08 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v4 1/3] seg6: reset IP6CB after End.BPF decapsulation
Message-ID: <20261231125250.989844-1-leegun25@proton.me>
In-Reply-To: <20261231125250.989844-0-leegun25@proton.me>
References: <20261231125250.989844-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 351d97ca492f30af72fb780cef7f644d25e3f8ba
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

The End.DT6 action in bpf_lwt_seg6_action() leaves IP6CB(skb)
unchanged after removing the outer IPv6 headers. On local
delivery, ip6_protocol_deliver_rcu() can use the stale nhoff
to read beyond the skb head.

In the multicast case below, the decapsulated packet reaches
ip6_mc_input() through dst_input() in input_action_end_bpf().

KASAN reports on 7.4.0-rc7-g9e74372f2d5d:

  BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu+0x123d/0x1270
  Read of size 1 at addr ffff8880099210a0 by task poc/2069
  Call Trace:
   <IRQ>
   ip6_protocol_deliver_rcu+0x123d/0x1270
   ip6_input_finish+0x1db/0x3b0
   ip6_input+0xd1/0x210
   ip6_mc_input+0x355/0x990
   input_action_end_bpf+0xc63/0xda0
   seg6_local_input_core.isra.0+0xe3/0x1f0
   seg6_local_input+0xc4/0x3c0
   lwtunnel_input+0x258/0x360
   ipv6_rthdr_rcv+0x4a6f/0x5aa0

Commit f967455fb2a5 ("seg6: reset IP6CB after IPv6 decapsulation")
added the IPv6 control block reset to decap_and_validate(), but
the BPF End.DT6 action does not use that function.

Factor out the reset into seg6_reset_ip6cb(), preserving iif
and IP6SKB_L3SLAVE as before.

Record End.DT6 decapsulation in the per-CPU SRH state and reset
IP6CB after the BPF program returns, since bpf_prog_run_save_cb()
can restore the old contents of skb->cb.

Found during LLM-assisted code review. Reproduced on v7.4-rc7
and net/main (8092f60a2062) with KASAN and VRF enabled, without
kernel modifications or fault injection.

The out-of-bounds read was no longer observed after applying
this patch. The end_dt6_ip6cb subtest also passes with this
patch alone.

Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper=
")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 include/net/seg6_local.h |  1 +
 net/core/filter.c        |  1 +
 net/ipv6/seg6_local.c    | 25 +++++++++++++++++--------
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/include/net/seg6_local.h b/include/net/seg6_local.h
index 888c1ce6f52..0431b2797b6 100644
--- a/include/net/seg6_local.h
+++ b/include/net/seg6_local.h
@@ -23,6 +23,7 @@ struct seg6_bpf_srh_state {
 =09struct ipv6_sr_hdr *srh;
 =09u16 hdrlen;
 =09bool valid;
+=09bool reset_ip6cb;
 };
=20
 DECLARE_PER_CPU(struct seg6_bpf_srh_state, seg6_bpf_srh_states);
diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3da..77019262a21 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7133,6 +7133,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb=
,
 =09=09skb_reset_network_header(skb);
 =09=09skb_reset_transport_header(skb);
 =09=09skb->encapsulation =3D 0;
+=09=09srh_state->reset_ip6cb =3D true;
=20
 =09=09bpf_compute_data_pointers(skb);
 =09=09bpf_update_srh_state(skb);
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 3c73ac9a48e..324c22d34c3 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -251,6 +251,18 @@ static struct ipv6_sr_hdr *get_and_validate_srh(struct=
 sk_buff *skb)
 =09return srh;
 }
=20
+static void seg6_reset_ip6cb(struct sk_buff *skb)
+{
+=09bool l3slave =3D ipv6_l3mdev_skb(IP6CB(skb)->flags);
+=09int iif =3D IP6CB(skb)->iif;
+
+=09memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
+=09IP6CB(skb)->iif =3D iif;
+=09IP6CB(skb)->nhoff =3D offsetof(struct ipv6hdr, nexthdr);
+=09if (l3slave)
+=09=09IP6CB(skb)->flags |=3D IP6SKB_L3SLAVE;
+}
+
 static bool decap_and_validate(struct sk_buff *skb, int proto)
 {
 =09struct ipv6_sr_hdr *srh;
@@ -287,14 +299,7 @@ static bool decap_and_validate(struct sk_buff *skb, in=
t proto)
 =09=09if (l3slave)
 =09=09=09IPCB(skb)->flags |=3D IPSKB_L3SLAVE;
 =09} else if (proto =3D=3D IPPROTO_IPV6) {
-=09=09bool l3slave =3D ipv6_l3mdev_skb(IP6CB(skb)->flags);
-=09=09int iif =3D IP6CB(skb)->iif;
-
-=09=09memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
-=09=09IP6CB(skb)->iif =3D iif;
-=09=09IP6CB(skb)->nhoff =3D offsetof(struct ipv6hdr, nexthdr);
-=09=09if (l3slave)
-=09=09=09IP6CB(skb)->flags |=3D IP6SKB_L3SLAVE;
+=09=09seg6_reset_ip6cb(skb);
 =09}
=20
 =09return true;
@@ -1752,6 +1757,7 @@ static int input_action_end_bpf(struct sk_buff *skb,
 =09srh_state->srh =3D srh;
 =09srh_state->hdrlen =3D srh->hdrlen << 3;
 =09srh_state->valid =3D true;
+=09srh_state->reset_ip6cb =3D false;
=20
 =09rcu_read_lock();
 =09bpf_compute_data_pointers(skb);
@@ -1771,6 +1777,9 @@ static int input_action_end_bpf(struct sk_buff *skb,
=20
 =09if (srh_state->srh && !seg6_bpf_has_valid_srh(skb))
 =09=09goto drop;
+=09/* bpf_prog_run_save_cb() can restore stale IP6CB fields. */
+=09if (srh_state->reset_ip6cb)
+=09=09seg6_reset_ip6cb(skb);
 =09local_unlock_nested_bh(&seg6_bpf_srh_states.bh_lock);
=20
 =09/* The program may have changed the packet and seg6_bpf_has_valid_srh()
--=20
2.56.1


