Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084670;
	b=PPmute63lK36ifejjsVXVwCAIU9eYhW8JJNYI5jayNpjj+0tZqbYd4eBo2Tas9eY92yh
	 nPTJuPzwtLbnTj2D6zG2MoreGUEDll7zRUVLJje+kf9NPH7vcF/O0AMQC11CIW4HNOG8h
	 uzssoM14UvSqGIi+blSesBVk9pPZNEUew9O24mesOBe1ZIc+r5PwAYJtDot6gaqsPslvb
	 ypVR34UeJiU4Dt9fDW0rOAJM3n3E5iHKJaP+FtnEkaaaQ6rdBizDhv1WraUo6r6zXWnHe
	 Jx9C4DGz4EZE+tvOoZzfnZrXgTv3OjXQ2f8BIX1of1CnnmuNAuph6drv7lEhZZVmkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084670;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=O0c+hw6K1tJJjHhEX2Itr7bAsFVFhdty3/MFYGuK2MM=;
	b=SP+fmsSVWJPe4j++MUPElG/22Rkei2UXP2M7n42gQft4txl6N9OUSRXSDe+gzTyYtQ88
	 jef7yiXnHWsNY/S5azVuSY4YblB3sGKhkPEBHJF8mu385K/JRv5L6sSu2fntKyLN8WtJW
	 UhcxH+d5XBvKS0DWtGR6XnGfYHy9tIGmiIH3kwvTqEDN8xkEhWYfudNCRd/dhJChG6lGd
	 cbmoec3cjKnEivFt6MEQh1f9FBuqAE9Delj3tbJbadHIWOqTm2bPFciL6I1ioegwasbP8
	 aLXmFwq7dOkLVyrrWdXewY62XeU4/rHhX6W0rL7g8Gl/EbpIJu+NPApGZwUWmSNL0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsIHNbAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42297606A68A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsIHNbAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D3F1F00936;
	Sat, 12 Dec 2026 14:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084669;
	bh=O0c+hw6K1tJJjHhEX2Itr7bAsFVFhdty3/MFYGuK2MM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LsIHNbAJyBcoYulyUbE0EnvRMh27XoKp6TwpidZK7+OqA6IraWVpCAPeLs5tvjZx4
	 eKn9vNh3hl43TS+OadhyzA2UR19azZEAzVkhhC7JOwCFdg2OwQy5ySob5BaIwasZjz
	 orsUraXMqUqKEz1nKv9PXbHXRcnmMGPg7CXUur/k2cUL8NkpT2ANJSbY6MrZ+E6bSx
	 1uJjk1K5oskMYQO8idBmkk9dZTwRvGvHgxsZTdg2EwINDJF6k2RP1joIdAM5Ai6iwf
	 JsuigU1s9uOXooW7KE3EDfgQLqvJHwwXqNYL5i4C1xCn6pdsdWNrCKomxV0lYDG/j7
	 g0N8s8TUtHaCA==
Subject: Re: [PATCH v3 06/11] net/xsc: add CQ and QP helpers
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:08 +0000
Message-ID: <179708466880.3148.2538225042832408187@kernel.org>
In-Reply-To: <20261208120509.692010-7-tianx@yunsilicon.com>
References: <20261208120509.692010-7-tianx@yunsilicon.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xsc_core_eth_destroy_qp()
  (drivers/net/ethernet/yunsilicon/xsc/pci/qp.c) returns as soon as the…
- [Medium] In xsc_core_eth_create_cq() (cq.c), radix_tree_insert() runs
  with GFP_ATOMIC and no radix_tree_preload, so it can fail with -ENOMEM.
- [Low] In xsc_eq_int() (drivers/net/ethernet/yunsilicon/xsc/pci/eq.c),
  XSC_EVENT_TYPE_INTERNAL_ERROR (0x08) shares its case label with…
- [Low] The code disagrees on how wide CQ and QP numbers are.
- [Low] xsc_core_eth_destroy_cq() calls radix_tree_delete() before
  checking that the removed entry is the CQ being destroyed (tmp != xcq).
- [Low] The hardirq EQE dispatch helpers log NULL callbacks with plain
  pci_err() and no rate limit: "cq->comp is NULL" in…
- [Low] net/xsc: undocumented asymmetric CQ/QP APIs, raw atomic_t, and
  irqsave lock

--

net/xsc: add CQ and QP helpers

This commit adds lifecycle helpers for firmware-allocated CQ and QP
objects. The objects are tracked in per-device radix trees keyed by
CQN/QPN, and xsc_eq_int() now dispatches completion and error EQEs to
the registered CQ and QP callbacks.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/cq.c b/drivers/net/ethernet/yunsilicon/xsc/pci/cq.c
> new file mode 100644
> index 0000000000000..39e1967a365db
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/cq.c
> @@ -0,0 +1,130 @@

[ ... ]

> +static int xsc_create_cq(struct xsc_core_device *xdev, u32 *p_cqn,
> +			 struct xsc_create_cq_mbox_in *in, int insize)
> +{
> +	struct xsc_create_cq_mbox_out out;
> +	int ret;
> +
> +	memset(&out, 0, sizeof(out));
> +	in->hdr.opcode = cpu_to_be16(XSC_CMD_OP_CREATE_CQ);
> +	ret = xsc_cmd_exec(xdev, in, insize, &out, sizeof(out));
> +	if (ret) {
> +		pci_err(xdev->pdev, "failed to create cq, err=%d out.status=%u\n",
> +			ret, out.hdr.status);
> +		return ret;
> +	}
> +
> +	*p_cqn = be32_to_cpu(out.cqn) & 0xffffff;

[Severity: Low]
How wide are CQ and QP numbers meant to be? xsc_create_cq() keeps 24 bits
of the CQN returned by firmware, and xsc_core_eth_create_qp() does the same
for the QPN. Those values become the radix tree keys.

The EQE only carries a 15 bit queue id:

#define XSC_EQE_QUEUE_ID_MASK	GENMASK(14, 0)

xsc_eq_int() uses that 15 bit value as the lookup key for
xsc_cq_completion(), xsc_eq_cq_event() and xsc_qp_event(). The mailboxes
also carry these ids as __be16 (cqn_send/cqn_recv in xsc_create_qp_request,
qpn in xsc_modify_raw_qp_request). Nothing checks that the returned id fits
in 15 bits.

Suppose firmware returns a CQN or QPN of 0x8000 or above. Its events would
then either be dropped as "bogus CQ/QP", so NAPI never runs for that queue,
or be delivered to a different object that shares the low 15 bits.

Later in the series the eth driver also truncates the CQN into a 16 bit
mailbox field with cpu_to_be16(psq->cq.xcq.cqn). The CQE QP id field is
also 15 bits (GENMASK(22, 8)), so the hardware may never hand out larger
ids. Even so, could the masking be made consistent, or could ids that
don't fit be rejected at create time?

[ ... ]

> +int xsc_core_eth_create_cq(struct xsc_core_device *xdev,
> +			   struct xsc_core_cq *xcq,
> +			   struct xsc_create_cq_mbox_in *in,
> +			   int insize)
> +{

[ ... ]

> +	spin_lock_irq(&table->lock);
> +	ret = radix_tree_insert(&table->tree, xcq->cqn, xcq);
> +	spin_unlock_irq(&table->lock);
> +	if (ret)
> +		goto err_insert_cq;
> +	return 0;
> +
> +err_insert_cq:
> +	err = xsc_destroy_cq(xdev, cqn);
> +	if (err)
> +		pci_err(xdev->pdev, "failed to destroy cqn=%u, err=%d\n",
> +			xcq->cqn, err);
> +	return ret;
> +}

[Severity: Medium]
radix_tree_insert() runs here with GFP_ATOMIC and no radix_tree_preload(),
so it can fail with -ENOMEM. If the rollback DESTROY_CQ also fails, that
error is only logged and the insert error is returned.

How can the caller tell that firmware still holds a CQ programmed with the
PAS of its ring? At the end of the series the path is:

xsc_eth_open_cq()
  xsc_eth_set_cq()
    xsc_core_eth_create_cq()
      radix_tree_insert() fails
      xsc_destroy_cq() fails
  err_free_cq:
    xsc_eth_free_cq()
      xsc_eth_wq_destroy()

This frees the CQ buffer while the firmware CQ may still point at it.

The same question applies to -ETIMEDOUT from xsc_cmd_exec() in
xsc_create_cq() and xsc_core_eth_create_qp(). The command may already
have reached firmware, but the timeout is returned as an ordinary failure
and the caller frees the ring.

Elsewhere the driver handles this by leaking the ring:
xsc_create_map_eq() does so on -ETIMEDOUT and on rollback failure, as do
xsc_destroy_unmap_eq() and, later in the series, xsc_eth_close_cq().
Should these helpers report this condition so the caller can do the same?

It isn't clear whether the device actually writes to an orphaned CQ with
no attached QP.

> +
> +int xsc_core_eth_destroy_cq(struct xsc_core_device *xdev,
> +			    struct xsc_core_cq *xcq)
> +{
> +	struct xsc_cq_table *table = &xdev->cq_table;
> +	struct xsc_core_cq *tmp;
> +	int err;
> +
> +	spin_lock_irq(&table->lock);
> +	tmp = radix_tree_delete(&table->tree, xcq->cqn);
> +	spin_unlock_irq(&table->lock);
> +	if (!tmp) {
> +		err = -ENOENT;
> +		goto err_delete_cq;
> +	}
> +
> +	if (tmp != xcq) {
> +		err = -EINVAL;
> +		goto err_delete_cq;
> +	}

[Severity: Low]
This isn't a bug with the callers in this series as far as I can tell,
but the identity check runs after radix_tree_delete(). If tmp != xcq, a
different live CQ has already been unlinked and is never re-inserted. The
function then returns without DESTROY_CQ, synchronize_rcu() or the
refcount drain.

xsc_core_destroy_resource_common() in qp.c has no tmp == qp check at all.
It drops the caller's qp reference even if the removed entry was a
different object.

A mismatch needs destroy to follow a create that failed with -EEXIST, or
firmware to hand out a duplicate live id. Neither happens with the eth
driver at the end of the series. Would it make sense to do
radix_tree_lookup(), compare, and only then delete?

[ ... ]

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c b/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c
> index 720523996b968..236e9d2276a3d 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c

[ ... ]

> @@ -52,8 +54,63 @@ static void eq_update_ci(struct xsc_eq *eq, int arm)
>  	xsc_update_eq_ci(eq->dev, eq->eqn, eq->cons_index, arm);
>  }
>  
> +static void xsc_cq_completion(struct xsc_core_device *xdev, u32 cqn)
> +{

[ ... ]

> +	if (!cq->comp)
> +		pci_err(xdev->pdev, "cq->comp is NULL\n");
> +	else
> +		cq->comp(cq);

[Severity: Low]
This isn't a bug, but this pci_err() runs in hardirq context with no rate
limit. The "bogus CQ" message just above uses dev_err_ratelimited().

The same pattern appears in xsc_eq_cq_event() ("cq->event is NULL") and in
xsc_qp_event() ("qp->event is NULL").

The eth driver later in the series always sets these callbacks before
publishing the objects, so these branches shouldn't be reachable today.
Could they use dev_err_ratelimited() for consistency?

[ ... ]

> @@ -63,6 +120,32 @@ static int xsc_eq_int(struct xsc_eq *eq)
>  		 * checked the ownership bit.
>  		 */
>  		dma_rmb();
> +		switch (eqe->type) {
> +		case XSC_EVENT_TYPE_COMP:
> +		case XSC_EVENT_TYPE_INTERNAL_ERROR:
> +			queue_id = FIELD_GET(XSC_EQE_QUEUE_ID_MASK,
> +					     le16_to_cpu(eqe->queue_id_data));
> +			cqn = queue_id;
> +			xsc_cq_completion(xdev, cqn);
> +			break;

[Severity: Low]
Is XSC_EVENT_TYPE_INTERNAL_ERROR meant to be handled as an ordinary
completion here?

xsc_cq_completion() only calls cq->comp(). For the eth driver later in the
series that is xsc_eth_comp(), which just calls napi_schedule().

enum xsc_event lists INTERNAL_ERROR with the other error types, and struct
xsc_core_cq has a separate event(cq, enum xsc_event) callback. Even so, an
internal error never reaches cq->event() or qp->event() and is never
logged. If the queue id in such an EQE isn't a CQN, this either schedules
NAPI on an unrelated CQ or prints the "bogus CQ" message.

If this is a hardware convention, could a comment or the commit message
say so? If not, should these events go through xsc_eq_cq_event(), or at
least be logged?

[ ... ]

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/qp.c b/drivers/net/ethernet/yunsilicon/xsc/pci/qp.c
> new file mode 100644
> index 0000000000000..b0027b13f7b6a
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/qp.c
> @@ -0,0 +1,181 @@

[ ... ]

> +int xsc_core_eth_modify_qp_status(struct xsc_core_device *xdev,
> +				  u32 qpn, u16 opcode)
> +{
> +	struct xsc_modify_qp_mbox_out out = {};
> +	struct xsc_modify_qp_mbox_in in = {};
> +	int ret;
> +
> +	in.hdr.opcode = cpu_to_be16(opcode);
> +	in.qpn = cpu_to_be32(qpn);
> +	in.no_need_wait = 1;

[Severity: Low]
This isn't a bug with the callers later in the series, but the new
exported CQ/QP API has a few rough edges.

The two object types are shaped quite differently.
xsc_core_eth_create_cq() and xsc_core_eth_destroy_cq() bundle the
firmware CREATE_CQ/DESTROY_CQ command with cq_table registration and
the RCU/refcount drain, and take the object before (in, insize).

For QPs the firmware commands are separate functions
(xsc_core_eth_create_qp() and xsc_core_eth_destroy_qp()). Table
registration and the drain live in xsc_core_create_resource_common()
and xsc_core_destroy_resource_common(). The output qpn also comes after
(in, insize). Is there a reason the two can't follow the same pattern?

None of the eight new exports document their contract, unlike
xsc_irq_event_register() and xsc_irq_event_unregister() right below
them. A caller has to know three things:

- xcq->comp, xcq->event, qp->qpn and qp->event must be set before the
  object is inserted, because an EQE can look it up immediately.
- The destroy helpers sleep in synchronize_rcu() and
  wait_for_completion().
- Destroy must finish before the embedding object is freed.

Could kernel-doc or a comment in xsc_core.h spell that out?

xsc_core_destroy_resource_common() takes table->lock with
spin_lock_irqsave(), but then sleeps unconditionally in
wait_for_completion(&qp->free). So it can only be called from process
context with interrupts enabled. The irqsave variant suggests it is
safe from atomic context. xsc_core_create_resource_common() and
xsc_core_eth_destroy_cq() both use spin_lock_irq(). Should this one use
spin_lock_irq() as well?

struct xsc_core_qp and struct xsc_core_cq use a plain atomic_t
refcount with atomic_set(), atomic_inc() and atomic_dec_and_test().
Would refcount_t work here instead? It saturates and warns on underflow
or on an increment from zero. That would catch an unbalanced destroy or
an event handler that takes a reference after the drain has started.

[ ... ]

> +int xsc_core_eth_destroy_qp(struct xsc_core_device *xdev, u32 qpn)
> +{
> +	struct xsc_destroy_qp_mbox_out out;
> +	struct xsc_destroy_qp_mbox_in in;
> +	int err;
> +
> +	err = xsc_core_eth_modify_qp_status(xdev, qpn, XSC_CMD_OP_2RST_QP);
> +	if (err) {
> +		pci_err(xdev->pdev, "failed to set sq%u status=rst, err=%d\n",
> +			qpn, err);
> +		return err;
> +	}

[Severity: Medium]
What happens to the firmware QP if the 2RST transition fails transiently?

xsc_cmd_status_to_err() maps the QP flush statuses to retryable codes:

	case XSC_CMD_STAT_QP_FLUSH_BUSY:
		return -EBUSY;
	case XSC_CMD_STAT_QP_FLUSH_PENDING:
		return -EAGAIN;

xsc_core_eth_modify_qp_status() also sets no_need_wait = 1, so firmware
may report that a flush is still in progress rather than wait for it.

In that case this function returns without sending XSC_CMD_OP_DESTROY_QP,
and nothing retries. Doesn't that leave the QP allocated in firmware in
its previous state? Later in the series that is RTS, after
xsc_eth_modify_qps_channel().

At the end of the series the path is:

ndo_stop
  xsc_eth_sw_deinit()
    xsc_eth_close_channel()
      xsc_eth_close_qp_rq()/xsc_eth_close_qp_sq()
        xsc_core_eth_destroy_qp()

The caller has already removed the QP from the dispatch tree with
xsc_core_destroy_resource_common(), so its events are lost too.

The eth callers check the error and leak the WQ buffer, page_pool and
in-flight skbs. I didn't find a path where the device DMAs into freed
memory.

xsc_core_eth_destroy_cq() has a similar ordering problem. The CQ is
removed from the tree and its references drained before DESTROY_CQ is
known to have succeeded, so firmware and driver state diverge if that
command fails.

Should the 2RST step retry on -EAGAIN/-EBUSY, or should DESTROY_QP still
be attempted?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
