Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109919;
	b=eXCIKqR32HJggN5GJsA5IG4HlhO1V7W47sVyNZv3wLKhd3waDwsEo2jIYIRwP9fRnFAR
	 aLRTGTr8NvyM4i1cIzBh52YzenfG/1WaiAGHzSf++cIM1pdqv4jKkTourHb99B2MC6BnV
	 7ZTtKGmkXg9MT6a8Rm8pk7ZEauxlfog0C3/SJ0aimaan8WiFr9fQoRwJq4k2cxBO+xXEP
	 Bhk38GeQ/6RRHzhGuKLa3M3o8nOxz3kETo4zHD3VaCFaiWsc4czSaYX4c0uTo4Vq4cijl
	 4w+glohDMcymgysv6JThS1RseEnTuwqJOixXFa/F5jmfnCBG1HCaIwFApbro8pmltuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109919;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CBwIplgiTwrJWDhf9UrcFCCQmhej8tF7gAhH/ejYf9s=;
	b=Qt3b96CRKXS/3xLGY4htXZA+MifGiH5r4pjY/ad7gqKM4K85BBGldkHzGvn1rvKg43cd
	 BwiabSqpNRkWi7OLNDL3+iDrYB7xwx7I5lq+zrDjPocEt2DsqUWpVGUARUahqPh2aGagT
	 cKtf3T4Wx7t608JQPNucsWj9aNWYcgztqGkIQ8rOxp0Qc/QuV64df5h093+DKmn7djk4k
	 G2DXm7aVfjvOnqgMskcGzhPlNCObv2gYJAyebh3D+dxin3sO4ULPZeL5G7oAl0KJK8Z/4
	 /EWdpGtYS1JVNco18Tjtcg9rxoyFUpWi8HlZTynL8FexN+7bYpBieBaTukUhfF/Jhgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=MkLsTNqT;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668EE606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=MkLsTNqT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797109915; x=1797369115;
	bh=CBwIplgiTwrJWDhf9UrcFCCQmhej8tF7gAhH/ejYf9s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MkLsTNqTEV8NR8Bk7Av4+A+N0NaILdAK1dhDAeML4L55JLPJ7J4nzJme8p9b1EcfX
	 T9ieiHcNlRf6luPmTBIIvKz1b6NBbKQ7R1KV2xdRZZkRcgluZFJpNCelEj32iQU21K
	 dEuvuMfz66lfNdqzxLZevzeALVZk1nImS6VwvlAaWHv19ZaxXxQUPxHzLNNoH6sT4N
	 I9BDV8MvCz3Qg+HF5768z/NvtI8XyYJn2DdnRm1P0lKFd/ZBRuCL75FabLBXxf28sC
	 zn/09WekomkiH9zr1jvkjcXfxtVn10r0h8sDx5Y7+0hiWTw+BbGBjx2trsnOD9d+2Z
	 QUAJ4QBRtcsfQ==
Date: Sat, 12 Dec 2026 21:11:50 +0000
To: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: security@xenproject.org, Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: [RFC PATCH net] xen-netback: check the control ring producer index
Message-ID: <179710989817.3733247.18008165618947494723@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 11ce1a6d70a56a76a25829d4915847054e17b160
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

xenvif_ctrl_action() takes req_prod from the shared control ring and
handles requests until req_cons reaches it. Unlike the TX ring,
nothing checks that req_prod is within one ring size of the responses
already produced. With a single event, a frontend can set req_prod
billions of requests ahead and keep the backend's control interrupt
thread busy handling bogus requests until it gets there.

Reject such a producer index with RING_REQUEST_PROD_OVERFLOW() and do
not send the late EOI, so the control event channel of that frontend
stays masked until it reconnects.

Fixes: 4e15ee2cb46f ("xen-netback: add control ring boilerplate")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

security@xenproject.org is in Cc because an unprivileged frontend
guest can make the backend domain burn CPU this way. The report is
public; there is no embargo.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with xen-netback in a
PVH network guest (2 vCPUs) and a frontend guest, both on the same
kernel. Linux xen-netfront has no control ring, so a test module in the
frontend guest set one up (ctrl-ring-ref, event-channel-ctrl) and the
vif was reconnected. One valid SET_HASH_ALGORITHM request got status 0
on both kernels. Then the module set req_prod to req_cons + N and sent
one event:

  kernel        N           requests handled  ctrl irq thread CPU
  c7e6e95444f8  100000000   100000000         under 1 s
  c7e6e95444f8  4294000000  4294000000        26.3 s (29 s wall)
  + this patch  either      0                 0

The control irq thread runs at SCHED_FIFO priority 50. With the patch:

  vif vif-1939-0 vif1939.0: Impossible number of control requests: req_prod=
 4294000001, req_cons 1

Pings through the backend kept working during the 26 s loop (slowest
reply 1.3 ms) and after the rejection on both kernels, so this run
shows CPU time burnt in the backend, not a network outage. A frontend
can repeat it with every new event. A normal-use run (pings up to
8000 bytes, a 100 MiB download checked with sha256, both guests
restarted, vif unbind/bind) gave the same results with and without the
patch, with no BUG or WARNING lines. The patched test kernel also
carried a xen-netfront fix and five Xen driver fixes in other files.
Not tested: a real Windows frontend that uses the control ring after
the change, and reconnecting a frontend whose control event channel
was left masked. Commands, test modules and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/4fe0a3bc3df385=
6fb6c3dc7231a92c7d4e8aef1a/proofs/linux__xen-net__e2e-2026-12-12/xen-netbac=
k-1/README.md

The patch is against c7e6e95444f8 and applies as is to current net,
net-next and Linus' master.

 drivers/net/xen-netback/netback.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/xen-netback/netback.c b/drivers/net/xen-netback/ne=
tback.c
index 380245f3ef79..a141aa2937d5 100644
--- a/drivers/net/xen-netback/netback.c
+++ b/drivers/net/xen-netback/netback.c
@@ -1701,7 +1701,7 @@ static void process_ctrl_request(struct xenvif *vif,
 =09push_ctrl_response(vif);
 }
=20
-static void xenvif_ctrl_action(struct xenvif *vif)
+static int xenvif_ctrl_action(struct xenvif *vif)
 {
 =09for (;;) {
 =09=09RING_IDX req_prod, req_cons;
@@ -1715,6 +1715,13 @@ static void xenvif_ctrl_action(struct xenvif *vif)
 =09=09if (req_cons =3D=3D req_prod)
 =09=09=09break;
=20
+=09=09if (RING_REQUEST_PROD_OVERFLOW(&vif->ctrl, req_prod)) {
+=09=09=09netdev_err(vif->dev,
+=09=09=09=09   "Impossible number of control requests: req_prod %u, req_co=
ns %u\n",
+=09=09=09=09   req_prod, req_cons);
+=09=09=09return -EINVAL;
+=09=09}
+
 =09=09while (req_cons !=3D req_prod) {
 =09=09=09struct xen_netif_ctrl_request req;
=20
@@ -1727,6 +1734,8 @@ static void xenvif_ctrl_action(struct xenvif *vif)
 =09=09vif->ctrl.req_cons =3D req_cons;
 =09=09vif->ctrl.sring->req_event =3D req_cons + 1;
 =09}
+
+=09return 0;
 }
=20
 static bool xenvif_ctrl_work_todo(struct xenvif *vif)
@@ -1743,7 +1752,9 @@ irqreturn_t xenvif_ctrl_irq_fn(int irq, void *data)
 =09unsigned int eoi_flag =3D XEN_EOI_FLAG_SPURIOUS;
=20
 =09while (xenvif_ctrl_work_todo(vif)) {
-=09=09xenvif_ctrl_action(vif);
+=09=09/* No EOI for a broken frontend: its event channel stays masked. */
+=09=09if (xenvif_ctrl_action(vif))
+=09=09=09return IRQ_HANDLED;
 =09=09eoi_flag =3D 0;
 =09}
=20

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

