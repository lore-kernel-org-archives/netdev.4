Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084672;
	b=l2WLOQ7vNFZt7i60ZG1aUhI91wUdoV5NrzIf54Y771LyfUqBJcQz0/zVG85cd9LDspoc
	 GYplelnoJHNW/SVoRKEG7y5qJDxf02M9lbln3qsiPI2t/UujhA8IeUhT7oFAHcPCBJyq1
	 x9epsIDX/xwooij+RC01bH3FZLw/69SlBnDjIQ0h0Ony+3UlVyyA3G3WHjN+j2UopF45L
	 QH9JDJ/Ae1XQBGOEgiYE8DUW04uUiJH7Yt47kluBW9aEe8XxDNPNuRhbC1IqXv/h3ScFl
	 y7s99+gwmv0mmbhCQt96wFKkDo7WocPj73QudNfkuSY5/TyZMmNacpiIoOY0BvsEMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084672;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mO8UdiTiCwgqOLhkjQ94gncU6EnJAnUhiYml8b9FYzI=;
	b=MPlblkch6x2GzvNtnbSi95pBeleuoE7Oi0EusS4vkXFoXM5gIqU3WPXpHLIpHhmFJYOs
	 NdKTidtDx3AaT8cK+HhEcL6nvIyEFWrtPBYF+ibS7rFJQbC1O+SlLBQ4xiuG5bdzWMLxU
	 JDQH9v7L3Nob73xc2zQbIak5ZCJbx6duu8pKRVfaq3Dcv928ew/XaMXA/YHB+5R48z54u
	 JQvJ7YXwqzLry6L8vhbI9NGxwSkmPjsvdJNeTOKNowIkJSyyU2vvMiTL7owSekhnVGnNs
	 Z7R25zo3FBbFngVeg9c8NOWFhf79r3UlgASHwR+1+9e+D7EWfC0Fz4tGrOKsrKwmZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHgXP03d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB623606A68C
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHgXP03d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73851F01562;
	Sat, 12 Dec 2026 14:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084672;
	bh=mO8UdiTiCwgqOLhkjQ94gncU6EnJAnUhiYml8b9FYzI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hHgXP03d5uGD/LcQpI2Tn21BxReA9lsJ9KVMw7cvTDs8V4dq1ajs2mmkwts/fEDhw
	 /uwJeD/avQNo/RhLmnREOUzgIKtcsENPvRmeu9v6IUJctXCMp4k5YCWiSTuGOJ1RN0
	 KAqJ5LFucjfBhkfllNe3cUgyQPpUzRb1WJUwJuyLWy5icFSVsz/NzHCCu0nxmx2vL9
	 EX15Ell07auHhJxpsvZSUQbAzswgJIdJRemkhfCuwOQ5Cyxx5cf9nktBdkSRk4cUUR
	 9U30oEshwGtAjv6qmECKjWIeMgMA+3bZnMFP6/EGbw0Y0dsDoVzlsEVVWeogU3rsoE
	 0j+FmznUeGYsQ==
Subject: Re: [PATCH v3 08/11] net/xsc: add the single TX/RX channel
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:11 +0000
Message-ID: <179708467133.3148.12614455474898529615@kernel.org>
In-Reply-To: <20261208120515.692010-9-tianx@yunsilicon.com>
References: <20261208120515.692010-9-tianx@yunsilicon.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds a leak-on-failure policy for QPs, and the
  policy leaves the paired CQ exposed.
- [Medium] net/xsc: DMA UAF freeing CQ/QP rings after timed-out CREATE or
  CQ rollback
- [Low] xsc_dma_zalloc_coherent_node() (pci/alloc.c:125-143), added by
  this patch, does `original_node = dev_to_node(device);…
- [Low] xsc_eth_enable_nic_hca() (main.c:787-792) and
  xsc_eth_disable_nic_hca() (main.c:810-816) discard the errno returned…
- [Low] In xsc_dma_zalloc_coherent_node() (pci/alloc.c:133-135), the
  comment "WA for kernels that don't use numa_mem_id in…
- [Low] net/xsc: xsc_eth_open_qp_rq() skips host-only cleanup when
  destroy QP fails

--

net/xsc: add the single TX/RX channel

This commit builds one TX/RX queue pair for the xsc ethernet driver. It
sizes the rings, creates the CQ, SQ and RQ through the core, and enables
the NIC HCA from ndo_open. It also adds frag buffer allocation helpers to
the PCI core driver.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
> index e9033f35d25d4..e259d47213d0c 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
> @@ -25,6 +25,800 @@ static void xsc_eth_netdev_init(struct xsc_adapter *adapter)

[ ... ]

> +static void xsc_eth_close_qp_rq(struct xsc_channel *c, struct xsc_rq *prq)
> +{
> +	struct xsc_core_device *xdev = c->adapter->xdev;
> +
> +	xsc_core_destroy_resource_common(xdev, &prq->cqp);
> +
> +	/* If DESTROY_QP failed the RQ is still live in the firmware with its
> +	 * WQ pages posted; leak the WQ buffer and page_pool rather than return
> +	 * buffer pages the device can still DMA into.
> +	 */
> +	if (xsc_core_eth_destroy_qp(xdev, prq->cqp.qpn)) {
> +		netdev_err(c->adapter->netdev, "failed to close rq%d\n",
> +			   prq->cqp.qpn);
> +		return;
> +	}
> +
> +	xsc_eth_free_qp_rq(prq);
> +}
> +
> +static void xsc_eth_close_channel(struct xsc_channel *c, bool free_rq)
> +{
> +	if (free_rq)
> +		xsc_eth_close_qp_rq(c, &c->qp.rq);
> +	xsc_eth_close_cq(c, &c->qp.rq.cq);
> +	memset(&c->qp.rq, 0, sizeof(struct xsc_rq));
> +
> +	xsc_eth_close_qp_sq(c, &c->qp.sq);
> +	xsc_eth_close_cq(c, &c->qp.sq.cq);
> +	memset(&c->qp.sq, 0, sizeof(struct xsc_sq));
> +}

[Severity: Medium]
xsc_cmd_invoke() posts the command to the hardware queue before it
waits. On a timeout it returns -ETIMEDOUT, but the firmware may still
execute the command. xsc_create_map_eq() already treats this as unsafe
and leaks the EQ ring when CREATE_EQ times out.

The CQ and QP open paths added here don't do that. If
xsc_core_eth_create_cq() returns -ETIMEDOUT, xsc_eth_open_cq() goes to
err_free_cq and runs:

xsc_eth_free_cq()
  xsc_eth_wq_destroy()
    xsc_core_frag_buf_free()
      dma_free_coherent()

This frees the CQE ring whose page addresses were just written into
in->pas[]. Can the firmware then finish creating the CQ and post CQEs
into pages that are already back in the allocator?

There is a second way to reach the same state, in
xsc_core_eth_create_cq():

1. xsc_create_cq() succeeds.
2. radix_tree_insert() fails.
3. The rollback xsc_destroy_cq() also fails.

The function only logs the destroy error and returns the insert error.
The CQ is still live in the firmware, but xsc_eth_open_cq() can't know
that and frees the ring anyway.

CREATE_QP has the same problem. Both of these free the WQ pages listed
in in->req.pas[]:

- A timeout from xsc_core_eth_create_qp() in xsc_eth_open_qp_sq() goes
  through err_sq_in_destroy to xsc_eth_wq_destroy(&psq->wq_ctrl).
- In xsc_eth_open_qp_rq(), a timeout goes to err_free_rq and
  xsc_eth_free_qp_rq().

The close paths in this patch already leak the rings when DESTROY
fails, for exactly this reason. Should these open paths also leak the
ring on -ETIMEDOUT, the way xsc_create_map_eq() does? And should
xsc_core_eth_create_cq() report a failed rollback destroy, so the
caller can leak the CQ buffer in that case too?

This code is still the same at the end of the series, in "net/xsc: add
the receive path".

[Severity: Low]
Suppose xsc_core_create_resource_common() fails and the rollback
xsc_core_eth_destroy_qp() then fails too. In that case this returns
without calling xsc_eth_free_qp_rq(), so prq->wqe.di and
prq->page_pool are never freed. Only the WQ ring should be left behind.

Leaking prq->wq_ctrl makes sense, because its pages were handed to the
firmware in in->req.pas[]. The other two are different:

- prq->wqe.di is a host-only array.
- The page pool is still empty here. Nothing has been allocated from it
  or posted to the RQ yet, so the device can't touch it.

The caller can't clean them up either. In xsc_eth_open_channels(),
free_rq is still false at this point. xsc_eth_close_channel() therefore
skips xsc_eth_close_qp_rq() and then memset()s c->qp.rq, which drops
the only pointers to both objects.

xsc_eth_open_qp_sq() handles the equivalent case correctly. It frees
psq->wqe_info before it reaches err_sq_destroy, and only leaks
psq->wq_ctrl. Could the RQ path do the same? That would mean freeing
prq->wqe.di and calling page_pool_destroy() before returning, and
leaving only the WQ buffer behind.

This is still the same at the end of the series, in "net/xsc: add the
receive path".

[Severity: Medium]
When DESTROY_QP fails in xsc_eth_close_qp_rq() or xsc_eth_close_qp_sq(),
the WQ buffer is leaked on purpose (the RQ also leaks its page_pool). The
comments say this is because the QP is still live in the firmware.

Both helpers return void, so xsc_eth_close_channel() can't tell that this
happened. It goes on to call xsc_eth_close_cq() on the CQ the QP was bound
to through in->req.cqn_send/cqn_recv. If DESTROY_CQ then succeeds,
xsc_eth_close_cq() runs:

xsc_eth_free_cq()
  xsc_eth_wq_destroy()
    xsc_core_frag_buf_free()
      dma_free_coherent()

Can the firmware still post CQEs from the leaked QP into that freed CQE
ring?

The open error paths seem to follow the same pattern. In
xsc_eth_open_qp_sq():

err_sq_destroy:
	if (xsc_core_eth_destroy_qp(xdev, psq->cqp.qpn)) {
		kvfree(in);
		return ret;
	}

xsc_eth_open_channel() then unwinds through err_close_sq_cq and
err_close_rq_cq, which frees both CQ rings.

In xsc_eth_open_qp_rq():

err_destroy_qp:
	if (xsc_core_eth_destroy_qp(xdev, prq->rqn))
		return ret;

xsc_eth_open_channels() then calls xsc_eth_close_channel() with
free_rq == false, which frees the RQ CQ ring.

The memset() of c->qp.rq and c->qp.sq also clears rqn/sqn. Those are the
only record of the orphaned QP, so it can never be destroyed later.

Could the firmware also give the released CQN to a new ring on the next
open? Completions from the orphaned QP would then land in an unrelated
CQ.

Should the CQ also be leaked whenever the QP bound to it could not be
destroyed? This code is still the same at the end of the series, in
"net/xsc: add the receive path".

[ ... ]

> +static int xsc_eth_enable_nic_hca(struct xsc_adapter *adapter)
> +{

[ ... ]

> +	err = xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
> +	if (err) {
> +		netdev_err(netdev, "failed!! err=%d, status=%d\n",
> +			   err, out.hdr.status);
> +		return -ENOEXEC;
> +	}

[Severity: Low]
xsc_cmd_exec() already turns a firmware failure status into a specific
errno through xsc_cmd_status_to_err(). Is there a reason to replace it
with -ENOEXEC here?

xsc_eth_open() returns this value, so a failed "ip link set up" shows
"Exec format error" in userspace instead of the real cause.

xsc_eth_disable_nic_hca() does the same. Other callers, such as
xsc_eth_set_hw_mtu() and the core CQ/QP helpers, pass the errno from
xsc_cmd_exec() through unchanged.

[ ... ]

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c b/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
> index 4f8b5b65b26fe..8f7c938953427 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c

[ ... ]

> +static void *xsc_dma_zalloc_coherent_node(struct xsc_core_device *xdev,
> +					  size_t size, dma_addr_t *dma_handle,
> +					  int node)
> +{
> +	struct device *device = &xdev->pdev->dev;
> +	int original_node;
> +	void *cpu_handle;
> +
> +	/* WA for kernels that don't use numa_mem_id in alloc_pages_node */
> +	if (node == NUMA_NO_NODE)
> +		node = numa_mem_id();

[Severity: Low]
This isn't a bug, but is this workaround still needed in-tree?
alloc_pages_node_noprof() in mm/page_alloc.c already does:

	if (nid == NUMA_NO_NODE)
		nid = numa_mem_id();

So the comment describes behaviour this kernel doesn't have, and the
conversion is redundant. The mlx5_dma_zalloc_coherent_node() helper this
code appears to be based on no longer has this workaround.

> +
> +	original_node = dev_to_node(device);
> +	set_dev_node(device, node);
> +	cpu_handle = dma_alloc_coherent(device, size, dma_handle, GFP_KERNEL);
> +	set_dev_node(device, original_node);

[Severity: Low]
What serializes this save, modify and restore of the shared pdev->dev
numa_node?

dma_alloc_coherent() with GFP_KERNEL can sleep while dev->numa_node holds
the temporary value. Any other dev_to_node(&pdev->dev) user in that
window will see the wrong node. One example is the command mailbox path
through dma_pool_zalloc(xdev->cmd->pool). Also, a write to the PCI
numa_node sysfs attribute during that window would be silently undone by
the restore.

If two callers overlap, the original node can be lost permanently:

CPU0                            CPU1
original_node = X
set_dev_node(A)
                                original_node = A
                                set_dev_node(B)
set_dev_node(X)
                                set_dev_node(A)

In this series the only caller is the eth ndo_open path under rtnl.
However, xsc_core_frag_buf_alloc_node() is exported and does not document
any serialization requirement.

mlx5_dma_zalloc_coherent_node() wraps the same sequence in
mutex_lock(&priv->alloc_mutex). Should a similar lock be used here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
