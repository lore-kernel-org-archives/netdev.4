Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055100;
	b=Ql9Cf0xUMl6s6u8cNRmO9VzhtcOOmFdRH8KiRGslVvsZLTMIbjr2QGjGhh0yEmOimQIt
	 eaAkHV7iZW+S5NJ7M3lxhl7EwF+UVxqFX9mEQ4QADgl9oka73eGII/SeGoo7pz22dTMyd
	 ta3L8l4ECABBlCPuXl/L3eqTRu3fpAvfF4ofwliITMm2gt08oajes7KZK0XOEShS8l0P0
	 h+IZDv5wUC/WOo2GKRnQtfeqOubWuktEhm16FYZXQT7WAvHdDPVtEErqbMqrfzFm+iLcC
	 N6V97fXpTqPz+4B7zND0C2O63OlHh8Pj3zK6k0R0tY3jBisybMjGzFpBydFNbDiU8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055100;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+iGNzpwIhUAyyPcuG4LPVkkPton8MrqTlhmR7hj3aoY=;
	b=QIQHrSd6yNZiCdIYYUj6fo0lip2mkEQBbHhn0TtW/greyRNgh1BxoAGFW5594mEDGJUy
	 aXKoI0bGU500JEOhKM56vdizCdKjA8S/4R5+W9se8bHybJysk2Ig8+o03Pw3HyaRVlgpv
	 liq8wOS3u0o9bkLR99v+z/kVQ9qNuLSx/1BYTBesxsvgHUXfWTJP+XoykaZpOC7CMzz+z
	 t/9gGDrkAOl08PwID41aO/6c13bHJ6roCkf/wWAWwjlCbC2khF3pASZWjLrUTDBcHuxhT
	 +kHr4JA34fzMH8GSrpmLBEBepONC0OCUAghnC6CI1fZbZ8JOyQMqaelU3udkfKZFnOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dFmqUuwn;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75A8606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dFmqUuwn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797055097; x=1797314297;
	bh=+iGNzpwIhUAyyPcuG4LPVkkPton8MrqTlhmR7hj3aoY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dFmqUuwnCth7Fi2bMpoHXsgqbDlWMv35grFljwUDecseG971lFrHrk4VAcvy7AHL9
	 D9SmzWhC0oF+t7R+QTx9yK5hE40E+mKLmqKD5lihItkuw3p8Radn+HOiRicV569LMe
	 +80a4akmE9nczxha/GawHOUNkyR748BEeXDKdXdLJ2mdgGGCXuprRxM0PIjQK/yJ/Z
	 /g4uhBc1ymSvXsXpz/PUw3kMAx+3gh2IPZTW3T2ev8mlUdc5YQCjWKtP6pmJJrNTww
	 H47GfTMYCvZLW/cqtxlDN1b2BfGjE4Ih5q7MDoARDAFoZSHhqJ8M8c6sE/m0ZOAg3J
	 LBaWwCGQsExbA==
Date: Fri, 11 Dec 2026 21:47:54 +0000
To: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Juergen Gross <jgross@suse.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: [RFC PATCH 2/2] xen-netback: reset Toeplitz hash state on disconnect and harden key/cache handling
Message-ID: <179702565712.2219494.13828434294026473802@proton.me>
In-Reply-To: <179702565712.2219494.5777281738138446436@proton.me>
References: <179702565712.2219494.5777281738138446436@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: d1135a162b6cb8c3354e52b12db7905bfc86165b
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

In xen-netback hash.c, xenvif_add_hash() does not bound len against
XEN_NETBK_HASH_TAG_SIZE or handle xenvif_hash_cache_size =3D=3D 0, and
disconnect leaves stale Toeplitz hash state behind.

Snapshot xenvif_hash_cache_size via READ_ONCE(), validate tag length
and key bounds, and reset Toeplitz hash state cleanly on disconnect.

---
Sent as an anonymous RFC without a Signed-off-by line (this account
contributes anonymously; a maintainer is welcome to adopt and sign off
on the change under their own name). Prepared with AI assistance.
Rebased on Linux 7.3.7 + XSA-546 and compile-tested with
make M=3Ddrivers/net/xen-netback/ KCFLAGS=3D-Werror xen-netback.o.
 drivers/net/xen-netback/hash.c      | 55 ++++++++++++++++++-----------
 drivers/net/xen-netback/interface.c |  3 +-
 2 files changed, 37 insertions(+), 21 deletions(-)

diff --git a/drivers/net/xen-netback/hash.c b/drivers/net/xen-netback/hash.=
c
index 20c2c6c..8094a34 100644
--- a/drivers/net/xen-netback/hash.c
+++ b/drivers/net/xen-netback/hash.c
@@ -35,10 +35,14 @@
 static void xenvif_add_hash(struct xenvif *vif, const u8 *tag,
 =09=09=09    unsigned int len, u32 val)
 {
+=09unsigned int max_size =3D READ_ONCE(xenvif_hash_cache_size);
 =09struct xenvif_hash_cache_entry *new, *entry, *oldest;
 =09unsigned long flags;
 =09bool found;
=20
+=09if (!max_size || len > XEN_NETBK_HASH_TAG_SIZE)
+=09=09return;
+
 =09new =3D kmalloc_obj(*entry, GFP_ATOMIC);
 =09if (!new)
 =09=09return;
@@ -65,7 +69,7 @@ static void xenvif_add_hash(struct xenvif *vif, const u8 =
*tag,
 =09=09new->seq =3D atomic_inc_return(&vif->hash.cache.seq);
 =09=09list_add_rcu(&new->link, &vif->hash.cache.list);
=20
-=09=09if (++vif->hash.cache.count > xenvif_hash_cache_size) {
+=09=09if (++vif->hash.cache.count > max_size && oldest) {
 =09=09=09list_del_rcu(&oldest->link);
 =09=09=09vif->hash.cache.count--;
 =09=09=09kfree_rcu(oldest, rcu);
@@ -98,7 +102,7 @@ static void xenvif_flush_hash(struct xenvif *vif)
 =09struct xenvif_hash_cache_entry *entry, *n;
 =09unsigned long flags;
=20
-=09if (xenvif_hash_cache_size =3D=3D 0)
+=09if (!vif->hash.cache.list.next)
 =09=09return;
=20
 =09spin_lock_irqsave(&vif->hash.cache.lock, flags);
@@ -246,6 +250,9 @@ u32 xenvif_set_hash_alg(struct xenvif *vif, u32 alg)
 {
 =09switch (alg) {
 =09case XEN_NETIF_CTRL_HASH_ALGORITHM_NONE:
+=09=09vif->hash.flags =3D 0;
+=09=09xenvif_flush_hash(vif);
+=09=09break;
 =09case XEN_NETIF_CTRL_HASH_ALGORITHM_TOEPLITZ:
 =09=09break;
=20
@@ -289,30 +296,36 @@ u32 xenvif_set_hash_flags(struct xenvif *vif, u32 fla=
gs)
=20
 u32 xenvif_set_hash_key(struct xenvif *vif, u32 gref, u32 len)
 {
-=09u8 *key =3D vif->hash.key;
-=09struct gnttab_copy copy_op =3D {
-=09=09.source.u.ref =3D gref,
-=09=09.source.domid =3D vif->domid,
-=09=09.dest.u.gmfn =3D virt_to_gfn(key),
-=09=09.dest.domid =3D DOMID_SELF,
-=09=09.dest.offset =3D xen_offset_in_page(key),
-=09=09.len =3D len,
-=09=09.flags =3D GNTCOPY_source_gref
-=09};
+=09u8 *key_buf;
=20
 =09if (len > XEN_NETBK_MAX_HASH_KEY_SIZE)
 =09=09return XEN_NETIF_CTRL_STATUS_INVALID_PARAMETER;
=20
-=09if (copy_op.len !=3D 0) {
+=09key_buf =3D kzalloc(XEN_NETBK_MAX_HASH_KEY_SIZE, GFP_ATOMIC);
+=09if (!key_buf)
+=09=09return XEN_NETIF_CTRL_STATUS_INVALID_PARAMETER;
+
+=09if (len !=3D 0) {
+=09=09struct gnttab_copy copy_op =3D {
+=09=09=09.source.u.ref =3D gref,
+=09=09=09.source.domid =3D vif->domid,
+=09=09=09.dest.u.gmfn =3D virt_to_gfn(key_buf),
+=09=09=09.dest.domid =3D DOMID_SELF,
+=09=09=09.dest.offset =3D xen_offset_in_page(key_buf),
+=09=09=09.len =3D len,
+=09=09=09.flags =3D GNTCOPY_source_gref
+=09=09};
+
 =09=09gnttab_batch_copy(&copy_op, 1);
=20
-=09=09if (copy_op.status !=3D GNTST_okay)
+=09=09if (copy_op.status !=3D GNTST_okay) {
+=09=09=09kfree_sensitive(key_buf);
 =09=09=09return XEN_NETIF_CTRL_STATUS_INVALID_PARAMETER;
+=09=09}
 =09}
=20
-=09/* Clear any remaining key octets */
-=09if (len < XEN_NETBK_MAX_HASH_KEY_SIZE)
-=09=09memset(key + len, 0, XEN_NETBK_MAX_HASH_KEY_SIZE - len);
+=09memcpy(vif->hash.key, key_buf, XEN_NETBK_MAX_HASH_KEY_SIZE);
+=09kfree_sensitive(key_buf);
=20
 =09xenvif_flush_hash(vif);
=20
@@ -452,9 +465,6 @@ void xenvif_dump_hash_info(struct xenvif *vif, struct s=
eq_file *m)
=20
 void xenvif_init_hash(struct xenvif *vif)
 {
-=09if (xenvif_hash_cache_size =3D=3D 0)
-=09=09return;
-
 =09BUG_ON(vif->hash.cache.count);
=20
 =09spin_lock_init(&vif->hash.cache.lock);
@@ -464,4 +474,9 @@ void xenvif_init_hash(struct xenvif *vif)
 void xenvif_deinit_hash(struct xenvif *vif)
 {
 =09xenvif_flush_hash(vif);
+=09vif->hash.alg =3D XEN_NETIF_CTRL_HASH_ALGORITHM_NONE;
+=09vif->hash.flags =3D 0;
+=09vif->hash.size =3D 0;
+=09vif->hash.mapping_sel =3D false;
+=09memzero_explicit(vif->hash.key, sizeof(vif->hash.key));
 }
diff --git a/drivers/net/xen-netback/interface.c b/drivers/net/xen-netback/=
interface.c
index ea584cc..4570baf 100644
--- a/drivers/net/xen-netback/interface.c
+++ b/drivers/net/xen-netback/interface.c
@@ -512,6 +512,7 @@ struct xenvif *xenvif_alloc(struct device *parent, domi=
d_t domid,
 =09vif->ip_csum =3D 1;
 =09vif->dev =3D dev;
 =09vif->disabled =3D false;
+=09xenvif_init_hash(vif);
 =09vif->drain_timeout =3D msecs_to_jiffies(rx_drain_timeout_msecs);
 =09vif->stall_timeout =3D msecs_to_jiffies(rx_stall_timeout_msecs);
=20
@@ -818,10 +819,10 @@ void xenvif_disconnect_data(struct xenvif *vif)
 void xenvif_disconnect_ctrl(struct xenvif *vif)
 {
 =09if (vif->ctrl_irq) {
-=09=09xenvif_deinit_hash(vif);
 =09=09unbind_from_irqhandler(vif->ctrl_irq, vif);
 =09=09vif->ctrl_irq =3D 0;
 =09}
+=09xenvif_deinit_hash(vif);
=20
 =09if (vif->ctrl.sring) {
 =09=09xenbus_unmap_ring_vfree(xenvif_to_xenbus_device(vif),
--=20
2.43.0


