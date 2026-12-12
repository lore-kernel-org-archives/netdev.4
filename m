Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109981;
	b=ej9mexqCIOBS2aQKeWBbLL+XiNtcClNJFbHq4nahEjelfRMGOUQs2YQ5DPxNhxCE3WCx
	 8px9k1xOnMnWEogfXOVYO5RjOz1sR8jNuwGuqCL101hWOtwTnKPrYqLZuEVwTeQfJoLUy
	 yTk7UhWQYEPgop4u0+NK4VUyGUSg3fWRf8q9cx2gvEm6Yvr1vScnMdX2E3gUGAi7M9iPD
	 Vm6z/Cj33+C2jjYbgKjtskDFdbyX+DpMD6YgS2tglc1AXSB1SmIjuFsR321HCO6Z+Ld8F
	 Y1mjzoYQ5ltEjrMJmvuIfWsS5xWAJtU+eZWOnFORwH6Sb2/kHwR42qV9fM10cUEsuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109981;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eUkCHzqeVnkcyhncqQ3x3Hl4l8ot7QLSXGl9Inn6PAg=;
	b=rGWJpq8IjkydVFEPV51tTKc5BdSB3RKEvV5tSceKDrMZLE+2BRVM8hx+bM7+6LUAtc7G
	 5qBc4g9TkX5V3j4B5n/jGtTBe5j2Oo3V2BnaRF9hhryXSROM72GaI+KJ3jwy+uKFB20k1
	 lJUAPD1/6y/idYqiotrGJQozHIUL8UTy6S4r8mhfs3RRo0GhqzEUAAyKXUDNJb2t/8rsB
	 4zgfxKkSfMEKl0xbWNP9wjOftMwhA1xIM4Qjw4m/QkyUakLYzEBnltALrHdLEQpk8fDLE
	 IVKwybw1nNLDQXLZiWOuyF0W7Q3sk/2F5YwxVakAOZcj0EBAqS1Iw6LfPDeCkD8OW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=NkaOQTfo;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72BE606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=NkaOQTfo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797109978; x=1797369178;
	bh=eUkCHzqeVnkcyhncqQ3x3Hl4l8ot7QLSXGl9Inn6PAg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=NkaOQTfoZt/D2RI1gPfrPIzktj6TI/aHTQkhTppktBBu1Hsrd5lRQQb/M747PbHDb
	 fFH/6Jglv8ztSbd4ogA5SpcSAwFrPhcs+Pk24ZFU/oGE68zc/Wujgzr8poq6HyZBQG
	 xSizl6/gBIJtHm0L2qe3NMfuSm3hGSBgz6NafyVybxoUoUlHr+X3VhrL/agfuJ6QUK
	 iYSGKhjUx9mNTahH4Dv5w1rzVXJV6YeXfrrTsBlF9pm9t7NFriCys7eFAIi9ZfvvTU
	 2VDKqcd7SsBW2+pMv5tL4aUUpo6W9mo2/jKAMneHGu5k+9QeXLIGV2aoN1m3GdQ/9u
	 y7b8/vuwuAV7Q==
Date: Sat, 12 Dec 2026 21:12:53 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: security@xenproject.org, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: [RFC PATCH net] xen-netfront: do not read RX responses twice
Message-ID: <179710996930.3733725.12311529091625463099@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 259797993fcfffb3ea5bfabfabe10b632b878b99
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

xennet_get_responses() copies each RX response from the shared ring
and checks that offset + status fits in the granted page. For every
slot after the first, xennet_fill_frags() then copies the response
from the ring again and builds the fragment from that second copy,
which was never checked.

A backend that changes the response between the two reads makes the
frontend build an skb fragment that runs past the end of the granted
RX page.

Record the checked offset and size in the slot's fragment in
xennet_get_responses() and use them in xennet_fill_frags().

Fixes: 8446066bf8c1 ("xen/netfront: read response from backend only once")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

security@xenproject.org is in Cc because a backend domain (such as an
untrusted network VM) can make the frontend kernel build a fragment
past its granted page. The report is public; there is no embargo.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with two PVH guests
on the same kernel: a backend guest running xen-netback and a frontend
guest that uses it as its network VM. A test module in the backend
guest played the compromised backend: right after xen-netback published
a multi-slot RX packet, it rewrote the continuation slot in the shared
ring to offset 4000, status 3000. A read-only kprobe on
gro_receive_skb() in the frontend checked every received fragment for
offset + size > PAGE_SIZE. Load: five rounds of 240 pings of 6000
bytes plus a 100 MiB HTTP download.

  kernel          slots rewritten  fragments checked  past the page
  c7e6e95444f8    11790            21319              27
  + this patch     9084            19994               0

Frontend on c7e6e95444f8:

  nf_rx_probe: OOB hit #1 frag[1/2] off=3D4000 size=3D3000 (off+size=3D7000=
 > PAGE_SIZE=3D4096) skb_len=3D7082 data_len=3D6840

A normal-use run (pings up to 8000 bytes, a 100 MiB download checked
with sha256, both guests restarted, vif unbind/bind) gave the same
results with and without the patch, with no BUG or WARNING lines. The
patched test kernel also carried a xen-netback fix and five Xen driver
fixes in other files. XDP was not enabled. What the kernel does with
the bytes past the page afterwards (a leak back to the backend, or a
write past the page) was not tested. Commands, test modules and
full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/4fe0a3bc3df385=
6fb6c3dc7231a92c7d4e8aef1a/proofs/linux__xen-net__e2e-2026-12-12/xen-netfro=
nt-1/README.md

The patch is against c7e6e95444f8 and applies as is to current net,
net-next and Linus' master.

 drivers/net/xen-netfront.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index b82b3bdb2fb3..9a5984d0493b 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -1100,6 +1100,9 @@ static int xennet_get_responses(struct netfront_queue=
 *queue,
 =09=09}
 =09=09rcu_read_unlock();
=20
+=09=09/* xennet_fill_frags() uses these, not a new copy of the slot */
+=09=09skb_frag_off_set(&skb_shinfo(skb)->frags[0], rx->offset);
+=09=09skb_frag_size_set(&skb_shinfo(skb)->frags[0], rx->status);
 =09=09__skb_queue_tail(list, skb);
=20
 next:
@@ -1169,10 +1172,9 @@ static int xennet_fill_frags(struct netfront_queue *=
queue,
 =09struct sk_buff *nskb;
=20
 =09while ((nskb =3D __skb_dequeue(list))) {
-=09=09struct xen_netif_rx_response rx;
 =09=09skb_frag_t *nfrag =3D &skb_shinfo(nskb)->frags[0];
=20
-=09=09RING_COPY_RESPONSE(&queue->rx, ++cons, &rx);
+=09=09cons++;
=20
 =09=09if (skb_shinfo(skb)->nr_frags =3D=3D MAX_SKB_FRAGS) {
 =09=09=09unsigned int pull_to =3D NETFRONT_SKB_CB(skb)->pull_to;
@@ -1188,8 +1190,8 @@ static int xennet_fill_frags(struct netfront_queue *q=
ueue,
 =09=09}
=20
 =09=09skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
-=09=09=09=09skb_frag_page(nfrag),
-=09=09=09=09rx.offset, rx.status, PAGE_SIZE);
+=09=09=09=09skb_frag_page(nfrag), skb_frag_off(nfrag),
+=09=09=09=09skb_frag_size(nfrag), PAGE_SIZE);
=20
 =09=09skb_shinfo(nskb)->nr_frags =3D 0;
 =09=09kfree_skb(nskb);

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

