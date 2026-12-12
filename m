Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096756;
	b=DEGL7DTDVD0LvQKuBD4ngEYYY+yT01No7u6R/GMDSqSvCzsePfr1d0/sEoLM7TJ6u5ll
	 uNQXhCcPb1zf8gkHuYlpV2yn41LnW6JVjlT+397+1aR1aX7RRJQ8skjaB5aYsJO57kuaf
	 lyRVb92RZry1n2S4HIN5cJdawwnpKoq/CRpgETf0+b9xz/KyKS1l2XAqgV2VbsXlnmHJu
	 oHG2lIrezuKqFGVjI56GCYEqV0q+6p3TlQWz5kdS5d1gGYc6Q1zSYSWx1E4VkDF8mQcvg
	 iZKilXiaUBQfNed2yCS0ag5YGwIQ87YYSdojgi7XLoCILWgKj19bjUeR564QIeMAnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096756;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=64aDjFUWY5s52Mw2EWHWQHiQSHptalu5ikkh1bGaNb8=;
	b=biRPDMfiNgIbz9f9WJJ402IIxZs8kSA4rGdI/rsNPuNc95ydezPlF6kzIjH/yPF0rqEL
	 aBWlHLQh9SeBozZh7c8OdOX3jtznOakcmdRdyjeaBGMLW2fUhZa6pqIIKYS3bvOl3FXUk
	 QBLCEVLivNhCFijaBAVrwAresAcJEqo+o/EBr1lrTO6jaAnyr/8V9JrqMuizgw+sqoEbL
	 yGKas/LELdRR/34TmDkWY3UPd0OZne6lg5ISfu61TNfeHZjhLOIBpQ0jdY59hOmuKq66W
	 xxSGg+B6U2eZKyNkpFhwrhy0CQgTPJK+RgaUG5LKAW/yFoPLSqoJ5PiaRKJsm1VWKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kohiblock.com;
	spf=pass smtp.mailfrom=kohiblock.com;
	dkim=pass header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b="oUJ/5uKu";
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B9F606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=oUJ/5uKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kohiblock.com;
	s=protonmail3; t=1797096753; x=1797355953;
	bh=64aDjFUWY5s52Mw2EWHWQHiQSHptalu5ikkh1bGaNb8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=oUJ/5uKuPb3hrNyEBsy9BkwOpU6ZKYPXbb6si4Bs0W0iOfyhZekYzGmYe3+IBC4Ps
	 qgifDk+yWg6eqR+0rWjdIE4pWZhp1AGMJiafHhDT7Go02p1uyblJyoS4aPTvo1PjF2
	 do9oYxik9pITEHzrdHRdMpI/WriigzfB50g8131H5S9DQajU4OzJqkRDAY2JMsFrkK
	 roHG2Jelu7OoTkVCZynFnRTNNfXKvO8b7GAnDYNtPEqEXPa2QSYr+YWNP3fErUx/KV
	 cWSVcvQD8wUvUpuUG8STaW+IeCGfRoCLIwYDNn9WP6zZIns2xZDV1eHr0/FwG29392
	 DFbBRejMFMwcg==
Date: Sat, 12 Dec 2026 17:32:28 +0000
To: Sukhdeep Singh <sukhdeeps@marvell.com>
From: =?utf-8?Q?Timoth=C3=A9e_Girard?= <contact@kohiblock.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, Tim Richardson <tim@growthpath.com.au>, netdev@vger.kernel.org
Subject: [PATCH RFC net 2/2] net: atlantic: fix RX queue stall on allocation failure
Message-ID: <c6a04c56edb2b4e1a6c402f0d651ff59c3e3184e.1797091673.git.contact@kohiblock.com>
In-Reply-To: <cover.1797091673.git.contact@kohiblock.com>
References: <atlantic-rx-report.1796871468.contact@kohiblock.com> <cover.1797091673.git.contact@kohiblock.com>
Feedback-ID: 100603121:user:proton
X-Pm-Message-ID: e82bfbed905bd9a38226cfb3796418d70415ff6b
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

aq_vec_poll() refills an RX ring only after frames were received on it.
If page allocations fail while a ring runs out of descriptors, the NIC
can no longer deliver frames to that ring, so no RX interrupt comes for
it. aq_vec_poll() may still run for TX completions on the same vector,
or from netpoll, but it does not refill a ring that received nothing:
the ring stays empty even after memory becomes available, until the
interface is brought down and up. In one test on an AQC100, one such
ring was enough to stop receive on the whole interface (see below).

Since commit be6cef69ba57 ("net: aquantia: fix out of memory condition
on rx side"), the poll completes NAPI after such a failure, but no
later poll refills the ring.

Let the poll refill a ring even when nothing was received. A vector
without TX traffic may never be polled again, so do as commit
b65352a1bac6 ("gve: fix Rx queue stall on alloc failure") did for gve:
when NAPI completes with a ring that has fewer than
AQ_CFG_RX_REFILL_THRES (32) descriptors handed to the hardware (or half
the ring if smaller), arm a timer that schedules NAPI again 20 ms
later. 32 leaves room for an LRO frame, which can span up to 16
descriptors. The timer is armed while the poll still owns NAPI, so
that aq_vec_stop() cannot miss it. It is not armed after -ENXIO
(device gone) or -EIO (corrupt descriptor chain): a retry cannot fix
either. A netpoll call (budget 0) no longer refills: napi.rst says the
core then only wants skb TX completions processed, no RX.

A failed initial fill can also leave a ring nearly empty, with no
interrupt to come: aq_nic_start() now schedules each vector once, so
that the poll arms the timer if needed. This is the last step of
aq_nic_start(), after everything that can fail.

A failed refill no longer makes the poll skip the remaining rings of the
vector: they still need service, and the next poll retries the refill,
the timer making sure there is one if the ring runs short. As the poll
now tries to refill every time, it writes the tail register only when
buffers were added.

The PTP RX ring, filled by aq_ptp_poll(), gets no such retry.

For stable: timer_container_of() dates from v6.16 (from_timer() before
that); timer_shutdown_sync() and timer_delete_sync() from v6.2.

Discovered by an AI coding assistant (Claude Code) reading the driver
while working on the previous patch, then triggered on an AQC100 with a
test-only change (available to maintainers on request) that makes
aq_get_rxpages() fail. With the unpatched driver and every call failing
for 8 s on the ring of a ping flood only, that ring ran dry, then no
frame was counted as received, at the MAC or in any queue, for 22 s:
the last 5 s of the failures and the 17 s after them, until the test
ended. TX went on. Before the MAC stopped counting, it had counted
about 210 frames more than DMA delivered. Flow control was on (the
driver default), so the NIC probably paused its link partner (not
checked). With the previous patch alone and every call failing on all
rings, nothing was received in the 15 s after the failures stopped. In
the two outages described in the previous patch, the whole interface
also stopped receiving, until reboot; which of the two bugs stopped it
is not known.

Tested on that AQC100 ([1d6a:00b1] rev 02, firmware 3.1.58), on Arch
Linux's 7.3.7 kernel with the driver of v7.3.7 (same RX path as this
tree) rebuilt as a module. With this patch and every call failing on
all rings, receive came back 21 ms after the failures stopped, or within
60 ms if the interface had been brought down and up, or the ring
resized, in the meantime. With 1 call in 20 or 1 in 3 failing, 227,367
injected failures gave no IO_PAGE_FAULT. The timer did not fire in 10 s
without injected failures, nor in 120 s at 1 in 20; at 1 in 3 it fired
1,466 times in 30 s. On this tree the patch was only built. Kernel
selftests were not run.

The AI assistant also wrote this patch and its changelog, and ran the
tests on my machine.

Fixes: 970a2e9864b0 ("net: ethernet: aquantia: Vector operations")
Link: https://lore.kernel.org/netdev/atlantic-rx-report.1796871468.contact@=
kohiblock.com/
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for=
 <=3D 6.15
---
 .../net/ethernet/aquantia/atlantic/aq_cfg.h   |  1 +
 .../net/ethernet/aquantia/atlantic/aq_nic.c   |  3 +
 .../net/ethernet/aquantia/atlantic/aq_vec.c   | 85 ++++++++++++++++---
 .../net/ethernet/aquantia/atlantic/aq_vec.h   |  1 +
 4 files changed, 79 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_cfg.h b/drivers/net/=
ethernet/aquantia/atlantic/aq_cfg.h
index fc2b325f34e7..fcc893a819ce 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_cfg.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_cfg.h
@@ -36,6 +36,7 @@
 #define AQ_CFG_TX_CLEAN_BUDGET 256U
=20
 #define AQ_CFG_RX_REFILL_THRES 32U
+#define AQ_CFG_RX_REFILL_RETRY_MS 20U
=20
 #define AQ_CFG_RX_HDR_SIZE 256U
=20
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/=
ethernet/aquantia/atlantic/aq_nic.c
index 42e0fe9248f2..acf2cee83edb 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
@@ -599,6 +599,9 @@ int aq_nic_start(struct aq_nic_s *self)
 =09}
 =09netif_tx_start_all_queues(self->ndev);
=20
+=09for (i =3D 0U; self->aq_vecs > i; ++i)
+=09=09aq_vec_kick(self->aq_vec[i]);
+
 err_exit:
 =09return err;
 }
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_vec.c b/drivers/net/=
ethernet/aquantia/atlantic/aq_vec.c
index 2becd6f707e4..67ca84299d4b 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_vec.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_vec.c
@@ -11,6 +11,8 @@
=20
 #include "aq_vec.h"
=20
+#include <linux/timer.h>
+
 struct aq_vec_s {
 =09const struct aq_hw_ops *aq_hw_ops;
 =09struct aq_hw_s *aq_hw;
@@ -19,12 +21,46 @@ struct aq_vec_s {
 =09unsigned int rx_rings;
 =09struct aq_ring_param_s aq_ring_param;
 =09struct napi_struct napi;
+=09struct timer_list rx_refill_timer;
 =09struct aq_ring_s ring[AQ_CFG_TCS_MAX][2];
 };
=20
 #define AQ_VEC_TX_ID 0
 #define AQ_VEC_RX_ID 1
=20
+/* As set up by this driver, the NIC raises an RX interrupt for a ring onl=
y
+ * when it completes one of its descriptors. If failed allocations leave a
+ * ring with almost none handed over, and the vector has no TX completions
+ * either, nothing may poll again to retry the refill: do it from a timer.
+ */
+static void aq_vec_rx_starve_check(struct aq_vec_s *self)
+{
+=09unsigned int i;
+
+=09for (i =3D 0U; self->tx_rings > i; ++i) {
+=09=09struct aq_ring_s *ring =3D &self->ring[i][AQ_VEC_RX_ID];
+=09=09unsigned int posted;
+
+=09=09posted =3D ring->sw_tail >=3D ring->hw_head ?
+=09=09=09 ring->sw_tail - ring->hw_head :
+=09=09=09 ring->size - ring->hw_head + ring->sw_tail;
+
+=09=09if (posted < min_t(unsigned int, AQ_CFG_RX_REFILL_THRES,
+=09=09=09=09   ring->size / 2)) {
+=09=09=09mod_timer(&self->rx_refill_timer, jiffies +
+=09=09=09=09  msecs_to_jiffies(AQ_CFG_RX_REFILL_RETRY_MS));
+=09=09=09return;
+=09=09}
+=09}
+}
+
+static void aq_vec_rx_refill_timer(struct timer_list *t)
+{
+=09struct aq_vec_s *self =3D timer_container_of(self, t, rx_refill_timer);
+
+=09napi_schedule(&self->napi);
+}
+
 static int aq_vec_poll(struct napi_struct *napi, int budget)
 {
 =09struct aq_vec_s *self =3D container_of(napi, struct aq_vec_s, napi);
@@ -34,7 +70,6 @@ static int aq_vec_poll(struct napi_struct *napi, int budg=
et)
 =09unsigned int i =3D 0U;
 =09int work_done =3D 0;
 =09int err =3D 0;
-=09int rx_err;
=20
 =09if (!self) {
 =09=09err =3D -EINVAL;
@@ -71,24 +106,30 @@ static int aq_vec_poll(struct napi_struct *napi, int b=
udget)
 =09=09=09=09=09=09       budget - work_done);
 =09=09=09=09if (err < 0)
 =09=09=09=09=09goto err_exit;
+=09=09=09}
=20
-=09=09=09=09sw_tail_old =3D ring[AQ_VEC_RX_ID].sw_tail;
+=09=09=09/* Refill even if nothing was received, as an earlier
+=09=09=09 * refill may have failed, but not from netpoll (budget
+=09=09=09 * 0), which only completes TX. A failure is not fatal:
+=09=09=09 * the other rings still need service, and the refill
+=09=09=09 * timer retries if this ring runs short.
+=09=09=09 * aq_ring_rx_fill() moves sw_tail past the buffers it
+=09=09=09 * attached even when it fails, so hand those over in
+=09=09=09 * any case.
+=09=09=09 */
+=09=09=09if (!budget)
+=09=09=09=09continue;
=20
-=09=09=09=09rx_err =3D aq_ring_rx_fill(&ring[AQ_VEC_RX_ID]);
+=09=09=09sw_tail_old =3D ring[AQ_VEC_RX_ID].sw_tail;
=20
-=09=09=09=09/* A failed fill may still have attached
-=09=09=09=09 * buffers and moved sw_tail past them: write
-=09=09=09=09 * their descriptors before it moves again.
-=09=09=09=09 */
+=09=09=09aq_ring_rx_fill(&ring[AQ_VEC_RX_ID]);
+
+=09=09=09if (ring[AQ_VEC_RX_ID].sw_tail !=3D sw_tail_old) {
 =09=09=09=09err =3D self->aq_hw_ops->hw_ring_rx_fill(
 =09=09=09=09=09self->aq_hw,
 =09=09=09=09=09&ring[AQ_VEC_RX_ID], sw_tail_old);
 =09=09=09=09if (err < 0)
 =09=09=09=09=09goto err_exit;
-
-=09=09=09=09err =3D rx_err;
-=09=09=09=09if (err < 0)
-=09=09=09=09=09goto err_exit;
 =09=09=09}
 =09=09}
=20
@@ -97,6 +138,13 @@ static int aq_vec_poll(struct napi_struct *napi, int bu=
dget)
 =09=09=09work_done =3D budget;
=20
 =09=09if (work_done < budget) {
+=09=09=09/* Arm the refill timer while the poll still owns NAPI:
+=09=09=09 * napi_disable() in aq_vec_stop() then waits for it,
+=09=09=09 * and the timer_delete_sync() after it cannot miss it.
+=09=09=09 * Not after -ENXIO or -EIO, which a retry cannot fix.
+=09=09=09 */
+=09=09=09if (err !=3D -ENXIO && err !=3D -EIO)
+=09=09=09=09aq_vec_rx_starve_check(self);
 =09=09=09napi_complete_done(napi, work_done);
 =09=09=09self->aq_hw_ops->hw_irq_enable(self->aq_hw,
 =09=09=09=09=091U << self->aq_ring_param.vec_idx);
@@ -127,6 +175,7 @@ struct aq_vec_s *aq_vec_alloc(struct aq_nic_s *aq_nic, =
unsigned int idx,
 =09self->rx_rings =3D 0;
=20
 =09netif_napi_add(aq_nic_get_ndev(aq_nic), &self->napi, aq_vec_poll);
+=09timer_setup(&self->rx_refill_timer, aq_vec_rx_refill_timer, 0);
=20
 err_exit:
 =09return self;
@@ -263,6 +312,18 @@ int aq_vec_start(struct aq_vec_s *self)
 =09return err;
 }
=20
+/* Poll the vector once. The poll hands a ring left short by a failed
+ * initial fill over to the refill timer, which an interrupt might never
+ * do. Called as the last step of aq_nic_start(), after everything that
+ * can fail.
+ */
+void aq_vec_kick(struct aq_vec_s *self)
+{
+=09local_bh_disable();
+=09napi_schedule(&self->napi);
+=09local_bh_enable();
+}
+
 void aq_vec_stop(struct aq_vec_s *self)
 {
 =09struct aq_ring_s *ring =3D NULL;
@@ -278,6 +339,7 @@ void aq_vec_stop(struct aq_vec_s *self)
 =09}
=20
 =09napi_disable(&self->napi);
+=09timer_delete_sync(&self->rx_refill_timer);
 }
=20
 void aq_vec_deinit(struct aq_vec_s *self)
@@ -302,6 +364,7 @@ void aq_vec_free(struct aq_vec_s *self)
 =09if (!self)
 =09=09goto err_exit;
=20
+=09timer_shutdown_sync(&self->rx_refill_timer);
 =09netif_napi_del(&self->napi);
=20
 =09kfree(self);
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_vec.h b/drivers/net/=
ethernet/aquantia/atlantic/aq_vec.h
index 78fac609b71d..22edc01475bf 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_vec.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_vec.h
@@ -40,6 +40,7 @@ void aq_vec_deinit(struct aq_vec_s *self);
 void aq_vec_free(struct aq_vec_s *self);
 void aq_vec_ring_free(struct aq_vec_s *self);
 int aq_vec_start(struct aq_vec_s *self);
+void aq_vec_kick(struct aq_vec_s *self);
 void aq_vec_stop(struct aq_vec_s *self);
 cpumask_t *aq_vec_get_affinity_mask(struct aq_vec_s *self);
 bool aq_vec_is_valid_tc(struct aq_vec_s *self, const unsigned int tc);
--=20
2.56.1


