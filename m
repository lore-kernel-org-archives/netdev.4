Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954470;
	b=XyclqBm/SvEjWoyBD73c9VqcbVNP3ehy2KITGromc5yCSX1eWV/HjCy1JhL+TaL0b1N5
	 zghGrcxieNBzODceCqYdQA4+Pu7HK4vyDNc7pb2uxnJ3j/baW+6Lkz3WKdt35FtRVc64d
	 AAYZRof6/aSN7jY5NMqM0B9lQwFJOGFLOtRls3kQq62VOej6JTmYNY3oNUiDBmGd7HDUD
	 zOAw9sZy1pQzjTK8qz10ufIl792w1sr/kTx2bMer4pESgVI2sRQMHU6ox3qoAHwfI9JzM
	 2ESMC+m/DydxspXTRIgZGEmzqVz7Y3NbPuGppIc6I7EqdZ27UjKTCb4Bsqasy1uMi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954470;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:
	 Content-Transfer-Encoding:Cc:Subject:Date:Content-Type:To:From:
	 Mime-Version:In-Reply-To:User-Agent:Received:References:Message-Id:
	 X-Lms-Return-Path;
	bh=fKiDIuXoJ0vtSDsVpOFlIjdNoNLIj9PVNF9MOwlnITQ=;
	b=tLYvO0kgzggquc/kYSy4BBTV2f/JRRdHyy/knCnZwyw+nIbzb79oABwlNFVmZpbZOKQz
	 98Tvg50Xy94vSuXXkHDmfpjQcS0eNlWC8xXAnhy0IEpZ/qcOsaj8HExi/i/vALYOlHzYU
	 lrPMlbPaBld42EbOpE+QgVl6SZ3NuTCAveE/FPYL9T9VhMXla7eH8ZUeLdZX2Jn5mc1uu
	 8IyP6Tzj4lSriZgGnpfAoNCjF43/U+FF82wdojZCJmy3Hyf9fUU+Qpk06CWiO76e8TBdn
	 381FNVOHvl3pKbWiKOyHSHM4qnJq4i67PjLf2oi8GOVid9vRGvPrHn0cVt1eV+eUaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="Nx+/XUdS";
	arc=none smtp.remote-ip=209.127.231.50
Received: from va-2-50.ptr.blmpb.com (va-2-50.ptr.blmpb.com [209.127.231.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD500606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD500606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Nx+/XUdS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797954464; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fKiDIuXoJ0vtSDsVpOFlIjdNoNLIj9PVNF9MOwlnITQ=;
 b=Nx+/XUdSjpBmOh+aDtPH2ghry9aGvPF6uWukdKffjGZHuSgeSXqSmjrCzofS5I492TAjfR
 RrTEHYBp8+uSRKI3j8R8zPv94KBHpkO/YsjRQNw1a9PJOPYjQUYaV9i75vw2tLT6YFJ23Z
 WZIvvz0mJYtRuBJKWYJMNMPyGmmJIrdHaTCnJee01ojgsBzShUJnyM6yiUQQYUlHJr2oeZ
 W7f7Zue/5gvXJ7XaeFkuPA7oA7ox3i7ybn37tNjhyarcVwMYeFNc3Dav9ZqbrkYtmq9wJx
 yyAEge8TzN0UUx2phKQ5EbXQappSVZn0FJCQ98OlktZHmehu33FbBCCTqXv9+g==
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Subject: Re: [PATCH v3 06/11] net/xsc: add CQ and QP helpers
Date: Tue, 22 Dec 2026 23:47:40 +0800
Content-Type: text/plain; charset=UTF-8
To: <netdev-bot+sashiko@kernel.org>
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
In-Reply-To: <179708466880.3148.2538225042832408187@kernel.org>
User-Agent: Mozilla Thunderbird
Received: from [127.0.0.1] ([183.193.56.44]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 23:47:41 +0800
References: <20261208120509.692010-7-tianx@yunsilicon.com> <179708466880.3148.2538225042832408187@kernel.org>
Message-Id: <6f9f0396-dbd1-4b82-8f9d-9f0debb80033@yunsilicon.com>
X-Lms-Return-Path: <lba+26b2a9b9e+a6d164+vger.kernel.org+tianx@yunsilicon.com>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 5
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsc_core_eth_destroy_qp()
>    (drivers/net/ethernet/yunsilicon/xsc/pci/qp.c) returns as soon as the=
=E2=80=A6
> - [Medium] In xsc_core_eth_create_cq() (cq.c), radix_tree_insert() runs
>    with GFP_ATOMIC and no radix_tree_preload, so it can fail with -ENOMEM=
.
> - [Low] In xsc_eq_int() (drivers/net/ethernet/yunsilicon/xsc/pci/eq.c),
>    XSC_EVENT_TYPE_INTERNAL_ERROR (0x08) shares its case label with=E2=80=
=A6
> - [Low] The code disagrees on how wide CQ and QP numbers are.
> - [Low] xsc_core_eth_destroy_cq() calls radix_tree_delete() before
>    checking that the removed entry is the CQ being destroyed (tmp !=3D xc=
q).
> - [Low] The hardirq EQE dispatch helpers log NULL callbacks with plain
>    pci_err() and no rate limit: "cq->comp is NULL" in=E2=80=A6
> - [Low] net/xsc: undocumented asymmetric CQ/QP APIs, raw atomic_t, and
>    irqsave lock
>
> --
>
> net/xsc: add CQ and QP helpers
>
> This commit adds lifecycle helpers for firmware-allocated CQ and QP
> objects. The objects are tracked in per-device radix trees keyed by
> CQN/QPN, and xsc_eq_int() now dispatches completion and error EQEs to
> the registered CQ and QP callbacks.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/cq.c b/drivers/net/=
ethernet/yunsilicon/xsc/pci/cq.c
>> new file mode 100644
>> index 0000000000000..39e1967a365db
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/cq.c
>> @@ -0,0 +1,130 @@
> [ ... ]
>
>> +static int xsc_create_cq(struct xsc_core_device *xdev, u32 *p_cqn,
>> +			 struct xsc_create_cq_mbox_in *in, int insize)
>> +{
>> +	struct xsc_create_cq_mbox_out out;
>> +	int ret;
>> +
>> +	memset(&out, 0, sizeof(out));
>> +	in->hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_CREATE_CQ);
>> +	ret =3D xsc_cmd_exec(xdev, in, insize, &out, sizeof(out));
>> +	if (ret) {
>> +		pci_err(xdev->pdev, "failed to create cq, err=3D%d out.status=3D%u\n"=
,
>> +			ret, out.hdr.status);
>> +		return ret;
>> +	}
>> +
>> +	*p_cqn =3D be32_to_cpu(out.cqn) & 0xffffff;
> [Severity: Low]
> How wide are CQ and QP numbers meant to be? xsc_create_cq() keeps 24 bits
> of the CQN returned by firmware, and xsc_core_eth_create_qp() does the sa=
me
> for the QPN. Those values become the radix tree keys.
>
> The EQE only carries a 15 bit queue id:
>
> #define XSC_EQE_QUEUE_ID_MASK	GENMASK(14, 0)
>
> xsc_eq_int() uses that 15 bit value as the lookup key for
> xsc_cq_completion(), xsc_eq_cq_event() and xsc_qp_event(). The mailboxes
> also carry these ids as __be16 (cqn_send/cqn_recv in xsc_create_qp_reques=
t,
> qpn in xsc_modify_raw_qp_request). Nothing checks that the returned id fi=
ts
> in 15 bits.
>
> Suppose firmware returns a CQN or QPN of 0x8000 or above. Its events woul=
d
> then either be dropped as "bogus CQ/QP", so NAPI never runs for that queu=
e,
> or be delivered to a different object that shares the low 15 bits.
>
> Later in the series the eth driver also truncates the CQN into a 16 bit
> mailbox field with cpu_to_be16(psq->cq.xcq.cqn). The CQE QP id field is
> also 15 bits (GENMASK(22, 8)), so the hardware may never hand out larger
> ids. Even so, could the masking be made consistent, or could ids that
> don't fit be rejected at create time?
Thanks. We have fixed the masking to be consistent.
> [ ... ]
>
>> +int xsc_core_eth_create_cq(struct xsc_core_device *xdev,
>> +			   struct xsc_core_cq *xcq,
>> +			   struct xsc_create_cq_mbox_in *in,
>> +			   int insize)
>> +{
> [ ... ]
>
>> +	spin_lock_irq(&table->lock);
>> +	ret =3D radix_tree_insert(&table->tree, xcq->cqn, xcq);
>> +	spin_unlock_irq(&table->lock);
>> +	if (ret)
>> +		goto err_insert_cq;
>> +	return 0;
>> +
>> +err_insert_cq:
>> +	err =3D xsc_destroy_cq(xdev, cqn);
>> +	if (err)
>> +		pci_err(xdev->pdev, "failed to destroy cqn=3D%u, err=3D%d\n",
>> +			xcq->cqn, err);
>> +	return ret;
>> +}
> [Severity: Medium]
> radix_tree_insert() runs here with GFP_ATOMIC and no radix_tree_preload()=
,
> so it can fail with -ENOMEM. If the rollback DESTROY_CQ also fails, that
> error is only logged and the insert error is returned.
>
> How can the caller tell that firmware still holds a CQ programmed with th=
e
> PAS of its ring? At the end of the series the path is:
>
> xsc_eth_open_cq()
>    xsc_eth_set_cq()
>      xsc_core_eth_create_cq()
>        radix_tree_insert() fails
>        xsc_destroy_cq() fails
>    err_free_cq:
>      xsc_eth_free_cq()
>        xsc_eth_wq_destroy()
>
> This frees the CQ buffer while the firmware CQ may still point at it.
>
> The same question applies to -ETIMEDOUT from xsc_cmd_exec() in
> xsc_create_cq() and xsc_core_eth_create_qp(). The command may already
> have reached firmware, but the timeout is returned as an ordinary failure
> and the caller frees the ring.
>
> Elsewhere the driver handles this by leaking the ring:
> xsc_create_map_eq() does so on -ETIMEDOUT and on rollback failure, as do
> xsc_destroy_unmap_eq() and, later in the series, xsc_eth_close_cq().
> Should these helpers report this condition so the caller can do the same?
>
> It isn't clear whether the device actually writes to an orphaned CQ with
> no attached QP.
 =C2=A0 When the CQ is being created, no traffic is using it yet, so the ri=
ng
 =C2=A0 can be freed safely.
>> +
>> +int xsc_core_eth_destroy_cq(struct xsc_core_device *xdev,
>> +			    struct xsc_core_cq *xcq)
>> +{
>> +	struct xsc_cq_table *table =3D &xdev->cq_table;
>> +	struct xsc_core_cq *tmp;
>> +	int err;
>> +
>> +	spin_lock_irq(&table->lock);
>> +	tmp =3D radix_tree_delete(&table->tree, xcq->cqn);
>> +	spin_unlock_irq(&table->lock);
>> +	if (!tmp) {
>> +		err =3D -ENOENT;
>> +		goto err_delete_cq;
>> +	}
>> +
>> +	if (tmp !=3D xcq) {
>> +		err =3D -EINVAL;
>> +		goto err_delete_cq;
>> +	}
> [Severity: Low]
> This isn't a bug with the callers in this series as far as I can tell,
> but the identity check runs after radix_tree_delete(). If tmp !=3D xcq, a
> different live CQ has already been unlinked and is never re-inserted. The
> function then returns without DESTROY_CQ, synchronize_rcu() or the
> refcount drain.
>
> xsc_core_destroy_resource_common() in qp.c has no tmp =3D=3D qp check at =
all.
> It drops the caller's qp reference even if the removed entry was a
> different object.
>
> A mismatch needs destroy to follow a create that failed with -EEXIST, or
> firmware to hand out a duplicate live id. Neither happens with the eth
> driver at the end of the series. Would it make sense to do
> radix_tree_lookup(), compare, and only then delete?
 =C2=A0 The firmware never hands out duplicate IDs, so the mismatch check i=
s
 =C2=A0 unreachable. We will drop it.
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c b/drivers/net/=
ethernet/yunsilicon/xsc/pci/eq.c
>> index 720523996b968..236e9d2276a3d 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/eq.c
> [ ... ]
>
>> @@ -52,8 +54,63 @@ static void eq_update_ci(struct xsc_eq *eq, int arm)
>>   	xsc_update_eq_ci(eq->dev, eq->eqn, eq->cons_index, arm);
>>   }
>>  =20
>> +static void xsc_cq_completion(struct xsc_core_device *xdev, u32 cqn)
>> +{
> [ ... ]
>
>> +	if (!cq->comp)
>> +		pci_err(xdev->pdev, "cq->comp is NULL\n");
>> +	else
>> +		cq->comp(cq);
> [Severity: Low]
> This isn't a bug, but this pci_err() runs in hardirq context with no rate
> limit. The "bogus CQ" message just above uses dev_err_ratelimited().
>
> The same pattern appears in xsc_eq_cq_event() ("cq->event is NULL") and i=
n
> xsc_qp_event() ("qp->event is NULL").
>
> The eth driver later in the series always sets these callbacks before
> publishing the objects, so these branches shouldn't be reachable today.
> Could they use dev_err_ratelimited() for consistency?
 =C2=A0All three sites will be changed to dev_err_ratelimited().
> [ ... ]
>
>> @@ -63,6 +120,32 @@ static int xsc_eq_int(struct xsc_eq *eq)
>>   		 * checked the ownership bit.
>>   		 */
>>   		dma_rmb();
>> +		switch (eqe->type) {
>> +		case XSC_EVENT_TYPE_COMP:
>> +		case XSC_EVENT_TYPE_INTERNAL_ERROR:
>> +			queue_id =3D FIELD_GET(XSC_EQE_QUEUE_ID_MASK,
>> +					     le16_to_cpu(eqe->queue_id_data));
>> +			cqn =3D queue_id;
>> +			xsc_cq_completion(xdev, cqn);
>> +			break;
> [Severity: Low]
> Is XSC_EVENT_TYPE_INTERNAL_ERROR meant to be handled as an ordinary
> completion here?
>
> xsc_cq_completion() only calls cq->comp(). For the eth driver later in th=
e
> series that is xsc_eth_comp(), which just calls napi_schedule().
>
> enum xsc_event lists INTERNAL_ERROR with the other error types, and struc=
t
> xsc_core_cq has a separate event(cq, enum xsc_event) callback. Even so, a=
n
> internal error never reaches cq->event() or qp->event() and is never
> logged. If the queue id in such an EQE isn't a CQN, this either schedules
> NAPI on an unrelated CQ or prints the "bogus CQ" message.
>
> If this is a hardware convention, could a comment or the commit message
> say so? If not, should these events go through xsc_eq_cq_event(), or at
> least be logged?
will add a comment
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/qp.c b/drivers/net/=
ethernet/yunsilicon/xsc/pci/qp.c
>> new file mode 100644
>> index 0000000000000..b0027b13f7b6a
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/qp.c
>> @@ -0,0 +1,181 @@
> [ ... ]
>
>> +int xsc_core_eth_modify_qp_status(struct xsc_core_device *xdev,
>> +				  u32 qpn, u16 opcode)
>> +{
>> +	struct xsc_modify_qp_mbox_out out =3D {};
>> +	struct xsc_modify_qp_mbox_in in =3D {};
>> +	int ret;
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(opcode);
>> +	in.qpn =3D cpu_to_be32(qpn);
>> +	in.no_need_wait =3D 1;
> [Severity: Low]
> This isn't a bug with the callers later in the series, but the new
> exported CQ/QP API has a few rough edges.
>
> The two object types are shaped quite differently.
> xsc_core_eth_create_cq() and xsc_core_eth_destroy_cq() bundle the
> firmware CREATE_CQ/DESTROY_CQ command with cq_table registration and
> the RCU/refcount drain, and take the object before (in, insize).
>
> For QPs the firmware commands are separate functions
> (xsc_core_eth_create_qp() and xsc_core_eth_destroy_qp()). Table
> registration and the drain live in xsc_core_create_resource_common()
> and xsc_core_destroy_resource_common(). The output qpn also comes after
> (in, insize). Is there a reason the two can't follow the same pattern?
>
> None of the eight new exports document their contract, unlike
> xsc_irq_event_register() and xsc_irq_event_unregister() right below
> them. A caller has to know three things:
>
> - xcq->comp, xcq->event, qp->qpn and qp->event must be set before the
>    object is inserted, because an EQE can look it up immediately.
> - The destroy helpers sleep in synchronize_rcu() and
>    wait_for_completion().
> - Destroy must finish before the embedding object is freed.
>
> Could kernel-doc or a comment in xsc_core.h spell that out?
>
> xsc_core_destroy_resource_common() takes table->lock with
> spin_lock_irqsave(), but then sleeps unconditionally in
> wait_for_completion(&qp->free). So it can only be called from process
> context with interrupts enabled. The irqsave variant suggests it is
> safe from atomic context. xsc_core_create_resource_common() and
> xsc_core_eth_destroy_cq() both use spin_lock_irq(). Should this one use
> spin_lock_irq() as well?
>
> struct xsc_core_qp and struct xsc_core_cq use a plain atomic_t
> refcount with atomic_set(), atomic_inc() and atomic_dec_and_test().
> Would refcount_t work here instead? It saturates and warns on underflow
> or on an increment from zero. That would catch an unbalanced destroy or
> an event handler that takes a reference after the drain has started.
 =C2=A0 This has been fixed: xsc_core_destroy_resource_common() now uses
 =C2=A0 spin_lock_irq(), the CQ/QP reference counts were converted to
 =C2=A0 refcount_t, all eight exported functions have kernel-doc comments, =
and
 =C2=A0 the CQ and QP APIs have been made consistent with each other.
> [ ... ]
>
>> +int xsc_core_eth_destroy_qp(struct xsc_core_device *xdev, u32 qpn)
>> +{
>> +	struct xsc_destroy_qp_mbox_out out;
>> +	struct xsc_destroy_qp_mbox_in in;
>> +	int err;
>> +
>> +	err =3D xsc_core_eth_modify_qp_status(xdev, qpn, XSC_CMD_OP_2RST_QP);
>> +	if (err) {
>> +		pci_err(xdev->pdev, "failed to set sq%u status=3Drst, err=3D%d\n",
>> +			qpn, err);
>> +		return err;
>> +	}
> [Severity: Medium]
> What happens to the firmware QP if the 2RST transition fails transiently?
>
> xsc_cmd_status_to_err() maps the QP flush statuses to retryable codes:
>
> 	case XSC_CMD_STAT_QP_FLUSH_BUSY:
> 		return -EBUSY;
> 	case XSC_CMD_STAT_QP_FLUSH_PENDING:
> 		return -EAGAIN;
>
> xsc_core_eth_modify_qp_status() also sets no_need_wait =3D 1, so firmware
> may report that a flush is still in progress rather than wait for it.
>
> In that case this function returns without sending XSC_CMD_OP_DESTROY_QP,
> and nothing retries. Doesn't that leave the QP allocated in firmware in
> its previous state? Later in the series that is RTS, after
> xsc_eth_modify_qps_channel().
>
> At the end of the series the path is:
>
> ndo_stop
>    xsc_eth_sw_deinit()
>      xsc_eth_close_channel()
>        xsc_eth_close_qp_rq()/xsc_eth_close_qp_sq()
>          xsc_core_eth_destroy_qp()
>
> The caller has already removed the QP from the dispatch tree with
> xsc_core_destroy_resource_common(), so its events are lost too.
>
> The eth callers check the error and leak the WQ buffer, page_pool and
> in-flight skbs. I didn't find a path where the device DMAs into freed
> memory.
>
> xsc_core_eth_destroy_cq() has a similar ordering problem. The CQ is
> removed from the tree and its references drained before DESTROY_CQ is
> known to have succeeded, so firmware and driver state diverge if that
> command fails.
>
> Should the 2RST step retry on -EAGAIN/-EBUSY, or should DESTROY_QP still
> be attempted?
 =C2=A0 We consider a 2RST failure to be a fatal firmware failure. The firm=
ware
 =C2=A0 guarantees this transition succeeds; if it returns an error the dev=
ice
 =C2=A0 cannot be recovered and requires a power cycle, so we do not retry =
or

 =C2=A0 attempt DESTROY_QP. The resources are released by the close path.


Thanks=EF=BC=8C

Xin
