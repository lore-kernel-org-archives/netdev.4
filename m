Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055094;
	b=FoRfZ+fTUnY4/WWaFBffrLpdTr5rpUwZRb5yBuHNoY5/hol6htZS7kBBgHJPPypqk1xy
	 pFZo9Y22RmOMXvhq8VbxMmJkwSR1laXT2xPcDICPBdAcLHe7f+1dnYFG4Y3zsIbN2CUwg
	 5bckCQiPjmk3yZdyRUt5X08fnwQuBkbYl6DdQIblt56anPSWMw2KCMoDVzn2kT5uNuEDH
	 TRUVWAy8lWmm/mDVeAYmrbnVJ8cFXgMn+8MFYtK4WF4+bfGW8GRboyVmTXtkDM0QiBuqB
	 BbBhQs2uLGTlS73HYX7Utw3lLaekCkdAk4blF6WpwAuJtjm0M6o0/S7urU2ZhlYO3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055094;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jmUIupu12CVw1NSZVyPPguFG+1EGBA5XJdcUs+61Swo=;
	b=Gl2ToGEuBE5WIJzL9DS2qoCV8exPE0Muix0DMsJL3AL85etsXt+dCUJwAvqelJjUD3Jg
	 oQyAlod6x3ILqsLNuLdBHWyVTW3UmbVfJaL0CJvA8rPXi+ZrxMvhc0KZTCqRae6L7YcID
	 aTgpsSERnVLrbblTFXu2xrMP/i1dZ/hnBSbGqPkan1dIBP1hYxiZhFDNtwcD6R52zyN+g
	 fp2g1hQa62EEQuSKTK3y5LuMUDWZdpiQZVzmy25cQ3fmvytFmxK60M4P/ALa/G5k1tTvC
	 o/2E1+IkZ5GpZR+aH0jd+bMPLhhQp6/f4qkmT6JHNzWlavs85c7PxxfhWhTE0rL/G/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gfqQlpft;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4B2606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gfqQlpft
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797055090; x=1797314290;
	bh=jmUIupu12CVw1NSZVyPPguFG+1EGBA5XJdcUs+61Swo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gfqQlpftKWwYqriWYNUG9sVBH28qqwuix/2lEVQ6s6uSOdbUcxeuJeMuowiOFJt8b
	 l3rEj0mn7syPjNKfAZ945n6PFwC4K2DLkqwUsQlxNCCylXW+7epM4p0Ugn4y/QEGtN
	 SJIq620aFjm9de4bU5VqRpVfcIBM/6V3EzL4vEPA/92zmdgwHw/NqkiQuV7BjSuqOn
	 TZFy2CvpIDaZdTeIvbezjDUcqaiEOMF3sDdCLmldghhEJHP5czzFT5e9YVTTfY1B/A
	 KHyXM5KofM4V8RPtWWN+DBDz8n4QsAPXXqnGWgshCNEEhO6xcWm0zfVpwg6z8BsbYX
	 lqIJEB9comRLw==
Date: Fri, 11 Dec 2026 21:47:45 +0000
To: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Juergen Gross <jgross@suse.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and snapshot per-SKB RX headroom
Message-ID: <179702565712.2219494.5777281738138446436@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: e9c99771905da67d688b14c755fd9758605660b0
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

In xen-netback, read_xenbus_vif_flags() accepts an arbitrary frontend
xdp-headroom value without an upper bound, and xenvif_rx_skb() / rx.c
re-reads vif->xdp_headroom across slot estimation and RX copy.

Reject out-of-range frontend xdp-headroom values and snapshot the
per-SKB headroom in struct xenvif_rx_cb so slot accounting and RX
copy always use the same value.

---
Sent as an anonymous RFC without a Signed-off-by line (this account
contributes anonymously; a maintainer is welcome to adopt and sign off
on the change under their own name). Prepared with AI assistance.
Rebased on Linux 7.3.7 + XSA-546 and compile-tested with
make M=3Ddrivers/net/xen-netback/ KCFLAGS=3D-Werror xen-netback.o.
 drivers/net/xen-netback/common.h |  1 +
 drivers/net/xen-netback/rx.c     | 28 ++++++++++++++++++++++++----
 drivers/net/xen-netback/xenbus.c | 20 ++++++++++++++++----
 3 files changed, 41 insertions(+), 8 deletions(-)

diff --git a/drivers/net/xen-netback/common.h b/drivers/net/xen-netback/com=
mon.h
index e33b938..fc7b52d 100644
--- a/drivers/net/xen-netback/common.h
+++ b/drivers/net/xen-netback/common.h
@@ -333,6 +333,7 @@ struct xenvif {
 struct xenvif_rx_cb {
 =09unsigned long expires;
 =09int meta_slots_used;
+=09u16 xdp_headroom;
 };
=20
 #define XENVIF_RX_CB(skb) ((struct xenvif_rx_cb *)(skb)->cb)
diff --git a/drivers/net/xen-netback/rx.c b/drivers/net/xen-netback/rx.c
index 0ba754e..6735c3c 100644
--- a/drivers/net/xen-netback/rx.c
+++ b/drivers/net/xen-netback/rx.c
@@ -45,9 +45,16 @@ static void xenvif_update_needed_slots(struct xenvif_que=
ue *queue,
 =09unsigned int needed =3D 0;
=20
 =09if (skb) {
-=09=09needed =3D DIV_ROUND_UP(skb->len, XEN_PAGE_SIZE);
+=09=09unsigned int headroom =3D XENVIF_RX_CB(skb)->xdp_headroom;
+
+=09=09if (unlikely(headroom >=3D XEN_PAGE_SIZE))
+=09=09=09headroom =3D 0;
+
+=09=09needed =3D DIV_ROUND_UP(skb->len, XEN_PAGE_SIZE - headroom);
 =09=09if (skb_is_gso(skb))
 =09=09=09needed++;
+=09=09if (headroom)
+=09=09=09needed++;
 =09=09if (skb->sw_hash)
 =09=09=09needed++;
 =09}
@@ -95,6 +102,14 @@ bool xenvif_rx_queue_tail(struct xenvif_queue *queue, s=
truct sk_buff *skb)
 =09=09netif_tx_stop_queue(netdev_get_tx_queue(dev, queue->id));
 =09=09ret =3D false;
 =09} else {
+=09=09u16 headroom =3D READ_ONCE(queue->vif->xdp_headroom);
+
+=09=09BUILD_BUG_ON(sizeof(struct xenvif_rx_cb) >
+=09=09=09     sizeof_field(struct sk_buff, cb));
+=09=09if (unlikely(headroom >=3D XEN_PAGE_SIZE))
+=09=09=09headroom =3D 0;
+=09=09XENVIF_RX_CB(skb)->xdp_headroom =3D headroom;
+
 =09=09if (skb_queue_empty(&queue->rx_queue))
 =09=09=09xenvif_update_needed_slots(queue, skb);
=20
@@ -247,6 +262,7 @@ struct xenvif_pkt_state {
 =09struct xen_netif_extra_info extras[XEN_NETIF_EXTRA_TYPE_MAX - 1];
 =09unsigned int extra_count;
 =09unsigned int slot;
+=09u16 xdp_headroom;
 };
=20
 static void xenvif_rx_next_skb(struct xenvif_queue *queue,
@@ -284,13 +300,17 @@ static void xenvif_rx_next_skb(struct xenvif_queue *q=
ueue,
 =09=09pkt->extra_count++;
 =09}
=20
-=09if (queue->vif->xdp_headroom) {
+=09pkt->xdp_headroom =3D XENVIF_RX_CB(skb)->xdp_headroom;
+=09if (unlikely(pkt->xdp_headroom >=3D XEN_PAGE_SIZE))
+=09=09pkt->xdp_headroom =3D 0;
+
+=09if (pkt->xdp_headroom) {
 =09=09struct xen_netif_extra_info *extra;
=20
 =09=09extra =3D &pkt->extras[XEN_NETIF_EXTRA_TYPE_XDP - 1];
=20
 =09=09memset(extra, 0, sizeof(struct xen_netif_extra_info));
-=09=09extra->u.xdp.headroom =3D queue->vif->xdp_headroom;
+=09=09extra->u.xdp.headroom =3D pkt->xdp_headroom;
 =09=09extra->type =3D XEN_NETIF_EXTRA_TYPE_XDP;
 =09=09extra->flags =3D 0;
=20
@@ -395,7 +415,7 @@ static void xenvif_rx_data_slot(struct xenvif_queue *qu=
eue,
 =09=09=09=09struct xen_netif_rx_request *req,
 =09=09=09=09struct xen_netif_rx_response *rsp)
 {
-=09unsigned int offset =3D queue->vif->xdp_headroom;
+=09unsigned int offset =3D pkt->xdp_headroom;
 =09unsigned int flags;
=20
 =09do {
diff --git a/drivers/net/xen-netback/xenbus.c b/drivers/net/xen-netback/xen=
bus.c
index 74c2745..40f8a79 100644
--- a/drivers/net/xen-netback/xenbus.c
+++ b/drivers/net/xen-netback/xenbus.c
@@ -395,6 +395,8 @@ static void set_backend_state(struct backend_info *be,
 =09}
 }
=20
+#define XEN_NETBK_MAX_XDP_HEADROOM=09(XEN_PAGE_SIZE / 2)
+
 static void read_xenbus_frontend_xdp(struct backend_info *be,
 =09=09=09=09      struct xenbus_device *dev)
 {
@@ -402,15 +404,25 @@ static void read_xenbus_frontend_xdp(struct backend_i=
nfo *be,
 =09u16 headroom;
 =09int err;
=20
+=09if (!provides_xdp_headroom) {
+=09=09WRITE_ONCE(vif->xdp_headroom, 0);
+=09=09return;
+=09}
+
 =09err =3D xenbus_scanf(XBT_NIL, dev->otherend,
 =09=09=09   "xdp-headroom", "%hu", &headroom);
 =09if (err !=3D 1) {
-=09=09vif->xdp_headroom =3D 0;
+=09=09WRITE_ONCE(vif->xdp_headroom, 0);
+=09=09return;
+=09}
+=09if (headroom > XEN_NETBK_MAX_XDP_HEADROOM) {
+=09=09xenbus_dev_error(dev, -EINVAL,
+=09=09=09=09 "invalid xdp-headroom %u (max %lu)",
+=09=09=09=09 headroom, XEN_NETBK_MAX_XDP_HEADROOM);
+=09=09WRITE_ONCE(vif->xdp_headroom, 0);
 =09=09return;
 =09}
-=09if (headroom > XEN_NETIF_MAX_XDP_HEADROOM)
-=09=09headroom =3D XEN_NETIF_MAX_XDP_HEADROOM;
-=09vif->xdp_headroom =3D headroom;
+=09WRITE_ONCE(vif->xdp_headroom, headroom);
 }
=20
 /*
--=20
2.43.0


