Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096690;
	b=wQnoqQVS+ZzDQV6KvBE70Yb7NHriwlfL3tVZrea9TmAHNgpa9f15Ax1LC3wuJ3jbK9c2
	 jHr1VFX6fPwZ3AqakbHxp66jpuF7/Ioa12/5TxMY6p4XwAytmWssk1slnX8RDXrlUm56T
	 pzUGDqvty9jqWfuQ1g88c9tSmoYC7Y23JqpP4sohBRR3x7NugOFifVLPeY7i0jS+uZmrx
	 a4du5GMvjlHSOYUTr4lci3jMXNL0WRvRxvpTOOwqBUGC+5fZVFfBNZ0S4nRjJPBVtarWT
	 X/0wJ7e/Q2Kwo94utbqor98Vgii8O6eK5Pfc9Cj+sMaOkr7x26dsma57jBBSl035UyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096690;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0NEuOHuNt3+dAd18YZgTWPQrBiX5E8xQfBPtjBLGpfw=;
	b=kPxASdE4q1vgE5ap1lO9tM/09wmlqa4wQ/70SLJs5eWJPPGfovGFMwOidUIBHVwPWq5p
	 EWPS/lOJedfXlJxH4Bd7PuNluStu9ZVSeL5IOhh7q2yHnKh+6GE1PP7Czzq83UWYsTunZ
	 g8KYWtVdkM6WC30cnzmguG/1UzVdBDLY3KvF6MyVmugxAzaz6GtcPie6AdU79Af+2UDxj
	 YyFpFzFZdG5yCncJMWCHScB+VVq7mjd1FNNrhFqRVo9o5Dz/XQVnlfatr70Qz/0uxI206
	 AM0ccsT2Iwsd3A/rcV1RvpQMKlN9FEkoGv1Laf++rBqNqi2AkFDYH3YJEJkG310GVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kohiblock.com;
	spf=pass smtp.mailfrom=kohiblock.com;
	dkim=pass header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=lhZMU0pS;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7522C606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7522C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=lhZMU0pS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kohiblock.com;
	s=protonmail3; t=1797096687; x=1797355887;
	bh=0NEuOHuNt3+dAd18YZgTWPQrBiX5E8xQfBPtjBLGpfw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=lhZMU0pSo94D/M2Qdp8frdyAukSKJ6qrC7QN4L9/mAnXPtAx72HEUKenO3js5KjEu
	 cfV62uY7OAhxoDR1eiElamPEj0i7MrEbpQ+bwa/RxLmIqpVFGsEIxI3qzSQWyekl97
	 YduR2rRqJnTQzphKT51xdegmjN0m6vdOljxBqmBA2L2N18ctpOJADSa8IHydDSsE4n
	 KrUIuNmflim42LhZdMjh1jydClsO7bR9yp94/MMbVFm+P31b35AqdRyhTtigSxmUGI
	 m0Q3TTufYFrz/gubBYQnIZkiUkW0RUFzKAbCUXCjIz6adFTzJxFPiYWOGV2y/cob2N
	 xgZXx7TiQkxaQ==
Date: Sat, 12 Dec 2026 17:31:21 +0000
To: Sukhdeep Singh <sukhdeeps@marvell.com>
From: =?utf-8?Q?Timoth=C3=A9e_Girard?= <contact@kohiblock.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, Tim Richardson <tim@growthpath.com.au>, netdev@vger.kernel.org
Subject: [PATCH RFC net 1/2] net: atlantic: write refilled RX descriptors even if refill fails
Message-ID: <7138df3c88500ab57e0396bd94fede8ff949d55b.1797091673.git.contact@kohiblock.com>
In-Reply-To: <cover.1797091673.git.contact@kohiblock.com>
References: <atlantic-rx-report.1796871468.contact@kohiblock.com> <cover.1797091673.git.contact@kohiblock.com>
Feedback-ID: 100603121:user:proton
X-Pm-Message-ID: 602de0227c38b2b164b02afa66fc61e79754bbb3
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

aq_ring_rx_fill() moves sw_tail past every RX buffer it attaches, and
returns -ENOMEM as soon as one buffer cannot be allocated or DMA-mapped.
aq_vec_poll() then bails out without calling hw_ring_rx_fill(), so the
descriptors of the buffers that were attached are never written: they
still hold the writeback of the frames they last carried, with the DD
bit set.

Two things go wrong from there:

- The next successful refill writes only the descriptors it adds, but
  moves the hardware tail past the unwritten ones. The NIC then uses
  their stale writeback words as buffer addresses. With IOMMU
  translation this shows up as IO_PAGE_FAULTs on the NIC, and the
  frames it receives into those descriptors are lost. Without IOMMU
  translation the NIC would write these frames to those addresses (not
  tested).

- hw_ring_rx_receive() walks up to sw_tail and checks only the DD bit,
  so the driver can take those descriptors for received frames and pass
  their buffers up the stack, although the NIC never wrote to them. If
  the driver takes them before the NIC has used them, the driver gets
  ahead, and the NIC loses the frames it puts in them until it catches
  up. From reading the code only, two more things can follow. If a
  complete refill runs before the NIC has caught up, it puts the tail
  one short of sw_head, before the descriptor the driver waits for: the
  NIC stops at that tail, and that ring receives nothing until the
  interface is brought down and up. With LRO, a stale writeback that is
  not end-of-packet also makes the driver follow its old next_desc_ptr;
  the driver can then join unrelated buffers into one frame.

dev_alloc_pages() can use the memory reserves (__GFP_MEMALLOC), so
without XDP (order-0 pages) this in practice needs memory to be
exhausted; with an XDP program attached the pages are order-2, and
fragmentation alone may be enough.

aq_ptp_poll() follows the same pattern. aq_vec_init() has a variant of
it: when the initial fill of a ring fails part way, nothing is handed to
the hardware, and with several traffic classes the remaining rings of
the vector are left uninitialized. aq_nic_init() ignores the error, so
the interface comes up with queues that cannot receive.

Write the descriptors of the buffers that were attached, and move the
tail, before acting on the refill error. In aq_vec_init(), go on with
the remaining rings and return the fill error at the end (aq_nic_init()
still ignores it).

Observed on a machine in real use: an AQC100 behind an AMD IOMMU in
translation mode stopped receiving twice in three days, on Arch Linux's
7.3.6 then 7.3.7 kernels (same atlantic source), while memory was
exhausted, with IO_PAGE_FAULTs logged for the NIC. The faults were
reproduced with error injection: a test-only change (available to
maintainers on request) made aq_get_rxpages() fail 1 time in 20, for
0.5 s, on the ring receiving a ping flood to the gateway. With the
unpatched driver, IO_PAGE_FAULTs of the same form were logged within
60 ms. Of 20 pings to the gateway sent 3 to 5 s after the injection
stopped, 18 got no reply, and three faults were logged while they ran
(the IOMMU driver rate-limits these messages), 0.1 s apart as the pings
were, the last one 4.8 s after the injection stopped. Counters read
just before the injection and 3 s after it stopped, before the pings,
show that the other queues received frames in between, and that the
sum of the per-queue InPackets counters rose by 18 more than
InPacketsDma did, as many as the pings then lost; within each of the
other tests, both rose by the same amount. This fits the driver taking
18 stale descriptors before the NIC used them, and the NIC losing the
next 18 frames in them before catching up. The interface was brought
down and up right after the pings.

Tested on that AQC100 ([1d6a:00b1] rev 02, firmware 3.1.58), on Arch
Linux's 7.3.7 kernel with the driver of v7.3.7 (same RX path as this
tree) rebuilt as a module: with this patch and 1 call in 20 failing on
all rings during a 45 s ping flood, 94,130 injected failures gave no
fault, and all 20 pings to the gateway sent 2 to 4 s after the flood got
a reply. This NIC has no PTP: the aq_ptp_poll() change is build-tested
only. On this tree the patch was only built. Kernel selftests were not
run.

An AI coding assistant (Claude Code) traced the faults to this code
from the logs and the driver source, wrote this patch and its
changelog, and ran the tests on my machine.

Fixes: 970a2e9864b0 ("net: ethernet: aquantia: Vector operations")
Fixes: 04a1839950d9 ("net: aquantia: implement data PTP datapath")
Link: https://lore.kernel.org/netdev/atlantic-rx-report.1796871468.contact@=
kohiblock.com/
Cc: stable@vger.kernel.org
---
 .../net/ethernet/aquantia/atlantic/aq_ptp.c   | 10 ++++---
 .../net/ethernet/aquantia/atlantic/aq_vec.c   | 27 ++++++++++++++-----
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c b/drivers/net/=
ethernet/aquantia/atlantic/aq_ptp.c
index 558ac9237f75..4091d7f9c22d 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
@@ -911,21 +911,25 @@ static int aq_ptp_poll(struct napi_struct *napi, int =
budget)
=20
 =09if (aq_ptp->ptp_rx.sw_head !=3D aq_ptp->ptp_rx.hw_head) {
 =09=09unsigned int sw_tail_old;
+=09=09int rx_err;
=20
 =09=09err =3D aq_ring_rx_clean(&aq_ptp->ptp_rx, napi, &work_done, budget);
 =09=09if (err < 0)
 =09=09=09goto err_exit;
=20
 =09=09sw_tail_old =3D aq_ptp->ptp_rx.sw_tail;
-=09=09err =3D aq_ring_rx_fill(&aq_ptp->ptp_rx);
-=09=09if (err < 0)
-=09=09=09goto err_exit;
+=09=09rx_err =3D aq_ring_rx_fill(&aq_ptp->ptp_rx);
=20
+=09=09/* See aq_vec_poll(): write what was attached first */
 =09=09err =3D aq_nic->aq_hw_ops->hw_ring_rx_fill(aq_nic->aq_hw,
 =09=09=09=09=09=09=09 &aq_ptp->ptp_rx,
 =09=09=09=09=09=09=09 sw_tail_old);
 =09=09if (err < 0)
 =09=09=09goto err_exit;
+
+=09=09err =3D rx_err;
+=09=09if (err < 0)
+=09=09=09goto err_exit;
 =09}
=20
 =09if (was_cleaned)
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_vec.c b/drivers/net/=
ethernet/aquantia/atlantic/aq_vec.c
index 05814fea0f5f..2becd6f707e4 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_vec.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_vec.c
@@ -34,6 +34,7 @@ static int aq_vec_poll(struct napi_struct *napi, int budg=
et)
 =09unsigned int i =3D 0U;
 =09int work_done =3D 0;
 =09int err =3D 0;
+=09int rx_err;
=20
 =09if (!self) {
 =09=09err =3D -EINVAL;
@@ -73,15 +74,21 @@ static int aq_vec_poll(struct napi_struct *napi, int bu=
dget)
=20
 =09=09=09=09sw_tail_old =3D ring[AQ_VEC_RX_ID].sw_tail;
=20
-=09=09=09=09err =3D aq_ring_rx_fill(&ring[AQ_VEC_RX_ID]);
-=09=09=09=09if (err < 0)
-=09=09=09=09=09goto err_exit;
+=09=09=09=09rx_err =3D aq_ring_rx_fill(&ring[AQ_VEC_RX_ID]);
=20
+=09=09=09=09/* A failed fill may still have attached
+=09=09=09=09 * buffers and moved sw_tail past them: write
+=09=09=09=09 * their descriptors before it moves again.
+=09=09=09=09 */
 =09=09=09=09err =3D self->aq_hw_ops->hw_ring_rx_fill(
 =09=09=09=09=09self->aq_hw,
 =09=09=09=09=09&ring[AQ_VEC_RX_ID], sw_tail_old);
 =09=09=09=09if (err < 0)
 =09=09=09=09=09goto err_exit;
+
+=09=09=09=09err =3D rx_err;
+=09=09=09=09if (err < 0)
+=09=09=09=09=09goto err_exit;
 =09=09=09}
 =09=09}
=20
@@ -182,7 +189,9 @@ int aq_vec_init(struct aq_vec_s *self, const struct aq_=
hw_ops *aq_hw_ops,
 {
 =09struct aq_ring_s *ring =3D NULL;
 =09unsigned int i =3D 0U;
+=09int fill_err =3D 0;
 =09int err =3D 0;
+=09int rx_err;
=20
 =09self->aq_hw_ops =3D aq_hw_ops;
 =09self->aq_hw =3D aq_hw;
@@ -209,16 +218,22 @@ int aq_vec_init(struct aq_vec_s *self, const struct a=
q_hw_ops *aq_hw_ops,
 =09=09if (err < 0)
 =09=09=09goto err_exit;
=20
-=09=09err =3D aq_ring_rx_fill(&ring[AQ_VEC_RX_ID]);
-=09=09if (err < 0)
-=09=09=09goto err_exit;
+=09=09rx_err =3D aq_ring_rx_fill(&ring[AQ_VEC_RX_ID]);
=20
+=09=09/* Hand over what was attached even if the fill failed, and
+=09=09 * initialize the remaining rings all the same.
+=09=09 */
 =09=09err =3D self->aq_hw_ops->hw_ring_rx_fill(self->aq_hw,
 =09=09=09=09=09=09       &ring[AQ_VEC_RX_ID], 0U);
 =09=09if (err < 0)
 =09=09=09goto err_exit;
+
+=09=09if (rx_err < 0)
+=09=09=09fill_err =3D rx_err;
 =09}
=20
+=09err =3D fill_err;
+
 err_exit:
 =09return err;
 }
--=20
2.56.1


