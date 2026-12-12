Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084669;
	b=uZR/U9pvohr1rgH4LYsOCtt9+etsowR954GUt/IeJrVnE28iQ+J8UZRV7mpsbCRsJT0J
	 ELmj8vVa1QNiJif0dFQvbGRrpg4b8gO/+d/r9GRcaUUlZtBXGkLrR5anULWe1QMVNtI7C
	 YoojJwirmTqcu9g7TcF23WDSxmiqaNQ+F8H0jKdMXgHNttui/FzVh4+ESppwnMELHdKZe
	 74XMuRTndi0FO1bQqBTh4ZjdpZ+3439OKy+F8uX2EEg74zFF7uWTe9D69LGHbLvB6QZ/4
	 c8wg8KfqMVmCuEA1/NUEbvekZ3KTzg4+I8Jj0ZPYeqbcHPw10P6JAcapMiiPSASnNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084669;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1RdcY9XbcoJ1ys+pX0nSOP8zuFG2bVHDeXn6tsAjPBg=;
	b=S15kwlFcLBAAGcoB3Nt5NJ5kuhzb7lXzviLmSp6mxoo/+wH1Qv4rkisLAULjUcLtWnUS
	 cvtG87zC8eey9QW4BkgUM6FMkWf/n6RdP9OSf50eJzKrS9EkNVJFq/xDkUCkcZjkpJnTZ
	 DT908eYNRAPkHDcW9nqEvesnejR4CoYsHfQTg0zAtzE93+ohrZFRt7k70vwvcTvwcFPJD
	 x5J7uPA84hJzFI8CL8XC6gzGsi0XDSkOsJY7Ue9WtOSuePp0oRXNfDFQ+nni2u+iNzxxz
	 pVeTI4h3/Cegp8MjI0kk1CnbjQeNfaGfzvsvjlM8rGHKZG6s1Ko+M5pTBnqffe3Dbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aidfJMOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48BA606A33F
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aidfJMOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15231F01565;
	Sat, 12 Dec 2026 14:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084668;
	bh=1RdcY9XbcoJ1ys+pX0nSOP8zuFG2bVHDeXn6tsAjPBg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aidfJMOn1QEjTClt4uYyiKveuiAOBEVknBmsc3ev7w78wRy7o3EKy3LrqO3h7gADx
	 cANOIHKeCnR2gNNLnx96jkQ8E4yQtL+1dVuBpYmZinj58Cq1fFRljvoAyEuISczX1C
	 H4dJW22+xvMcKHcFK66rLkTsZYRvw8TGzhZbCM2KwzQefqVwV0NfpU4Hk01zjxUV7d
	 qcfplyxfLKDCdBM8souHLalbDI7D01MUkwvfcFrIRrL5YVY+hbUsMb3+TdbnzbIm4h
	 swSz/7HAcuSaLlUfhIar8hLReha8n6R+WoqmCEsRVolAK4y4TvJ6tMaDVhUrIihTUw
	 onciEBrZdC2rg==
Subject: Re: [PATCH v3 05/11] net/xsc: add event queues and MSI-X
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:07 +0000
Message-ID: <179708466751.3148.16571710032844011466@kernel.org>
In-Reply-To: <20261208120505.692010-6-tianx@yunsilicon.com>
References: <20261208120505.692010-6-tianx@yunsilicon.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xsc_irq_eq_create()
  (drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c) ends by sending…
- [Medium] net/xsc: missing release-acquire ordering on
  link_event_handler
- [Medium] net/xsc: xsc_irq_eq_destroy() and event_wq expose cmd.c slot
  reuse races
- [Medium] net/xsc: leak of EQ DMA rings and page_list on
  CREATE_EQ/DESTROY_EQ errors
- [Low] net/xsc: deprecated create_singlethread_workqueue() in
  xsc_irq_eq_create()

--

net/xsc: add event queues and MSI-X

This commit brings up the async and completion event queues for the xsc
PCI driver, together with their MSI-X vectors. Port events are delivered
on a dedicated vector and handled from a driver-owned workqueue in process
context.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c b/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
> new file mode 100644
> index 0000000000000..2876808475890
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
> @@ -0,0 +1,347 @@

[ ... ]

> +static int xsc_cmd_enable_msix(struct xsc_core_device *xdev)
> +{
> +	struct xsc_msix_table_info_mbox_out out = {};
> +	struct xsc_msix_table_info_mbox_in in = {};
> +	int err;
> +
> +	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_ENABLE_MSIX);

[ ... ]

> +int xsc_irq_eq_create(struct xsc_core_device *xdev)
> +{

[ ... ]

> +	err = xsc_cmd_enable_msix(xdev);
> +	if (err) {
> +		pci_err(xdev->pdev, "xsc_cmd_enable_msix failed %d.\n", err);
> +		goto err_free_irq_event;
> +	}
> +	return 0;

[Severity: Medium]
xsc_create_map_eq() deliberately skips xsc_buf_free() when CREATE_EQ
times out or when the rollback DESTROY_EQ fails. xsc_destroy_unmap_eq()
does the same when DESTROY_EQ fails.

The callers then drop the only reference to the buffer.
alloc_comp_eqs() and free_comp_eqs() kfree(eq) immediately. Nothing
ever returns to the async EQ embedded in eq_table either. So the
coherent ring is leaked for good, not just until the device is
quiesced.

Two things suggest the leak is avoidable.

First, a 1024-entry completion EQ is 8 KiB. On 4K pages that is over
max_direct, so xsc_buf_alloc() also kcalloc()s eq->buf.page_list.
That array is CPU-only bookkeeping. Only the DMA addresses go into
in->pas[], so leaking page_list gives no protection against device
writes.

Second, every path that reaches these error cases is either probe
unwind out of xsc_pci_init() or removal through xsc_pci_fini(). Both
then go on to xsc_cmd_cleanup(), which calls pci_clear_master() so
that the timed-out command buffers can be reclaimed. The EQ rings
could be freed safely at that point too.

This isn't limited to one EQ either. Once one command times out,
cmd->cmd_status stays at XSC_CMD_STATUS_TIMEDOUT and every later
xsc_cmd_exec() returns -ETIMEDOUT. During teardown every remaining EQ
then fails DESTROY_EQ and leaks its ring. With CONFIG_DMA_API_DEBUG
this should also warn about outstanding coherent allocations when the
driver unbinds.

Could EQs whose firmware teardown failed be kept on a list, with their
buffers freed after pci_clear_master() in xsc_cmd_cleanup()?
Alternatively, could the firmware destroy be split from xsc_buf_free()
so the buffers are released once bus mastering is off?

[ ... ]

> +void xsc_irq_eq_destroy(struct xsc_core_device *xdev)
> +{
> +	free_comp_eqs(xdev);
> +	xsc_stop_eqs(xdev);
> +
> +	/* xsc_free_irq() disables and synchronises the event IRQ, so no new
> +	 * work can be queued once this returns.
> +	 */
> +	xsc_free_irq_for_event(xdev);
> +	destroy_workqueue(xdev->event_wq);
> +	xdev->event_wq = NULL;
> +	xsc_free_irq_vectors(xdev);
> +}

[Severity: Medium]
This teardown order doesn't match the unwind order in
xsc_irq_eq_create(). free_comp_eqs() and xsc_stop_eqs() both send
DESTROY_EQ through xsc_cmd_exec(), but the event IRQ and event_wq are
only torn down after them. A link event during removal can therefore
run xsc_event_work(), which issues QUERY_EVENT_TYPE through
xsc_cmd_exec() while the EQ teardown is still sending commands.

This patch adds the first asynchronous xsc_cmd_exec() caller. With
the netdev operations later in the series it will also run alongside
other commands outside teardown. The cmd.c code from earlier in the
series doesn't look ready for concurrent callers.

First, _xsc_cmd_exec() tests cmd->cmd_status against
XSC_CMD_STATUS_TIMEDOUT without a lock, before it allocates and calls
xsc_cmd_invoke(). On a timeout, xsc_cmd_invoke() leaves the entry in
cmd->ent_arr[idx] so that xsc_cmd_cleanup() can free it later.

If the firmware then completes that command late,
xsc_cmd_comp_handler() calls xsc_free_ent() and up(&cmd->sem) but
leaves cmd->ent_arr[idx] set. A second caller that already got past
the cmd_status test can then get the same idx from xsc_alloc_ent()
and overwrite cmd->ent_arr[idx]. That leaks the timed-out entry, its
in/out messages and their mailbox blocks from the DMA pool.

Second, xsc_cmd_comp_handler() reads cmd->cmd_entry_mask and
cmd->ent_arr[idx] without cmd->alloc_lock. It releases the slot bit
via xsc_free_ent() before the waiter clears cmd->ent_arr[idx]. Also,
xsc_cmd_invoke() drops alloc_lock between xsc_alloc_ent() and storing
the new entry.

Suppose a duplicate or spurious completion for idx arrives in that
window. Both checks pass, and the handler writes ent->out, ent->ret
and ent->done of an entry that its waiter is freeing.

Should xsc_irq_eq_destroy() free the event IRQ and destroy event_wq
first, as the error path in xsc_irq_eq_create() does?

Separately, could cmd.c make the cmd_status, cmd_entry_mask and
ent_arr transitions under alloc_lock? That would also allow keeping a
timed-out slot reserved, and clearing ent_arr[idx] before its bit is
released.

[Severity: Medium]

The last thing xsc_irq_eq_create() does is send XSC_CMD_OP_ENABLE_MSIX to
the firmware. Does anything on the teardown path undo that?

xsc_irq_eq_destroy() destroys the EQs, frees the event IRQ and calls
pci_free_irq_vectors(). xsc_pci_fini() does not send
XSC_CMD_OP_FUNCTION_RESET or any other quiesce command. FUNCTION_RESET is
sent only from xsc_pci_init() at probe. The command set also doesn't seem
to have a disable command to pair with ENABLE_MSIX.

On the host side, freeing the vectors turns legacy INTx back on:

xsc_irq_eq_destroy()
  xsc_free_irq_vectors()
    pci_free_irq_vectors()
      pci_disable_msix()
        pci_msix_shutdown()
          pci_intx_for_msi(dev, 1);

So after unbind, the host has no MSI-X vectors and INTx is unmasked. The
firmware, though, still has MSI-X event reporting enabled and its link
event source live. pci_disable_device() clears bus mastering, which stops
MSI-X writes but does not stop INTx.

Suppose the function asserts INTx when the firmware raises a later event,
such as a link change after unbind. Could that interrupt go unhandled and
trip the "nobody cared" detection, which disables a possibly shared line?
The source doesn't show whether the device falls back to INTx in this
state, so this depends on firmware behaviour.

Could the function be quiesced on teardown, for example by sending
FUNCTION_RESET from xsc_pci_fini() before the vectors are freed?

[ ... ]

> @@ -0,0 +1,347 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + * Copyright (c) 2013-2016, Mellanox Technologies. All rights reserved.
> + */
> +
> +#include <linux/export.h>
> +#include <linux/interrupt.h>
> +#include <linux/irqdomain.h>
> +#include <linux/module.h>
> +#include <linux/msi.h>
> +#include <linux/slab.h>
> +
> +#include "common/xsc_cmd.h"
> +#include "common/xsc_core.h"
> +#include "eq.h"
> +#include "pci_irq.h"
> +
> +enum {
> +	XSC_COMP_EQ_SIZE = 1024,
> +};
> +
> +static void xsc_free_irq(struct xsc_core_device *xdev, unsigned int vector)
> +{
> +	unsigned int irqn = pci_irq_vector(xdev->pdev, vector);
> +
> +	disable_irq(irqn);
> +	free_irq(irqn, xdev);
> +}
> +
> +static int xsc_alloc_irq_vectors(struct xsc_core_device *xdev)
> +{
> +	struct xsc_eq_table *table = &xdev->eq_table;
> +	int nvec = xdev->caps.msix_num;
> +	int nvec_base;
> +	int err;
> +
> +	nvec_base = XSC_EQ_VEC_COMP_BASE;
> +	if (nvec <= nvec_base) {
> +		pci_err(xdev->pdev, "failed to alloc irq vector(%d)\n", nvec);
> +		return -ENOMEM;
> +	}
> +
> +	xdev->irq_info = kcalloc(nvec, sizeof(*xdev->irq_info), GFP_KERNEL);
> +	if (!xdev->irq_info)
> +		return -ENOMEM;
> +
> +	nvec = pci_alloc_irq_vectors(xdev->pdev, nvec_base + 1, nvec,
> +				     PCI_IRQ_MSIX);
> +	if (nvec < 0) {
> +		err = nvec;
> +		goto err_free_irq_info;
> +	}
> +
> +	table->eq_vec_comp_base = nvec_base;
> +	table->num_comp_vectors = nvec - nvec_base;
> +	/*
> +	 * caps.msix_base is the start of this function's slice in the
> +	 * firmware's own vector numbering space.  EQ setup reports
> +	 * msix_vec_base + vecidx to the firmware, while the host IRQ is
> +	 * requested on MSI-X table entry vecidx; the firmware translates
> +	 * back to the host table entry.
> +	 */
> +	xdev->msix_vec_base = xdev->caps.msix_base;
> +
> +	return 0;
> +
> +err_free_irq_info:
> +	kfree(xdev->irq_info);
> +	xdev->irq_info = NULL;
> +	return err;
> +}
> +
> +static void xsc_free_irq_vectors(struct xsc_core_device *xdev)
> +{
> +	pci_free_irq_vectors(xdev->pdev);
> +	kfree(xdev->irq_info);
> +	xdev->irq_info = NULL;
> +}
> +
> +/* @vector is the completion-EQ index within the comp EQ list, not the
> + * absolute MSI-X table entry.
> + */
> +int xsc_core_vector2eqn(struct xsc_core_device *xdev, int vector, u32 *eqn,
> +			unsigned int *irqn)
> +{
> +	struct xsc_eq_table *table = &xdev->eq_table;
> +	struct xsc_eq *eq, *n;
> +	int err = -ENOENT;
> +
> +	spin_lock(&table->lock);
> +	list_for_each_entry_safe(eq, n, &table->comp_eqs_list, list) {
> +		if (eq->index == vector) {
> +			*eqn = eq->eqn;
> +			*irqn = eq->irqn;
> +			err = 0;
> +			break;
> +		}
> +	}
> +	spin_unlock(&table->lock);
> +
> +	return err;
> +}
> +EXPORT_SYMBOL_GPL(xsc_core_vector2eqn);
> +
> +static void free_comp_eqs(struct xsc_core_device *xdev)
> +{
> +	struct xsc_eq_table *table = &xdev->eq_table;
> +	struct xsc_eq *eq, *n;
> +
> +	spin_lock(&table->lock);
> +	list_for_each_entry_safe(eq, n, &table->comp_eqs_list, list) {
> +		list_del(&eq->list);
> +		spin_unlock(&table->lock);
> +		xsc_destroy_unmap_eq(xdev, eq);
> +		kfree(eq);
> +		spin_lock(&table->lock);
> +	}
> +	spin_unlock(&table->lock);
> +}
> +
> +static int alloc_comp_eqs(struct xsc_core_device *xdev)
> +{
> +	struct xsc_eq_table *table = &xdev->eq_table;
> +	char name[XSC_MAX_IRQ_NAME];
> +	struct xsc_eq *eq;
> +	int ncomp_vec;
> +	u32 nent;
> +	int err;
> +	int i;
> +
> +	INIT_LIST_HEAD(&table->comp_eqs_list);
> +	ncomp_vec = table->num_comp_vectors;
> +	nent = XSC_COMP_EQ_SIZE;
> +
> +	for (i = 0; i < ncomp_vec; i++) {
> +		eq = kzalloc_obj(*eq, GFP_KERNEL);
> +		if (!eq) {
> +			err = -ENOMEM;
> +			goto err_free;
> +		}
> +
> +		snprintf(name, XSC_MAX_IRQ_NAME, "xsc_comp%d", i);
> +		err = xsc_create_map_eq(xdev, eq,
> +					i + table->eq_vec_comp_base,
> +					nent, name);
> +		if (err) {
> +			kfree(eq);
> +			goto err_free;
> +		}
> +
> +		eq->index = i;
> +		spin_lock(&table->lock);
> +		list_add_tail(&eq->list, &table->comp_eqs_list);
> +		spin_unlock(&table->lock);
> +	}
> +
> +	return 0;
> +
> +err_free:
> +	free_comp_eqs(xdev);
> +	return err;
> +}
> +
> +/*
> + * Handle an asynchronous event. This runs on the PCI layer's own workqueue,
> + * so it outlives any auxiliary driver: the driver only ever registers a
> + * callback here, and the memory this touches belongs to xsc_core_device
> + * rather than to the eth private area.
> + */
> +static void xsc_event_work(struct work_struct *work)
> +{
> +	struct xsc_core_device *xdev = container_of(work, struct xsc_core_device,
> +						    event_work);
> +	struct xsc_event_query_type_mbox_out out = {};
> +	struct xsc_event_query_type_mbox_in in = {};
> +	u8 event;
> +	int err;
> +
> +	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_QUERY_EVENT_TYPE);
> +
> +	err = xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
> +	if (err) {
> +		pci_err(xdev->pdev, "failed to query event type, err=%d\n", err);
> +		return;
> +	}
> +
> +	event = out.ctx.resp_cmd_type;
> +	while (event) {
> +		if (event & XSC_CMD_EVENT_RESP_CHANGE_LINK) {
> +			void (*handler)(void *xdev);
> +
> +			handler = READ_ONCE(xdev->link_event_handler);
> +			if (handler)
> +				handler(xdev);
> +			event &= ~XSC_CMD_EVENT_RESP_CHANGE_LINK;
> +		} else {
> +			pci_dbg(xdev->pdev, "unknown event cmdtype=0x%x\n",
> +				out.ctx.resp_cmd_type);
> +			event = 0;
> +		}
> +	}
> +}
> +
> +static irqreturn_t xsc_event_handler(int irq, void *arg)
> +{
> +	struct xsc_core_device *xdev = arg;
> +
> +	queue_work(xdev->event_wq, &xdev->event_work);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +/*
> + * Register the link event callback.
> + *
> + * The events are dispatched from the PCI layer's own workqueue, so the
> + * client must not touch xdev->event_wq itself.
> + */
> +void xsc_irq_event_register(struct xsc_core_device *xdev,
> +			    void (*handler)(void *xdev))
> +{
> +	WRITE_ONCE(xdev->link_event_handler, handler);
> +}
> +EXPORT_SYMBOL_GPL(xsc_irq_event_register);
> +
> +/*
> + * Detach the callback and wait for an event that is already in flight to
> + * finish with it, in the same way free_irq() both unregisters and waits.
> + * Must be called before the caller frees whatever its handler dereferences.
> + * Safe to call when no handler is registered.
> + */
> +void xsc_irq_event_unregister(struct xsc_core_device *xdev)
> +{
> +	WRITE_ONCE(xdev->link_event_handler, NULL);
> +
> +	flush_workqueue(xdev->event_wq);
> +}
> +EXPORT_SYMBOL_GPL(xsc_irq_event_unregister);
> +
> +static int xsc_request_irq_for_event(struct xsc_core_device *xdev)
> +{
> +	snprintf(xdev->irq_info[XSC_VEC_CMD_EVENT].name, XSC_MAX_IRQ_NAME,
> +		 "%s@pci:%s", "xsc_eth_event", pci_name(xdev->pdev));
> +	return request_irq(pci_irq_vector(xdev->pdev, XSC_VEC_CMD_EVENT),
> +			   xsc_event_handler, 0,
> +			   xdev->irq_info[XSC_VEC_CMD_EVENT].name, xdev);
> +}
> +
> +static void xsc_free_irq_for_event(struct xsc_core_device *xdev)
> +{
> +	xsc_free_irq(xdev, XSC_VEC_CMD_EVENT);
> +}
> +
> +static int xsc_cmd_enable_msix(struct xsc_core_device *xdev)
> +{
> +	struct xsc_msix_table_info_mbox_out out = {};
> +	struct xsc_msix_table_info_mbox_in in = {};
> +	int err;
> +
> +	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_ENABLE_MSIX);
> +
> +	err = xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
> +	if (err) {
> +		pci_err(xdev->pdev, "xsc_cmd_exec enable msix failed %d\n",
> +			err);
> +		return err;
> +	}
> +
> +	return 0;
> +}
> +
> +int xsc_irq_eq_create(struct xsc_core_device *xdev)
> +{
> +	int err;
> +
> +	spin_lock_init(&xdev->eq_table.lock);
> +
> +	err = xsc_alloc_irq_vectors(xdev);
> +	if (err) {
> +		pci_err(xdev->pdev, "enable msix failed, err=%d\n", err);
> +		goto err_out;
> +	}
> +
> +	err = xsc_start_eqs(xdev);
> +	if (err) {
> +		pci_err(xdev->pdev, "failed to start EQs, err=%d\n", err);
> +		goto err_free_irq_vectors;
> +	}
> +
> +	err = alloc_comp_eqs(xdev);
> +	if (err) {
> +		pci_err(xdev->pdev, "failed to alloc comp EQs, err=%d\n", err);
> +		goto err_stop_eqs;
> +	}
> +
> +	xdev->event_wq = create_singlethread_workqueue("xsc_event");

[Severity: Low]
create_singlethread_workqueue() is one of the create_*workqueue()
wrappers that Documentation/core-api/workqueue.rst marks as deprecated
and scheduled for removal. New drivers shouldn't add callers.

It also expands to alloc_ordered_workqueue() with __WQ_LEGACY |
WQ_MEM_RECLAIM. WQ_MEM_RECLAIM makes init_rescuer() spawn a dedicated
rescuer kthread for every probed function.

Nothing this workqueue runs is on the memory reclaim path.
xsc_event_work() only issues a QUERY_EVENT_TYPE mailbox command, and
xsc_cmd_exec() allocates with GFP_KERNEL along the way. The link
callback added later in the series only updates carrier state.

Could this be alloc_ordered_workqueue("xsc_event", 0) instead? If
WQ_MEM_RECLAIM really is needed, it would be better to pass it
explicitly and say why.

> +	if (!xdev->event_wq) {
> +		pci_err(xdev->pdev, "failed to create event workqueue\n");
> +		err = -ENOMEM;
> +		goto err_free_comp_eqs;
> +	}
> +	INIT_WORK(&xdev->event_work, xsc_event_work);
> +
> +	err = xsc_request_irq_for_event(xdev);
> +	if (err) {
> +		pci_err(xdev->pdev, "failed to request irq for event, err=%d\n",
> +			err);
> +		goto err_destroy_event_wq;
> +	}
> +
> +	err = xsc_cmd_enable_msix(xdev);
> +	if (err) {
> +		pci_err(xdev->pdev, "xsc_cmd_enable_msix failed %d.\n", err);
> +		goto err_free_irq_event;
> +	}
> +	return 0;
> +
> +err_free_irq_event:
> +	xsc_free_irq_for_event(xdev);
> +err_destroy_event_wq:
> +	destroy_workqueue(xdev->event_wq);
> +	xdev->event_wq = NULL;
> +err_free_comp_eqs:
> +	free_comp_eqs(xdev);
> +err_stop_eqs:
> +	xsc_stop_eqs(xdev);
> +err_free_irq_vectors:
> +	xsc_free_irq_vectors(xdev);
> +err_out:
> +	return err;
> +}
> +
> +void xsc_irq_eq_destroy(struct xsc_core_device *xdev)
> +{
> +	free_comp_eqs(xdev);
> +	xsc_stop_eqs(xdev);
> +
> +	/* xsc_free_irq() disables and synchronises the event IRQ, so no new
> +	 * work can be queued once this returns.
> +	 */
> +	xsc_free_irq_for_event(xdev);
> +	destroy_workqueue(xdev->event_wq);
> +	xdev->event_wq = NULL;
> +	xsc_free_irq_vectors(xdev);
> +}

[Severity: Medium]
xsc_irq_eq_create() requests the event vector and sends ENABLE_MSIX
from xsc_pci_init(). That happens before any client probes, so
xsc_event_work() can already be running on another CPU when a client
calls xsc_irq_event_register().

The callback is published here with WRITE_ONCE() and read in
xsc_event_work() with READ_ONCE(). handler(xdev) then dereferences
client state reached through xdev. Later in the series that state is
xdev->eth_priv and adapter->state_lock, which xsc_eth_probe() sets up
with mutex_init() before it registers the handler.

Neither side orders those accesses. Loading the function pointer and
loading xdev->eth_priv are linked only by a control dependency, and a
control dependency does not order later loads. On arm64, powerpc or
riscv, couldn't the worker see the new handler together with a stale
eth_priv, or a mutex that has not been initialised yet?

Every client will rely on this exported API. Would it be better to
use smp_store_release() in xsc_irq_event_register() and
smp_load_acquire() in xsc_event_work()? Then callers would not each
need to supply their own barriers.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
