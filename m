Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866247;
	b=DSxTCylCJGcpvwzxYS16+PpOp/US4vJx5ZMo/LvcEvXqP2KbqhwvEMjiIKDxR1jLdVjk
	 H8cL424IBo0kfTOK/Xuqf5AQkaBLIu9T6bjXtdfrxu5Y4i4qUsIuS5t2vg/6nmI62u+um
	 ZTxctcbRp7bEHcmhg82Ex3a+eZinL0Y2zoDO6fiE/ZWLhrSimHRW+m54RYbNbVNqdPRvJ
	 hyQXDPIdvUDFywUOApccsuc2MKEJpF8uaRUZUvsUTgcENCYK3wpo/wUd82/PguGY4/hhD
	 crVJL6sXA9zDFJJFOVFwdzTHMOC0oHY8aPqsokXouy3AiJrET2KP65jv/TXzEqgb5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m70ZigKtgdFRwgvZcgTFggObNAuT/FW0pfqTxMjBXsM=;
	b=pjjVuwNGzxCvMvCjx28zqTRT01VZJyEYCBj060s8TNg75pEiL0NJo1bcpBLT8VRdJJGC
	 RBpYIArN/rcQZ4LjRM0yBD6OSMGomue96c3jDLAKmrCsGrqFrSF8tpxj6/6QjU35zPkIT
	 JMfy0w2G9B0yaOV7YfgR08ZmX9hfxjLtPPxy5/OsjvW3CY7KIPsF9qlRnPez4dUbXlLDi
	 JBiejNYkC6xjyGGCjQIe41OyghrGJU2xSdjmpJwhAbxRM/7mwplM3o+FTmjcp+5inqWXM
	 W93jmqNwwTBtl3TgB+rATRGF0aAfsFujoK6nw5crGu+f00+phJj91MxD/1CosejS+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XZE1YyKz;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CFD606A338
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CFD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XZE1YyKz
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so289682885a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866246; x=1797471046; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m70ZigKtgdFRwgvZcgTFggObNAuT/FW0pfqTxMjBXsM=;
        b=XZE1YyKzd8fcEuhN0wEfyJ8MUeXa5UcFJ6OSARmTrYPRtQAhmJT30HPv6QSj82lVCA
         4hRYCwDfLn0bTMhHY532F5m7Y77HSurnL9DHbAOq0QHOueH3XCAmpOkSYSTQ/xzsVDWs
         0bSHPE/dlyXkFlD11njYp4aeXE8t3iHCJca17W/63cnKyxpgcs21aAfd9RnKHDBK8jhA
         0H+fIsgZI0TxcPRu2N2qbDIUg84dCtsFBTi66bqqspxBDb81S7bfOkMn0TP0ZDskCczJ
         lRGiGe2l5wIV+aflz0BUK4CaKD7FSV2w89Lngx7+uj512jbZuyJCW0NdTz0yLxUgqddi
         /YEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866246; x=1797471046;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m70ZigKtgdFRwgvZcgTFggObNAuT/FW0pfqTxMjBXsM=;
        b=bD1wIsE3+SZRM224i9/DaxYXSViX2duymyJQEkeMSF+mMBa2ofYqGSlRotMY8iXBYE
         WbgrjWXIArLXVob2tYMLTTbnHO3/UytY0ie6uMx4O+OGC4FZDQ3ABfsa0i5N3b2mlH7f
         Xj2wsZNQtJgRR4kWyEjV1DvbdgRz5/YuzTFURA+iFMA/s7nn+NXJQCQVvzM+QEkpj+pE
         2wk7g1RTYtQ1sPSNAmRtFtkQX6cIiPsCjPPf+Ui/bGl80XGkTCZ4R8WsPbimaW+N+B/6
         UxI8mMi/7Wv0JaP5z1cokJfkDa5VBi6tGFYz6nk1if0EcGijo74Ogvm2IRtjiJzSI6Yr
         q6Cg==
X-Forwarded-Encrypted: i=1; AL+hErFUQeBTs8LNTP0lQbp2SS8WqndEf7y8xGICAarzrUc71qnXFtYUjjRaZza8/3SDuSdzrRm34o8=@vger.kernel.org
X-Gm-Message-State: APuU4Z88oepQQ+uF7Xaj2AdX3TBAj97cTINkihgf3CdP/pdSl3z+7UHl
	QeCVg9iOCOJ0hCES+EQueRq/YFVF+IiEF7Xi69xOtQRHB5CeyJkND4YO0B2BaQvUAWu/c6IWd2r
	ARfL+FRHLhw==
X-Received: from qkgs18.prod.google.com ([2002:ae9:f712:0:b0:93f:1da6:2e49])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:46ac:b0:944:dbd:8253
 with SMTP id af79cd13be357-94ac2f59a62mr874947885a.59.1796866246057; Wed, 09
 Dec 2026 17:30:46 -0800 (PST)
Date: Wed,  9 Dec 2026 20:30:44 -0500
In-Reply-To: <20261201221556.251018-13-bharat@chelsio.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201221556.251018-13-bharat@chelsio.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210013044.2822829-1-willemb@google.com>
Subject: Re: [PATCH net-next v6 12/12] cxgb4: select ULD Tx and control queues
 by TID on T7
From: Willem de Bruijn <willemb@google.com>
To: bharat@chelsio.com
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, davem@davemloft.net, 
	kuba@kernel.org, edumazet@google.com, pabeni@redhat.com, 
	andrew+netdev@lunn.ch, harshitha.vr@chelsio.com
Content-Type: text/plain; charset="UTF-8"

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
--- Patch [12]: [PATCH net-next v6 12/12] cxgb4: select ULD Tx and control queues by TID on T7 ---
commit 42f71f09426f3d6c6e474c7b6bdd7cb8e522c684
Author: Potnuri Bharat Teja <bharat@chelsio.com>

cxgb4: select ULD Tx and control queues by TID on T7

On multi-core T7 adapters this patch queries TID_QID_SEL_MASK from
firmware. The mask is used to place the shared offload Tx queues into uP
core groups and to send TID-bound control work requests (TID_RELEASE,
filter WRs) on the control queue of the TID's group. The patch also
exports two helpers that let ULDs pick their Tx and control queues by
TID, and routes the completions of all per-core control queues to the
RDMA response queue.

>  - Control queues are now allocated num_up_cores per port. Route the
>    completions of all of them to the RDMA response queue, and on
>    failure point them back to the default and free the RDMA response
>    queues. Pass num_up_cores to ULDs.

[Severity: Medium]
[Finding: main-1-2]
[Sources: opus-5-5]
Is this part of the description accurate? This patch doesn't change how
control queues are allocated. setup_sge_queues() has allocated them per
port and per core since "cxgb4: add T7 support to the main driver":

drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c:setup_sge_queues() {
    ...
		j = i * adap->params.num_up_cores;
		for (k = 0; k < adap->params.num_up_cores; k++, j++) {
    ...
}

Between that commit and this one, three places kept indexing control
queues by port:

  - filters used f->fs.val.iport & 0x3
  - mk_tid_release() used chan directly
  - setup_sge_queues_uld() only routed completions for s->ctrlq[i] with
    i < nports

With num_up_cores > 1, those indexes point at another port's per-core
queues, and the extra control queues are never routed to the RDMA
response queue.

So this patch effectively fixes that intermediate state. Could the
commit message say so? And would the index fixes fit better in the
commit that changed the layout, so the series bisects cleanly on
multi-core T7?

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c
> index 839cd1ffde10a..d0946b067ee9c 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c

[ ... ]

> @@ -956,7 +957,8 @@ int set_filter_wr(struct adapter *adapter, int fidx)
>  	 * When we get the Work Request Reply we'll clear the pending status.
>  	 */
>  	f->pending = 1;
> -	set_wr_txq(skb, CPL_PRIORITY_CONTROL, f->fs.val.iport & 0x3);
> +	set_wr_txq(skb, CPL_PRIORITY_CONTROL,
> +		   cxgb4_tid_ctrlq_idx(adapter, f->fs.val.iport, f->tid));
>  	t4_ofld_send(adapter, skb);
>  	return 0;
>  }

[Severity: Medium]
[Finding: main-1-1]
[Sources: opus-5-5]
set_filter_wr() is converted here, but what about del_filter_wr() in
the same file? It still sends a FW_FILTER_WR carrying f->tid through
t4_mgmt_tx():

drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c:del_filter_wr() {
    ...
	t4_mk_filtdelwr(f->tid, fwr, adapter->sge.fw_evtq.abs_id);
    ...
	f->pending = 1;
	t4_mgmt_tx(adapter, skb);
    ...
}

t4_mgmt_tx() always uses ctrl_xmit(&adap->sge.ctrlq[0], skb).

For a filter TID in a group other than 0, wouldn't the filter be created
through its own group's control queue but deleted through group 0's
queue? If the delete is mishandled, f->pending stays set and the filter
can't be removed.

cxgb4_create_server(), cxgb4_create_server6() and cxgb4_remove_server()
send CPL_PASS_OPEN_REQ and CPL_CLOSE_LISTSRV_REQ, which carry an stid.
These also go through t4_mgmt_tx() with no group selection. Do they need
the same treatment?

[ ... ]

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> index 161d134be5fb6..336456b4a4856 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> @@ -1748,13 +1748,15 @@ EXPORT_SYMBOL(cxgb4_free_stid);
>  
>  /*
>   * Populate a TID_RELEASE WR.  Caller must properly size the skb.
> + * @chan is the port whose control queues are used.

[Severity: Low]
[Finding: main-2-7]
[Sources: opus-5-5]
The second argument of cxgb4_remove_tid() now goes by three names. The
prototype in cxgb4_uld.h calls it qid, the definition calls it chan, and
this comment says it is a port. Meanwhile the comment in
cxgb4_queue_tid_release() still says the low bits encode "the Tx channel
number".

chcr_ktls passes tx_info->tx_chan, which comes from
t4_get_tp_port_chan(). On T7 that returns
adap->params.tp.channel_map[pidx], not the port index. In a
two-ports-of-two-channels mode, port 1 could have tx_chan 2, and
cxgb4_tid_ctrlq_idx() would clamp it to port 0. chcr_ktls also uses
tx_info->port_id, not tx_chan, for its other control WRs.

Could the prototype, the comments and the callers agree on whether this
argument is a port or a channel? Along the same lines, the filter paths
now treat f->fs.val.iport as a port index. Is iport a port or a channel
on T7?

>   */
> -static void mk_tid_release(struct sk_buff *skb, unsigned int chan,
> -			   unsigned int tid)
> +static void mk_tid_release(const struct adapter *adap, struct sk_buff *skb,
> +			   unsigned int chan, unsigned int tid)
>  {
>  	struct cpl_tid_release *req;
>  
> -	set_wr_txq(skb, CPL_PRIORITY_SETUP, chan);
> +	set_wr_txq(skb, CPL_PRIORITY_SETUP,
> +		   cxgb4_tid_ctrlq_idx(adap, chan, tid));

[Severity: Medium]
[Finding: main-3-10]
[Sources: opus-5-5]
Does this queue selection survive uld_send()? uld_send() replaces the
control queue index whenever nsftids is set:

drivers/net/ethernet/chelsio/cxgb4/sge.c:uld_send() {
    ...
		/* Single ctrl queue is a requirement for LE workaround path */
		if (adap->tids.nsftids)
			idx = 0;
		return ctrl_xmit(&adap->sge.ctrlq[idx], skb);
    ...
}

adap_init0() sets nsftids when CXGB4_FW_OFLD_CONN is set and
!is_bypass(adap). Nothing excludes a particular chip or core count.

On a multi-core T7 in that configuration, every TID-bound WR from
mk_tid_release(), set_tcb_field(), set_filter_wr() and
cxgb4_del_hash_filter() would end up on ctrlq[0]. Should the single
control queue requirement and the TID group routing be reconciled, or
one of them disabled on multi-core T7?

>  	req = __skb_put(skb, sizeof(*req));
>  	INIT_TP_WR(req, tid);
>  	OPCODE_TID(req) = htonl(MK_OPCODE_TID(CPL_TID_RELEASE, tid));

[ ... ]

> @@ -1806,7 +1808,7 @@ static void process_tid_release_list(struct work_struct *work)
>  					 GFP_KERNEL)))
>  			schedule_timeout_uninterruptible(1);
>  
> -		mk_tid_release(skb, chan, p - adap->tids.tid_tab);
> +		mk_tid_release(adap, skb, chan, p - adap->tids.tid_tab);

[Severity: Medium]
[Finding: main-2-6]
[Sources: opus-5-5]
Is p - adap->tids.tid_tab the absolute TID here?
cxgb4_queue_tid_release() stores the slot relative to tid_base:

	void **p = &t->tid_tab[tid - t->tid_base];

That means this call passes tid - tid_base. On T6 and T7, adap_init0()
sets tids.tid_base from LE_DB_ACTIVE_TABLE_START_INDEX_A, which can be
non-zero.

cxgb4_tid_ctrlq_idx(adap, chan, tid) would then compute the group from
(tid - tid_base) & mask. Can that differ from the real TID's group, so
the deferred release goes out on the wrong core group's queue?

The CPL also carries the relative TID through INIT_TP_WR() and
MK_OPCODE_TID(). That part was already there before this patch, but
adding tid_base back here would fix both.

>  		t4_ofld_send(adap, skb);
>  		spin_lock_bh(&adap->tid_release_lock);
>  	}

[ ... ]

> @@ -1847,7 +1849,7 @@ void cxgb4_remove_tid(struct tid_info *t, unsigned int chan, unsigned int tid,
>  
>  	skb = alloc_skb(sizeof(struct cpl_tid_release), GFP_ATOMIC);
>  	if (likely(skb)) {
> -		mk_tid_release(skb, chan, tid);
> +		mk_tid_release(adap, skb, chan, tid);

[Severity: Medium]
[Finding: main-5-15]
[Sources: opus-5-5]
The commit message says that keeping the port argument lets unconverted
ULDs "release TIDs on the right queue as well". Doesn't this also move
the release off the queue the ULD used for its earlier WRs on the same
TID?

Take chcr_ktls_dev_add() as an example. chcr_init_tcb_fields() queues
several NO_REPLY SET_TCB_FIELDs via chcr_set_tcb_field() on
ctrlq[tx_info->port_id]. On failure or timeout, the goto free_tid path
calls cxgb4_remove_tid() right away. That now sends CPL_TID_RELEASE on
ctrlq[port * num_up_cores + group(tid)].

On a multi-core T7 these are two egress queues with no ordering between
them. Can the release be processed first, so the remaining SET_TCB_FIELDs
modify a freed or reused TCB? On T4 to T6 both WRs went to the same
queue, and its FIFO ordering covered this.

>  		t4_ofld_send(adap, skb);
>  	} else
>  		cxgb4_queue_tid_release(t, chan, tid);

[ ... ]

> @@ -5515,6 +5517,21 @@ static int adap_init0(struct adapter *adap, int vpd_skip)
>  		adap->vres.ddp.size = val[4] - val[3] + 1;
>  		adap->params.ofldq_wr_cred = val[5];
>  
> +		/* On T7 with multiple uP cores, each TID is owned by one core
> +		 * group and TID bound work requests must be sent on an egress
> +		 * queue of that group.
> +		 */
> +		if (CHELSIO_CHIP_VERSION(adap->params.chip) >= CHELSIO_T7 &&
> +		    adap->params.num_up_cores > 1) {
> +			params[0] = FW_PARAM_DEV(TID_QID_SEL_MASK);
> +			ret = t4_query_params(adap, adap->mbox, adap->pf, 0, 1,
> +					      params, val);
> +			if (!ret && val[0]) {
> +				adap->params.tid_qid_sel_mask = val[0];
> +				adap->params.tid_qid_sel_shift = ffs(val[0]) - 1;
> +			}

[Severity: Medium]
[Finding: main-1-3]
[Sources: opus-5-5]
Only a non-zero check is applied to the firmware mask. Does anything
make sure the mask is contiguous, and that (mask >> shift) + 1 is not
larger than num_up_cores?

cxgb4_tid_ctrlq_idx() clamps the port but not the group:

	return port * adap->params.num_up_cores +
	       cxgb4_tid_qid_group(adap, tid);

uld_send() then passes the result straight to
ctrl_xmit(&adap->sge.ctrlq[idx], skb).

If the group is >= num_up_cores, the WR lands on another port's queue.
For the last port it lands on a ctrlq[] entry that was never allocated.
A non-contiguous mask such as 0x00010001 could index past
ctrlq[MAX_CTRL_QUEUES].

A mask of 0xffffffff gives shift 0, and cxgb4_tid_qid_ngroups() wraps
to 0. That causes a modulo or divide by zero in:

  - alloc_sge_txq_uld()
  - t4_sge_alloc_ctrl_txq() (index % ngroups, now reachable because
    the mask can be non-zero)
  - cxgb4_uld_tid_qid_sel_update()

setup_sge_txq_uld() also stores max_t(int, ntxq, ngroups * nports) in
the u16 ntxq, while tid_qid_rr is sized from the untruncated value. With
a wide mask, can per_port - group in cxgb4_uld_tid_qid_sel_update()
underflow and *qid index past uldtxq[]?

The group is also passed to FW_EQ_OFLD_CMD_COREGROUP_V() without
masking it with FW_EQ_OFLD_CMD_COREGROUP_M.

Would it make sense to validate the mask here, and disable TID based
selection when it doesn't match num_up_cores?

> +		}
> +
>  		if (caps_cmd.niccaps & htons(FW_CAPS_CONFIG_NIC_HASHFILTER)) {

[ ... ]

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c
> index 23244cdfc1bc6..6443102c5fb41 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c

[ ... ]

> @@ -783,6 +822,74 @@ void cxgb4_uld_enable(struct adapter *adap)
>  	mutex_unlock(&uld_mutex);
>  }
>  
> +/**
> + * cxgb4_uld_tid_ctrlq_id_sel_update - select the control queue for a TID
> + * @dev: net device of the adapter
> + * @tid: TID the work requests will carry
> + * @ctrlq_index: in: any control queue index of the port, normally the base
> + *		 index port * num_up_cores; out: the port's control queue in
> + *		 the uP core group owning @tid. Calling it again on the result
> + *		 is harmless.

[ ... ]

> +void cxgb4_uld_tid_ctrlq_id_sel_update(struct net_device *dev, u32 tid,
> +				       u16 *ctrlq_index)
> +{
> +	struct adapter *adap = netdev2adap(dev);
> +
> +	if (!adap->params.tid_qid_sel_mask)
> +		return;
> +
> +	*ctrlq_index = cxgb4_tid_ctrlq_idx(adap,
> +					   *ctrlq_index / adap->params.num_up_cores,
> +					   tid);
> +}
> +EXPORT_SYMBOL(cxgb4_uld_tid_ctrlq_id_sel_update);

[Severity: High]
[Finding: main-1-0]
[Sources: opus-5-5]
Neither cxgb4_uld_tid_ctrlq_id_sel_update() nor
cxgb4_uld_tid_qid_sel_update() has a caller in the tree, and no ULD
reads lld->num_up_cores. This is the last patch of the series. Is the
TID based selection named in the subject reached by any ULD at all?

The ULDs still index control queues by port:

drivers/infiniband/hw/cxgb4/cm.c:import_ep()
	ep->ctrlq_idx = cxgb4_port_idx(pdev);

drivers/target/iscsi/cxgbit/cxgbit_cm.c:cxgbit_offload_init()
	csk->ctrlq_idx = cxgb4_port_idx(ndev);

drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c:chcr_set_tcb_field()
	set_wr_txq(skb, CPL_PRIORITY_CONTROL, tx_info->port_id);

With num_up_cores = 2, port 1's TID-bound control WRs go to ctrlq[1],
which is port 0's second per-core queue. Doesn't that send them on the
wrong port, and to a core group that has nothing to do with the TID?

libcxgb's cxgb_mk_tid_release() still does
set_wr_txq(skb, CPL_PRIORITY_SETUP, chan). The two CPL_TID_RELEASE
builders now follow different rules.

The kernel-doc above expects the base index port * num_up_cores as
input, and no ULD has that value. A ULD passing its current ctrlq_idx (a
port index) would get port = ctrlq_idx / num_up_cores, which folds ports
0 through num_up_cores - 1 onto port 0.

On the Tx side, alloc_sge_txq_uld() now spreads the shared offload
queues over core groups. The ULDs still choose txq_idx without regard to
the TID, for example txq_idx = port * step in iw_cxgb4 and cxgbit. Won't
WRs for TIDs outside the chosen queue's group still reach the wrong core
group?

[ ... ]
