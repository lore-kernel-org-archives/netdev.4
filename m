Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934264;
	b=ecwKDIqANxnJ6cAXm7xjUDA8ZqwNEqEayKeRt+vB7UVC3yi5NCCCHAy1H3zU+fqDveMD
	 +YQrdxNrkuMp+ny29lSqvxzocepee38g3XsokW8U0SNa4EakcFyZawvK+++LasW0PatLF
	 AlNWHGw11P0+rM5eaOTkuDj+lkfI3C3mTxAQYZAgceSeiVjZHfnced5t6/fY5+hbATwpM
	 lWt7KNo3RZzD7p0gG1nBLtxeD2RHl5KrNQ9Kb1BNVNLiKBuawGa38N0XGcL9KoHSAhb13
	 NNtrtlzvo0Fjgz2Cw8s7UTd9M0ziq2QZjY7VaMfaoDF1MxflB3WdRABNvG1NPCh4kQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934264;
	h=DMARC-Filter:DKIM-Signature:From:X-Original-From:Date:Message-Id:
	 Mime-Version:X-Lms-Return-Path:Received:Cc:Content-Transfer-Encoding:
	 In-Reply-To:User-Agent:To:Subject:Content-Type:References;
	bh=cN8n6lO1s1s9fppTVKnSku0M99ZH8gf8a8Hd/kFgY6A=;
	b=Bl6r7+P8l0Fi8STSUzxYcZ4a2SJq0SAVj66k8BN/8+/Vpj9GWZxwUB5WDx8x/IAxRUjB
	 nkbQB4IQsceFHjgc6/5RZHbdP5+0hKqujf+IDsFd1XbxTVGP2QltGqTqdTa+goKWmHu0W
	 7Hrv9nIxtRpTdKMG0lu2sFkQ/ioYVzyEvV308yCYHjUT2wWHi7j2n73HMnQqXZPZxmmKc
	 7OlJd7przLDDoQXmjKuShh04pA28Tknss622FlXUWUbRXHLWhDcF1ZzR4Yl67nGOIXC5f
	 NeuyWuhFTIN52MYbUTv9oVtr2G4r3mSQXs0CcFgqr+BIAP7qEt4vYYK17DbgwhshfqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Ug81SF0W;
	arc=none smtp.remote-ip=209.127.231.53
Received: from va-2-53.ptr.blmpb.com (va-2-53.ptr.blmpb.com [209.127.231.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0B1606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Ug81SF0W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797934257; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=cN8n6lO1s1s9fppTVKnSku0M99ZH8gf8a8Hd/kFgY6A=;
 b=Ug81SF0Wcozc6pN0O8UnYEo1KSRaQ9y1er0azxAjKyVKM5n90Nc79vCIgVcg0o6B0qo7Fv
 kfC1yNQkmYaeBJyQ7M0HYXq0pdc6w5iwaLEgY936i51MVFfHKQ16eQRkDpHNcT4h5Oz7qF
 PrYyd5Af6iYSbywhkYy3Dr0aPrHqmLoIVT/9ebEW/trzd0PQfEn4Lx2SVUDq/jMEQMxKw/
 BzGBdVUyGh2T9ZgUotUYIeCgd/sBmo5au908hvXz7uCkAMFoEeFxSyQU8Syeur1wANkmJb
 Ac4WYhfJoGSJEZtYJfdCEUvAHzhgnlMtFNAxdEpRHBMWh2v9f/f8bczMy1thcA==
From: "Xin Tian" <tianx@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Date: Tue, 22 Dec 2026 18:10:53 +0800
Message-Id: <b2d1ac19-3377-424f-95d7-815ac09efcda@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2a4caf+52e2f0+vger.kernel.org+tianx@yunsilicon.com>
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 18:10:54 +0800
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179708467133.3148.12614455474898529615@kernel.org>
User-Agent: Mozilla Thunderbird
To: <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH v3 08/11] net/xsc: add the single TX/RX channel
Content-Type: text/plain; charset=UTF-8
References: <20261208120515.692010-9-tianx@yunsilicon.com> <179708467133.3148.12614455474898529615@kernel.org>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 4
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] This patch adds a leak-on-failure policy for QPs, and the
>    policy leaves the paired CQ exposed.
> - [Medium] net/xsc: DMA UAF freeing CQ/QP rings after timed-out CREATE or
>    CQ rollback
> - [Low] xsc_dma_zalloc_coherent_node() (pci/alloc.c:125-143), added by
>    this patch, does `original_node =3D dev_to_node(device);=E2=80=A6
> - [Low] xsc_eth_enable_nic_hca() (main.c:787-792) and
>    xsc_eth_disable_nic_hca() (main.c:810-816) discard the errno returned=
=E2=80=A6
> - [Low] In xsc_dma_zalloc_coherent_node() (pci/alloc.c:133-135), the
>    comment "WA for kernels that don't use numa_mem_id in=E2=80=A6
> - [Low] net/xsc: xsc_eth_open_qp_rq() skips host-only cleanup when
>    destroy QP fails
>
> --
>
> net/xsc: add the single TX/RX channel
>
> This commit builds one TX/RX queue pair for the xsc ethernet driver. It
> sizes the rings, creates the CQ, SQ and RQ through the core, and enables
> the NIC HCA from ndo_open. It also adds frag buffer allocation helpers to
> the PCI core driver.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/net/main.c
>> index e9033f35d25d4..e259d47213d0c 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> @@ -25,6 +25,800 @@ static void xsc_eth_netdev_init(struct xsc_adapter *=
adapter)
> [ ... ]
>
>> +static void xsc_eth_close_qp_rq(struct xsc_channel *c, struct xsc_rq *p=
rq)
>> +{
>> +	struct xsc_core_device *xdev =3D c->adapter->xdev;
>> +
>> +	xsc_core_destroy_resource_common(xdev, &prq->cqp);
>> +
>> +	/* If DESTROY_QP failed the RQ is still live in the firmware with its
>> +	 * WQ pages posted; leak the WQ buffer and page_pool rather than retur=
n
>> +	 * buffer pages the device can still DMA into.
>> +	 */
>> +	if (xsc_core_eth_destroy_qp(xdev, prq->cqp.qpn)) {
>> +		netdev_err(c->adapter->netdev, "failed to close rq%d\n",
>> +			   prq->cqp.qpn);
>> +		return;
>> +	}
>> +
>> +	xsc_eth_free_qp_rq(prq);
>> +}
>> +
>> +static void xsc_eth_close_channel(struct xsc_channel *c, bool free_rq)
>> +{
>> +	if (free_rq)
>> +		xsc_eth_close_qp_rq(c, &c->qp.rq);
>> +	xsc_eth_close_cq(c, &c->qp.rq.cq);
>> +	memset(&c->qp.rq, 0, sizeof(struct xsc_rq));
>> +
>> +	xsc_eth_close_qp_sq(c, &c->qp.sq);
>> +	xsc_eth_close_cq(c, &c->qp.sq.cq);
>> +	memset(&c->qp.sq, 0, sizeof(struct xsc_sq));
>> +}
> [Severity: Medium]
> xsc_cmd_invoke() posts the command to the hardware queue before it
> waits. On a timeout it returns -ETIMEDOUT, but the firmware may still
> execute the command. xsc_create_map_eq() already treats this as unsafe
> and leaks the EQ ring when CREATE_EQ times out.
>
> The CQ and QP open paths added here don't do that. If
> xsc_core_eth_create_cq() returns -ETIMEDOUT, xsc_eth_open_cq() goes to
> err_free_cq and runs:
>
> xsc_eth_free_cq()
>    xsc_eth_wq_destroy()
>      xsc_core_frag_buf_free()
>        dma_free_coherent()
>
> This frees the CQE ring whose page addresses were just written into
> in->pas[]. Can the firmware then finish creating the CQ and post CQEs
> into pages that are already back in the allocator?
>
> There is a second way to reach the same state, in
> xsc_core_eth_create_cq():
>
> 1. xsc_create_cq() succeeds.
> 2. radix_tree_insert() fails.
> 3. The rollback xsc_destroy_cq() also fails.
>
> The function only logs the destroy error and returns the insert error.
> The CQ is still live in the firmware, but xsc_eth_open_cq() can't know
> that and frees the ring anyway.
>
> CREATE_QP has the same problem. Both of these free the WQ pages listed
> in in->req.pas[]:
>
> - A timeout from xsc_core_eth_create_qp() in xsc_eth_open_qp_sq() goes
>    through err_sq_in_destroy to xsc_eth_wq_destroy(&psq->wq_ctrl).
> - In xsc_eth_open_qp_rq(), a timeout goes to err_free_rq and
>    xsc_eth_free_qp_rq().
>
> The close paths in this patch already leak the rings when DESTROY
> fails, for exactly this reason. Should these open paths also leak the
> ring on -ETIMEDOUT, the way xsc_create_map_eq() does? And should
> xsc_core_eth_create_cq() report a failed rollback destroy, so the
> caller can leak the CQ buffer in that case too?
>
> This code is still the same at the end of the series, in "net/xsc: add
> the receive path".

 =C2=A0 The rollback destroy during creation is best effort; its failure is=
 only
 =C2=A0 logged and not propagated to the caller. When creation fails there =
is no
 =C2=A0 traffic on the ring yet, so it is safe to free the ring and all hos=
t
 =C2=A0 state directly after the best-effort destroy rather than leaking th=
em.

> [Severity: Low]
> Suppose xsc_core_create_resource_common() fails and the rollback
> xsc_core_eth_destroy_qp() then fails too. In that case this returns
> without calling xsc_eth_free_qp_rq(), so prq->wqe.di and
> prq->page_pool are never freed. Only the WQ ring should be left behind.
>
> Leaking prq->wq_ctrl makes sense, because its pages were handed to the
> firmware in in->req.pas[]. The other two are different:
>
> - prq->wqe.di is a host-only array.
> - The page pool is still empty here. Nothing has been allocated from it
>    or posted to the RQ yet, so the device can't touch it.
>
> The caller can't clean them up either. In xsc_eth_open_channels(),
> free_rq is still false at this point. xsc_eth_close_channel() therefore
> skips xsc_eth_close_qp_rq() and then memset()s c->qp.rq, which drops
> the only pointers to both objects.
>
> xsc_eth_open_qp_sq() handles the equivalent case correctly. It frees
> psq->wqe_info before it reaches err_sq_destroy, and only leaks
> psq->wq_ctrl. Could the RQ path do the same? That would mean freeing
> prq->wqe.di and calling page_pool_destroy() before returning, and
> leaving only the WQ buffer behind.
>
> This is still the same at the end of the series, in "net/xsc: add the
> receive path".

 =C2=A0 The host-only resources (prq->wqe.di and the empty page_pool) shoul=
d
 =C2=A0 be freed here as well. As with the create rollback above, no traffi=
c has
 =C2=A0 been posted yet, so the host state is freed along with the best-eff=
ort
 =C2=A0 destroy.

> [Severity: Medium]
> When DESTROY_QP fails in xsc_eth_close_qp_rq() or xsc_eth_close_qp_sq(),
> the WQ buffer is leaked on purpose (the RQ also leaks its page_pool). The
> comments say this is because the QP is still live in the firmware.
>
> Both helpers return void, so xsc_eth_close_channel() can't tell that this
> happened. It goes on to call xsc_eth_close_cq() on the CQ the QP was boun=
d
> to through in->req.cqn_send/cqn_recv. If DESTROY_CQ then succeeds,
> xsc_eth_close_cq() runs:
>
> xsc_eth_free_cq()
>    xsc_eth_wq_destroy()
>      xsc_core_frag_buf_free()
>        dma_free_coherent()
>
> Can the firmware still post CQEs from the leaked QP into that freed CQE
> ring?
>
> The open error paths seem to follow the same pattern. In
> xsc_eth_open_qp_sq():
>
> err_sq_destroy:
> 	if (xsc_core_eth_destroy_qp(xdev, psq->cqp.qpn)) {
> 		kvfree(in);
> 		return ret;
> 	}
>
> xsc_eth_open_channel() then unwinds through err_close_sq_cq and
> err_close_rq_cq, which frees both CQ rings.
>
> In xsc_eth_open_qp_rq():
>
> err_destroy_qp:
> 	if (xsc_core_eth_destroy_qp(xdev, prq->rqn))
> 		return ret;
>
> xsc_eth_open_channels() then calls xsc_eth_close_channel() with
> free_rq =3D=3D false, which frees the RQ CQ ring.
>
> The memset() of c->qp.rq and c->qp.sq also clears rqn/sqn. Those are the
> only record of the orphaned QP, so it can never be destroyed later.
>
> Could the firmware also give the released CQN to a new ring on the next
> open? Completions from the orphaned QP would then land in an unrelated
> CQ.
>
> Should the CQ also be leaked whenever the QP bound to it could not be
> destroyed? This code is still the same at the end of the series, in
> "net/xsc: add the receive path".
 =C2=A0 No. DESTROY is best effort and its failure is only logged. During=
=20
creation
 =C2=A0 there is no traffic on the ring yet, and during close all traffic h=
as
 =C2=A0 already stopped, so the ring and host state can be freed directly w=
ithout
 =C2=A0 leaking the CQ or keeping the QP record around.
> [ ... ]
>
>> +static int xsc_eth_enable_nic_hca(struct xsc_adapter *adapter)
>> +{
> [ ... ]
>
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
>> +	if (err) {
>> +		netdev_err(netdev, "failed!! err=3D%d, status=3D%d\n",
>> +			   err, out.hdr.status);
>> +		return -ENOEXEC;
>> +	}
> [Severity: Low]
> xsc_cmd_exec() already turns a firmware failure status into a specific
> errno through xsc_cmd_status_to_err(). Is there a reason to replace it
> with -ENOEXEC here?
>
> xsc_eth_open() returns this value, so a failed "ip link set up" shows
> "Exec format error" in userspace instead of the real cause.
>
> xsc_eth_disable_nic_hca() does the same. Other callers, such as
> xsc_eth_set_hw_mtu() and the core CQ/QP helpers, pass the errno from
> xsc_cmd_exec() through unchanged.
 =C2=A0 Agreed. Both xsc_eth_enable_nic_hca() and xsc_eth_disable_nic_hca()=
 will
 =C2=A0 pass through the real errno returned by xsc_cmd_exec() instead of
 =C2=A0 overwriting it with -ENOEXEC, so the actual failure reason is prese=
rved
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/alloc.c
>> index 4f8b5b65b26fe..8f7c938953427 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
> [ ... ]
>
>> +static void *xsc_dma_zalloc_coherent_node(struct xsc_core_device *xdev,
>> +					  size_t size, dma_addr_t *dma_handle,
>> +					  int node)
>> +{
>> +	struct device *device =3D &xdev->pdev->dev;
>> +	int original_node;
>> +	void *cpu_handle;
>> +
>> +	/* WA for kernels that don't use numa_mem_id in alloc_pages_node */
>> +	if (node =3D=3D NUMA_NO_NODE)
>> +		node =3D numa_mem_id();
> [Severity: Low]
> This isn't a bug, but is this workaround still needed in-tree?
> alloc_pages_node_noprof() in mm/page_alloc.c already does:
>
> 	if (nid =3D=3D NUMA_NO_NODE)
> 		nid =3D numa_mem_id();
>
> So the comment describes behaviour this kernel doesn't have, and the
> conversion is redundant. The mlx5_dma_zalloc_coherent_node() helper this
> code appears to be based on no longer has this workaround.
 =C2=A0OK=EF=BC=8C We will remove that.
>> +
>> +	original_node =3D dev_to_node(device);
>> +	set_dev_node(device, node);
>> +	cpu_handle =3D dma_alloc_coherent(device, size, dma_handle, GFP_KERNEL=
);
>> +	set_dev_node(device, original_node);
> [Severity: Low]
> What serializes this save, modify and restore of the shared pdev->dev
> numa_node?
>
> dma_alloc_coherent() with GFP_KERNEL can sleep while dev->numa_node holds
> the temporary value. Any other dev_to_node(&pdev->dev) user in that
> window will see the wrong node. One example is the command mailbox path
> through dma_pool_zalloc(xdev->cmd->pool). Also, a write to the PCI
> numa_node sysfs attribute during that window would be silently undone by
> the restore.
>
> If two callers overlap, the original node can be lost permanently:
>
> CPU0                            CPU1
> original_node =3D X
> set_dev_node(A)
>                                  original_node =3D A
>                                  set_dev_node(B)
> set_dev_node(X)
>                                  set_dev_node(A)
>
> In this series the only caller is the eth ndo_open path under rtnl.
> However, xsc_core_frag_buf_alloc_node() is exported and does not document
> any serialization requirement.
>
> mlx5_dma_zalloc_coherent_node() wraps the same sequence in
> mutex_lock(&priv->alloc_mutex). Should a similar lock be used here?
 =C2=A0 Agreed. We will add an alloc_mutex to struct xsc_core_device, initi=
alized
 =C2=A0 during probe and destroyed in the corresponding teardown, and take =
it=20
around

 =C2=A0 the numa_node save/modify/restore sequence.


Thanks,

Xin
