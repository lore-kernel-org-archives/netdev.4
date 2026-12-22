Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927929;
	b=PdpZ4grMtSsPLekgyDsJjotJ/NqEwQPDyDy1ZgqkCb1yzV489IQZeP+hdFG8cxxyw50N
	 PSmkjNTjl+tFF1VZXm2FOW0/SYabMZSGIQim9jo41y6xsAO7tSMSDrntkOtTNsIEgh6gA
	 9XWaA4mC/z9aUOSVtawWKyAAOO+KKVKnHIgQ3ha6dCtCVUAeZit3jMUgK3LB1hVl08/UT
	 gWrSqbgiF/v767zwXRM8c9PnrVhWJULQIDOc+xeaXfVceIN2HDO/u8ya/Z0DH+dBXBZW0
	 FxhL6A+siExe4c9y63MQyhi4EkAZWTmiMx3G4xEJajqwTJM45Dy9fJke5s7jbUh8vTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927929;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:
	 Content-Transfer-Encoding:User-Agent:Cc:Content-Type:
	 X-Lms-Return-Path:Date:X-Original-From:References:Received:
	 In-Reply-To:From:Mime-Version:To;
	bh=u11BbipWB9NS/h/9u6ZvT8zxlpMQRT44NPW51SWV3V0=;
	b=pmR6rx8rg6lnJ1eCpBpE+ChxzoGkpAZRifXe6FC+J51KlTGW/Hqv2ip/HPjLOHixmD0F
	 FAO8OylR0Q2Fqmp6FOqWu97zDAPNUlmYiKgmmo7vC8BEP+nkpgObtMwqpI02sFcSTuKmN
	 Kqd8INwK/CGlWi5qSfArdXX5SFlA9uEuU7fMjZ4mky89eCV2/vTTvk8ztXgmsTcVPi2Jt
	 8H1HyP2g30E482cyAOVPAFvd6QxDi1RHJIU0HD9LNW+uSmpmaMggv6+aOOjUMXFhEE1og
	 QpJJD2QxarbljChe4/dWm7Zi5UUDNfIiPA4vn5RGRZOb+k/r7Wu96s21xH2Wm1diz3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=HnVM3Z+X;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285AD606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=HnVM3Z+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797927916; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=u11BbipWB9NS/h/9u6ZvT8zxlpMQRT44NPW51SWV3V0=;
 b=HnVM3Z+XaIPUoeoLe1kV+4jGdB+HEpSHtybGh0WP4JxcBp9f24UL0T3qmo5KGJmNf6IrIj
 GNlceDb7+iC5LU2LjEAvezQkCif2h3lAzVxTlhxqRcPF2XTQdEXXe4yLcUQcbKOzxGF7gb
 L/8Kk/jhgYIcg8DVmtkdI6L9lkYM1H0O1vZ4EZxcHwLoY5GvWMrZdYajbUXgqg/LtozYpe
 7ywpS17a4lmqAmIHQAal4NJtSOkNF3bIb+T4QJEqGGCUOrJSeaPnS6/eOWyPhTZ16FDRTC
 xJJgOR+YCuMPH5AbzA2rUC3lESVl+bkso0sp3RQAHKHWEc2c8XA0yt8wIjkqRg==
Subject: Re: [PATCH v3 05/11] net/xsc: add event queues and MSI-X
Message-Id: <c95a4f84-85c4-4ab4-9af9-3e5af1f59cae@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
User-Agent: Mozilla Thunderbird
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b2a33ea+8d67ca+vger.kernel.org+tianx@yunsilicon.com>
Date: Tue, 22 Dec 2026 16:23:05 +0800
X-Original-From: Xin Tian <tianx@yunsilicon.com>
References: <20261208120505.692010-6-tianx@yunsilicon.com> <179708466751.3148.16571710032844011466@kernel.org>
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 16:25:13 +0800
In-Reply-To: <179708466751.3148.16571710032844011466@kernel.org>
From: "Xin Tian" <tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: <netdev-bot+sashiko@kernel.org>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 4 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsc_irq_eq_create()
>    (drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c) ends by sending=E2=
=80=A6
> - [Medium] net/xsc: missing release-acquire ordering on
>    link_event_handler
> - [Medium] net/xsc: xsc_irq_eq_destroy() and event_wq expose cmd.c slot
>    reuse races
> - [Medium] net/xsc: leak of EQ DMA rings and page_list on
>    CREATE_EQ/DESTROY_EQ errors
> - [Low] net/xsc: deprecated create_singlethread_workqueue() in
>    xsc_irq_eq_create()
>
> --
>
> net/xsc: add event queues and MSI-X
>
> This commit brings up the async and completion event queues for the xsc
> PCI driver, together with their MSI-X vectors. Port events are delivered
> on a dedicated vector and handled from a driver-owned workqueue in proces=
s
> context.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c b/drivers=
/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
>> new file mode 100644
>> index 0000000000000..2876808475890
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
>> @@ -0,0 +1,347 @@
> [ ... ]
>
>> +static int xsc_cmd_enable_msix(struct xsc_core_device *xdev)
>> +{
>> +	struct xsc_msix_table_info_mbox_out out =3D {};
>> +	struct xsc_msix_table_info_mbox_in in =3D {};
>> +	int err;
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_ENABLE_MSIX);
> [ ... ]
>
>> +int xsc_irq_eq_create(struct xsc_core_device *xdev)
>> +{
> [ ... ]
>
>> +	err =3D xsc_cmd_enable_msix(xdev);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "xsc_cmd_enable_msix failed %d.\n", err);
>> +		goto err_free_irq_event;
>> +	}
>> +	return 0;
> [Severity: Medium]
> xsc_create_map_eq() deliberately skips xsc_buf_free() when CREATE_EQ
> times out or when the rollback DESTROY_EQ fails. xsc_destroy_unmap_eq()
> does the same when DESTROY_EQ fails.
>
> The callers then drop the only reference to the buffer.
> alloc_comp_eqs() and free_comp_eqs() kfree(eq) immediately. Nothing
> ever returns to the async EQ embedded in eq_table either. So the
> coherent ring is leaked for good, not just until the device is
> quiesced.
>
> Two things suggest the leak is avoidable.
>
> First, a 1024-entry completion EQ is 8 KiB. On 4K pages that is over
> max_direct, so xsc_buf_alloc() also kcalloc()s eq->buf.page_list.
> That array is CPU-only bookkeeping. Only the DMA addresses go into
> in->pas[], so leaking page_list gives no protection against device
> writes.
>
> Second, every path that reaches these error cases is either probe
> unwind out of xsc_pci_init() or removal through xsc_pci_fini(). Both
> then go on to xsc_cmd_cleanup(), which calls pci_clear_master() so
> that the timed-out command buffers can be reclaimed. The EQ rings
> could be freed safely at that point too.
>
> This isn't limited to one EQ either. Once one command times out,
> cmd->cmd_status stays at XSC_CMD_STATUS_TIMEDOUT and every later
> xsc_cmd_exec() returns -ETIMEDOUT. During teardown every remaining EQ
> then fails DESTROY_EQ and leaks its ring. With CONFIG_DMA_API_DEBUG
> this should also warn about outstanding coherent allocations when the
> driver unbinds.
>
> Could EQs whose firmware teardown failed be kept on a list, with their
> buffers freed after pci_clear_master() in xsc_cmd_cleanup()?
> Alternatively, could the firmware destroy be split from xsc_buf_free()
> so the buffers are released once bus mastering is off?
 =C2=A0 On the create path no traffic is using the EQ yet, so the buffer ca=
n be
 =C2=A0 freed safely on failure. DESTROY_EQ is a very simple operation on t=
he
 =C2=A0 firmware side and does not fail in normal operation; if it does fai=
l,
 =C2=A0 the firmware is in a serious error state and recovery requires a po=
wer
 =C2=A0 cycle. Even if it fails, all traffic has already been stopped, so
 =C2=A0 freeing the ring is still safe. We will update the code so that a
 =C2=A0 failure does not leak the ring.
> [ ... ]
>
>> +void xsc_irq_eq_destroy(struct xsc_core_device *xdev)
>> +{
>> +	free_comp_eqs(xdev);
>> +	xsc_stop_eqs(xdev);
>> +
>> +	/* xsc_free_irq() disables and synchronises the event IRQ, so no new
>> +	 * work can be queued once this returns.
>> +	 */
>> +	xsc_free_irq_for_event(xdev);
>> +	destroy_workqueue(xdev->event_wq);
>> +	xdev->event_wq =3D NULL;
>> +	xsc_free_irq_vectors(xdev);
>> +}
> [Severity: Medium]
> This teardown order doesn't match the unwind order in
> xsc_irq_eq_create(). free_comp_eqs() and xsc_stop_eqs() both send
> DESTROY_EQ through xsc_cmd_exec(), but the event IRQ and event_wq are
> only torn down after them. A link event during removal can therefore
> run xsc_event_work(), which issues QUERY_EVENT_TYPE through
> xsc_cmd_exec() while the EQ teardown is still sending commands.
>
> This patch adds the first asynchronous xsc_cmd_exec() caller. With
> the netdev operations later in the series it will also run alongside
> other commands outside teardown. The cmd.c code from earlier in the
> series doesn't look ready for concurrent callers.
>
> First, _xsc_cmd_exec() tests cmd->cmd_status against
> XSC_CMD_STATUS_TIMEDOUT without a lock, before it allocates and calls
> xsc_cmd_invoke(). On a timeout, xsc_cmd_invoke() leaves the entry in
> cmd->ent_arr[idx] so that xsc_cmd_cleanup() can free it later.
>
> If the firmware then completes that command late,
> xsc_cmd_comp_handler() calls xsc_free_ent() and up(&cmd->sem) but
> leaves cmd->ent_arr[idx] set. A second caller that already got past
> the cmd_status test can then get the same idx from xsc_alloc_ent()
> and overwrite cmd->ent_arr[idx]. That leaks the timed-out entry, its
> in/out messages and their mailbox blocks from the DMA pool.
>
> Second, xsc_cmd_comp_handler() reads cmd->cmd_entry_mask and
> cmd->ent_arr[idx] without cmd->alloc_lock. It releases the slot bit
> via xsc_free_ent() before the waiter clears cmd->ent_arr[idx]. Also,
> xsc_cmd_invoke() drops alloc_lock between xsc_alloc_ent() and storing
> the new entry.
>
> Suppose a duplicate or spurious completion for idx arrives in that
> window. Both checks pass, and the handler writes ent->out, ent->ret
> and ent->done of an entry that its waiter is freeing.
>
> Should xsc_irq_eq_destroy() free the event IRQ and destroy event_wq
> first, as the error path in xsc_irq_eq_create() does?
>
> Separately, could cmd.c make the cmd_status, cmd_entry_mask and
> ent_arr transitions under alloc_lock? That would also allow keeping a
> timed-out slot reserved, and clearing ent_arr[idx] before its bit is
> released.
 =C2=A0 This has been fixed: the event IRQ and event workqueue are now stop=
ped
 =C2=A0 and destroyed before tearing down the EQs, matching the unwind orde=
r in
 =C2=A0 xsc_irq_eq_create().

 =C2=A0 A command timeout is treated as an unrecoverable condition; recover=
y
 =C2=A0 requires a power cycle.
> [Severity: Medium]
>
> The last thing xsc_irq_eq_create() does is send XSC_CMD_OP_ENABLE_MSIX to
> the firmware. Does anything on the teardown path undo that?
>
> xsc_irq_eq_destroy() destroys the EQs, frees the event IRQ and calls
> pci_free_irq_vectors(). xsc_pci_fini() does not send
> XSC_CMD_OP_FUNCTION_RESET or any other quiesce command. FUNCTION_RESET is
> sent only from xsc_pci_init() at probe. The command set also doesn't seem
> to have a disable command to pair with ENABLE_MSIX.
>
> On the host side, freeing the vectors turns legacy INTx back on:
>
> xsc_irq_eq_destroy()
>    xsc_free_irq_vectors()
>      pci_free_irq_vectors()
>        pci_disable_msix()
>          pci_msix_shutdown()
>            pci_intx_for_msi(dev, 1);
>
> So after unbind, the host has no MSI-X vectors and INTx is unmasked. The
> firmware, though, still has MSI-X event reporting enabled and its link
> event source live. pci_disable_device() clears bus mastering, which stops
> MSI-X writes but does not stop INTx.
>
> Suppose the function asserts INTx when the firmware raises a later event,
> such as a link change after unbind. Could that interrupt go unhandled and
> trip the "nobody cared" detection, which disables a possibly shared line?
> The source doesn't show whether the device falls back to INTx in this
> state, so this depends on firmware behaviour.
>
> Could the function be quiesced on teardown, for example by sending
> FUNCTION_RESET from xsc_pci_fini() before the vectors are freed?
 =C2=A0 This is handled by the firmware: when MSI-X is disabled on the host
 =C2=A0 side, the firmware synchronously disables its own MSI-X event repor=
ting
 =C2=A0 as well, so there is no problem here.
> [ ... ]
>
>> @@ -0,0 +1,347 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + * Copyright (c) 2013-2016, Mellanox Technologies. All rights reserved.
>> + */
>> +
>> +#include <linux/export.h>
>> +#include <linux/interrupt.h>
>> +#include <linux/irqdomain.h>
>> +#include <linux/module.h>
>> +#include <linux/msi.h>
>> +#include <linux/slab.h>
>> +
>> +#include "common/xsc_cmd.h"
>> +#include "common/xsc_core.h"
>> +#include "eq.h"
>> +#include "pci_irq.h"
>> +
>> +enum {
>> +	XSC_COMP_EQ_SIZE =3D 1024,
>> +};
>> +
>> +static void xsc_free_irq(struct xsc_core_device *xdev, unsigned int vec=
tor)
>> +{
>> +	unsigned int irqn =3D pci_irq_vector(xdev->pdev, vector);
>> +
>> +	disable_irq(irqn);
>> +	free_irq(irqn, xdev);
>> +}
>> +
>> +static int xsc_alloc_irq_vectors(struct xsc_core_device *xdev)
>> +{
>> +	struct xsc_eq_table *table =3D &xdev->eq_table;
>> +	int nvec =3D xdev->caps.msix_num;
>> +	int nvec_base;
>> +	int err;
>> +
>> +	nvec_base =3D XSC_EQ_VEC_COMP_BASE;
>> +	if (nvec <=3D nvec_base) {
>> +		pci_err(xdev->pdev, "failed to alloc irq vector(%d)\n", nvec);
>> +		return -ENOMEM;
>> +	}
>> +
>> +	xdev->irq_info =3D kcalloc(nvec, sizeof(*xdev->irq_info), GFP_KERNEL);
>> +	if (!xdev->irq_info)
>> +		return -ENOMEM;
>> +
>> +	nvec =3D pci_alloc_irq_vectors(xdev->pdev, nvec_base + 1, nvec,
>> +				     PCI_IRQ_MSIX);
>> +	if (nvec < 0) {
>> +		err =3D nvec;
>> +		goto err_free_irq_info;
>> +	}
>> +
>> +	table->eq_vec_comp_base =3D nvec_base;
>> +	table->num_comp_vectors =3D nvec - nvec_base;
>> +	/*
>> +	 * caps.msix_base is the start of this function's slice in the
>> +	 * firmware's own vector numbering space.  EQ setup reports
>> +	 * msix_vec_base + vecidx to the firmware, while the host IRQ is
>> +	 * requested on MSI-X table entry vecidx; the firmware translates
>> +	 * back to the host table entry.
>> +	 */
>> +	xdev->msix_vec_base =3D xdev->caps.msix_base;
>> +
>> +	return 0;
>> +
>> +err_free_irq_info:
>> +	kfree(xdev->irq_info);
>> +	xdev->irq_info =3D NULL;
>> +	return err;
>> +}
>> +
>> +static void xsc_free_irq_vectors(struct xsc_core_device *xdev)
>> +{
>> +	pci_free_irq_vectors(xdev->pdev);
>> +	kfree(xdev->irq_info);
>> +	xdev->irq_info =3D NULL;
>> +}
>> +
>> +/* @vector is the completion-EQ index within the comp EQ list, not the
>> + * absolute MSI-X table entry.
>> + */
>> +int xsc_core_vector2eqn(struct xsc_core_device *xdev, int vector, u32 *=
eqn,
>> +			unsigned int *irqn)
>> +{
>> +	struct xsc_eq_table *table =3D &xdev->eq_table;
>> +	struct xsc_eq *eq, *n;
>> +	int err =3D -ENOENT;
>> +
>> +	spin_lock(&table->lock);
>> +	list_for_each_entry_safe(eq, n, &table->comp_eqs_list, list) {
>> +		if (eq->index =3D=3D vector) {
>> +			*eqn =3D eq->eqn;
>> +			*irqn =3D eq->irqn;
>> +			err =3D 0;
>> +			break;
>> +		}
>> +	}
>> +	spin_unlock(&table->lock);
>> +
>> +	return err;
>> +}
>> +EXPORT_SYMBOL_GPL(xsc_core_vector2eqn);
>> +
>> +static void free_comp_eqs(struct xsc_core_device *xdev)
>> +{
>> +	struct xsc_eq_table *table =3D &xdev->eq_table;
>> +	struct xsc_eq *eq, *n;
>> +
>> +	spin_lock(&table->lock);
>> +	list_for_each_entry_safe(eq, n, &table->comp_eqs_list, list) {
>> +		list_del(&eq->list);
>> +		spin_unlock(&table->lock);
>> +		xsc_destroy_unmap_eq(xdev, eq);
>> +		kfree(eq);
>> +		spin_lock(&table->lock);
>> +	}
>> +	spin_unlock(&table->lock);
>> +}
>> +
>> +static int alloc_comp_eqs(struct xsc_core_device *xdev)
>> +{
>> +	struct xsc_eq_table *table =3D &xdev->eq_table;
>> +	char name[XSC_MAX_IRQ_NAME];
>> +	struct xsc_eq *eq;
>> +	int ncomp_vec;
>> +	u32 nent;
>> +	int err;
>> +	int i;
>> +
>> +	INIT_LIST_HEAD(&table->comp_eqs_list);
>> +	ncomp_vec =3D table->num_comp_vectors;
>> +	nent =3D XSC_COMP_EQ_SIZE;
>> +
>> +	for (i =3D 0; i < ncomp_vec; i++) {
>> +		eq =3D kzalloc_obj(*eq, GFP_KERNEL);
>> +		if (!eq) {
>> +			err =3D -ENOMEM;
>> +			goto err_free;
>> +		}
>> +
>> +		snprintf(name, XSC_MAX_IRQ_NAME, "xsc_comp%d", i);
>> +		err =3D xsc_create_map_eq(xdev, eq,
>> +					i + table->eq_vec_comp_base,
>> +					nent, name);
>> +		if (err) {
>> +			kfree(eq);
>> +			goto err_free;
>> +		}
>> +
>> +		eq->index =3D i;
>> +		spin_lock(&table->lock);
>> +		list_add_tail(&eq->list, &table->comp_eqs_list);
>> +		spin_unlock(&table->lock);
>> +	}
>> +
>> +	return 0;
>> +
>> +err_free:
>> +	free_comp_eqs(xdev);
>> +	return err;
>> +}
>> +
>> +/*
>> + * Handle an asynchronous event. This runs on the PCI layer's own workq=
ueue,
>> + * so it outlives any auxiliary driver: the driver only ever registers =
a
>> + * callback here, and the memory this touches belongs to xsc_core_devic=
e
>> + * rather than to the eth private area.
>> + */
>> +static void xsc_event_work(struct work_struct *work)
>> +{
>> +	struct xsc_core_device *xdev =3D container_of(work, struct xsc_core_de=
vice,
>> +						    event_work);
>> +	struct xsc_event_query_type_mbox_out out =3D {};
>> +	struct xsc_event_query_type_mbox_in in =3D {};
>> +	u8 event;
>> +	int err;
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_EVENT_TYPE);
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
>> +	if (err) {
>> +		pci_err(xdev->pdev, "failed to query event type, err=3D%d\n", err);
>> +		return;
>> +	}
>> +
>> +	event =3D out.ctx.resp_cmd_type;
>> +	while (event) {
>> +		if (event & XSC_CMD_EVENT_RESP_CHANGE_LINK) {
>> +			void (*handler)(void *xdev);
>> +
>> +			handler =3D READ_ONCE(xdev->link_event_handler);
>> +			if (handler)
>> +				handler(xdev);
>> +			event &=3D ~XSC_CMD_EVENT_RESP_CHANGE_LINK;
>> +		} else {
>> +			pci_dbg(xdev->pdev, "unknown event cmdtype=3D0x%x\n",
>> +				out.ctx.resp_cmd_type);
>> +			event =3D 0;
>> +		}
>> +	}
>> +}
>> +
>> +static irqreturn_t xsc_event_handler(int irq, void *arg)
>> +{
>> +	struct xsc_core_device *xdev =3D arg;
>> +
>> +	queue_work(xdev->event_wq, &xdev->event_work);
>> +
>> +	return IRQ_HANDLED;
>> +}
>> +
>> +/*
>> + * Register the link event callback.
>> + *
>> + * The events are dispatched from the PCI layer's own workqueue, so the
>> + * client must not touch xdev->event_wq itself.
>> + */
>> +void xsc_irq_event_register(struct xsc_core_device *xdev,
>> +			    void (*handler)(void *xdev))
>> +{
>> +	WRITE_ONCE(xdev->link_event_handler, handler);
>> +}
>> +EXPORT_SYMBOL_GPL(xsc_irq_event_register);
>> +
>> +/*
>> + * Detach the callback and wait for an event that is already in flight =
to
>> + * finish with it, in the same way free_irq() both unregisters and wait=
s.
>> + * Must be called before the caller frees whatever its handler derefere=
nces.
>> + * Safe to call when no handler is registered.
>> + */
>> +void xsc_irq_event_unregister(struct xsc_core_device *xdev)
>> +{
>> +	WRITE_ONCE(xdev->link_event_handler, NULL);
>> +
>> +	flush_workqueue(xdev->event_wq);
>> +}
>> +EXPORT_SYMBOL_GPL(xsc_irq_event_unregister);
>> +
>> +static int xsc_request_irq_for_event(struct xsc_core_device *xdev)
>> +{
>> +	snprintf(xdev->irq_info[XSC_VEC_CMD_EVENT].name, XSC_MAX_IRQ_NAME,
>> +		 "%s@pci:%s", "xsc_eth_event", pci_name(xdev->pdev));
>> +	return request_irq(pci_irq_vector(xdev->pdev, XSC_VEC_CMD_EVENT),
>> +			   xsc_event_handler, 0,
>> +			   xdev->irq_info[XSC_VEC_CMD_EVENT].name, xdev);
>> +}
>> +
>> +static void xsc_free_irq_for_event(struct xsc_core_device *xdev)
>> +{
>> +	xsc_free_irq(xdev, XSC_VEC_CMD_EVENT);
>> +}
>> +
>> +static int xsc_cmd_enable_msix(struct xsc_core_device *xdev)
>> +{
>> +	struct xsc_msix_table_info_mbox_out out =3D {};
>> +	struct xsc_msix_table_info_mbox_in in =3D {};
>> +	int err;
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_ENABLE_MSIX);
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
>> +	if (err) {
>> +		pci_err(xdev->pdev, "xsc_cmd_exec enable msix failed %d\n",
>> +			err);
>> +		return err;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +int xsc_irq_eq_create(struct xsc_core_device *xdev)
>> +{
>> +	int err;
>> +
>> +	spin_lock_init(&xdev->eq_table.lock);
>> +
>> +	err =3D xsc_alloc_irq_vectors(xdev);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "enable msix failed, err=3D%d\n", err);
>> +		goto err_out;
>> +	}
>> +
>> +	err =3D xsc_start_eqs(xdev);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "failed to start EQs, err=3D%d\n", err);
>> +		goto err_free_irq_vectors;
>> +	}
>> +
>> +	err =3D alloc_comp_eqs(xdev);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "failed to alloc comp EQs, err=3D%d\n", err);
>> +		goto err_stop_eqs;
>> +	}
>> +
>> +	xdev->event_wq =3D create_singlethread_workqueue("xsc_event");
> [Severity: Low]
> create_singlethread_workqueue() is one of the create_*workqueue()
> wrappers that Documentation/core-api/workqueue.rst marks as deprecated
> and scheduled for removal. New drivers shouldn't add callers.
>
> It also expands to alloc_ordered_workqueue() with __WQ_LEGACY |
> WQ_MEM_RECLAIM. WQ_MEM_RECLAIM makes init_rescuer() spawn a dedicated
> rescuer kthread for every probed function.
>
> Nothing this workqueue runs is on the memory reclaim path.
> xsc_event_work() only issues a QUERY_EVENT_TYPE mailbox command, and
> xsc_cmd_exec() allocates with GFP_KERNEL along the way. The link
> callback added later in the series only updates carrier state.
>
> Could this be alloc_ordered_workqueue("xsc_event", 0) instead? If
> WQ_MEM_RECLAIM really is needed, it would be better to pass it
> explicitly and say why.
 =C2=A0Agreed. We will change it to alloc_ordered_workqueue("xsc_event", 0)=
.
>> +	if (!xdev->event_wq) {
>> +		pci_err(xdev->pdev, "failed to create event workqueue\n");
>> +		err =3D -ENOMEM;
>> +		goto err_free_comp_eqs;
>> +	}
>> +	INIT_WORK(&xdev->event_work, xsc_event_work);
>> +
>> +	err =3D xsc_request_irq_for_event(xdev);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "failed to request irq for event, err=3D%d\n",
>> +			err);
>> +		goto err_destroy_event_wq;
>> +	}
>> +
>> +	err =3D xsc_cmd_enable_msix(xdev);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "xsc_cmd_enable_msix failed %d.\n", err);
>> +		goto err_free_irq_event;
>> +	}
>> +	return 0;
>> +
>> +err_free_irq_event:
>> +	xsc_free_irq_for_event(xdev);
>> +err_destroy_event_wq:
>> +	destroy_workqueue(xdev->event_wq);
>> +	xdev->event_wq =3D NULL;
>> +err_free_comp_eqs:
>> +	free_comp_eqs(xdev);
>> +err_stop_eqs:
>> +	xsc_stop_eqs(xdev);
>> +err_free_irq_vectors:
>> +	xsc_free_irq_vectors(xdev);
>> +err_out:
>> +	return err;
>> +}
>> +
>> +void xsc_irq_eq_destroy(struct xsc_core_device *xdev)
>> +{
>> +	free_comp_eqs(xdev);
>> +	xsc_stop_eqs(xdev);
>> +
>> +	/* xsc_free_irq() disables and synchronises the event IRQ, so no new
>> +	 * work can be queued once this returns.
>> +	 */
>> +	xsc_free_irq_for_event(xdev);
>> +	destroy_workqueue(xdev->event_wq);
>> +	xdev->event_wq =3D NULL;
>> +	xsc_free_irq_vectors(xdev);
>> +}
> [Severity: Medium]
> xsc_irq_eq_create() requests the event vector and sends ENABLE_MSIX
> from xsc_pci_init(). That happens before any client probes, so
> xsc_event_work() can already be running on another CPU when a client
> calls xsc_irq_event_register().
>
> The callback is published here with WRITE_ONCE() and read in
> xsc_event_work() with READ_ONCE(). handler(xdev) then dereferences
> client state reached through xdev. Later in the series that state is
> xdev->eth_priv and adapter->state_lock, which xsc_eth_probe() sets up
> with mutex_init() before it registers the handler.
>
> Neither side orders those accesses. Loading the function pointer and
> loading xdev->eth_priv are linked only by a control dependency, and a
> control dependency does not order later loads. On arm64, powerpc or
> riscv, couldn't the worker see the new handler together with a stale
> eth_priv, or a mutex that has not been initialised yet?
>
> Every client will rely on this exported API. Would it be better to
> use smp_store_release() in xsc_irq_event_register() and
> smp_load_acquire() in xsc_event_work()? Then callers would not each
> need to supply their own barriers.
 =C2=A0 This has been fixed: xsc_irq_event_register() now uses

 =C2=A0 smp_store_release() and xsc_event_work() uses smp_load_acquire().


Thanks=EF=BC=8C

Xin
