Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866246;
	b=ZJjxuJvl/nvY1KXK/Cak3JeMCNCKleNB4F2dUhUfSJm9ZDpcppq5CM/4An/QoPMU/E5I
	 D94pGuHsUJocUMZYKq7+DwLa9+n9J/5iyyHg30P5SqQcURv1IlWvLAkUn2wY7EXm6APTn
	 oY5FaFE0P6IYhXwjg8Fh8vVxNhYJhPpKvsoBzdAbkl6eMTukDSLEIRMdRuNF7MNZ3CvfX
	 4+zEBTH03eUr79rOUrMJBUZWEe4ZczgkOrng5CrLX8K+mLYmJ+TFpHZgXmp2AT39dMc+b
	 IbshWWrvlUFgA39lUxIyiSrwn1DoYyxP/P9rRbdh4ZhXbJV9pmqHN+JiRArOnA2IDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XUi9ekU8BHnLi4WglNVjwtgdRosz8xnkOzAoZ5uPN1w=;
	b=yGq1IkxtBRBscdmQylEVkgH2ooEyqS4/hxJ2Uh1mdy3kZOuZQ4Gon5juPY3umpe/XgYu
	 XhGYMXTslLUWDLYLNHxDZyBpGZ0q5Id5rTHerFufppKKWXilr5NHZbPxlhKyB2xbFPEiv
	 k+rZU/nv8ISC0ZuOMqlSQTcieLg+sTXw1RGDtPS27UTxE2i3xx2Vs8/T1oPHmpOVkUma8
	 ft5aYlJlqHQNuHMF0LSTOKIiAGl7qWF3udi6uuGPrdTb//076OkMLw36Skp49nV4YVYBz
	 /6XarOcAcxkzLiOGSSmOEMuka6DDG1bmPHQ5zdsIPIo8WqwRbTFvHpDN57SFfcyG3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1wNCy8p;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E3C606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E3C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1wNCy8p
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so287149485a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866244; x=1797471044; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUi9ekU8BHnLi4WglNVjwtgdRosz8xnkOzAoZ5uPN1w=;
        b=Z1wNCy8pPmIdQUNHMcKrmuS5TKDS8jiK+YIJOK0RgsEvpz4TIQhKNPnyMj/Fwna39O
         clHoSxyj7AdJgeeNMVCZQO9Tej6+MMsUYqp8v3LdWpw28UrwMg66GU9kSHzcPQVHWWyH
         VkhTN9OMdfxDX0HUpnoiuQE5D3xFoApyGmTbjLYNNY0XVLvIMrX/6wDoCBDEVIpZrZO0
         r7wOA2Rf5YU1/3em2avzkTMGgTFTZNk15ggxEmkyyg0/HqPwDkBqom0nWVl8OCbPUW5D
         phmRXgI3Ni7k+Dlot4BxcLakW4Wt7fX3WX8vsG667/M2ds1vKU/enp9GAEyji51kVczy
         lmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866244; x=1797471044;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XUi9ekU8BHnLi4WglNVjwtgdRosz8xnkOzAoZ5uPN1w=;
        b=xD4RWRLBaH1aGp9Y4Zxr3sLXK+Ia4wongIlVQZz1mnhyAyINxeh5vUQo5LHE1fJmI3
         F+RmjpYluINBxD7reCyUcFZkVCxOiIJQtx2DoWJNOn/YUxU2yfvcgj1RZWyhnL/55krY
         ZhYWpoX9zW2uOJbRj6UFOCOindErp51s5S/KYBomSNcj7OphF1nXS5JHCI7UZO1PD2ux
         hGWYgFyNuyua+I7IIpx5X3AnTeUco0V+bNja4wmHqCx7noki1HuBJ4bqgGhJGE0Pib9n
         rm5oxgjuWurhSQNnSU2B7ywGviihZmBPGC7nmIauhZc6rF9FmZsOok2Epg82lf2MYJTA
         fp9Q==
X-Forwarded-Encrypted: i=1; AL+hErHtIZAv+jTaycRQzApxvEP0ecrkjv5g/40dkJpRDorQ2kGQjl3i0NPdeaEoNFxKp/cN6pOGkeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GD185xFjB8Wvh54xALEnenltR0uFQ1DIECyhJma/+y0hB9oNj
	Hlq4gpCm+IdjnR9jd6Wyd1cZkAaOQH4xtvJoiO5SbOck9yUUPM4WEDhBXujpKSW8rh4T9cDvBvU
	Xk+6q0mBI8Q==
X-Received: from qkay18.prod.google.com ([2002:a05:620a:a092:b0:945:d798:e6f4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2586:b0:949:5fee:afc6
 with SMTP id af79cd13be357-94ac2ea257cmr828854885a.63.1796866243927; Wed, 09
 Dec 2026 17:30:43 -0800 (PST)
Date: Wed,  9 Dec 2026 20:30:41 -0500
In-Reply-To: <20261201221556.251018-12-bharat@chelsio.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201221556.251018-12-bharat@chelsio.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210013041.2821896-1-willemb@google.com>
Subject: Re: [PATCH net-next v6 11/12] cxgb4: extend debugfs support for T7 adapters
From: Willem de Bruijn <willemb@google.com>
To: bharat@chelsio.com
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, davem@davemloft.net, 
	kuba@kernel.org, edumazet@google.com, pabeni@redhat.com, 
	andrew+netdev@lunn.ch, harshitha.vr@chelsio.com
Content-Type: text/plain; charset="UTF-8"

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
--- Patch [11]: [PATCH net-next v6 11/12] cxgb4: extend debugfs support for T7 adapters ---
commit c1cf32af52d56f84c8a190243ed56b56e401ef38
Author: Potnuri Bharat Teja <bharat@chelsio.com>

cxgb4: extend debugfs support for T7 adapters

This commit extends the cxgb4 debugfs support to T7. It adds a core_N
directory per uP core for the CIM LA, CIM queue and devlog files, plus the
T7 IBQ/OBQ and trace4..trace7 files. Each debugfs file now gets a struct
t4_linux_debugfs_data (adapter, core and per file data) instead of an
encoded adapter pointer, and the patch also changes the T7 trace RSS
register selection and the L2T loopback port.

> Extend the debugfs support for T7 and its multiple uP cores.

[Severity: Medium]
[Finding: main-1-0]
[Sources: opus-5-5]
The commit message covers the per core CIM, devlog and queue files, the T7
trace RSS registers and the L2T loopback change. Should it also describe
the other functional changes in the diff? These are not mentioned:

  - a new T7 MPS TCAM read path and indirect MPS_T5_CLS_SRAM_H_A reads in
    mps_tcam_show(), with iteration now bounded by
    params.arch.mps_tcam_size
  - new T7 "PM RX Cache Stats" in pm_stats_show()
  - new trace4..trace7 files
  - reworked edc/mc/hma files (MC_SPLIT_F gating of mc1, the T6 hma size
    switched from EXT_MEM1_SIZE_G() to EXT_MEM_SIZE_G(), and
    MA_HOST_MEMORY_BAR_A on T7)
  - the tids label "EOTID" becoming "UOTID" on all chips, and HPFTID now
    shown only on chips newer than T5
  - the mbox owner string "unknown" becoming "FW Deferred"
  - the T6 cim_la row count dropping by one, along with the "+1" comment
  - mem_region_show() switching to u64 and a wider format
  - a NULL adapter->clipt check in clip_tbl_show()

Several of these change the output on existing T4 to T6 adapters, not only
on T7. The diff also has a lot of unrelated whitespace and declaration
reordering. Could this be split into smaller patches?

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
> index 2fbd6438652ec..84e3ca467bd77 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c

[ ... ]

> @@ -791,6 +909,61 @@ static int pm_stats_show(struct seq_file *seq, void *v)
>  		seq_printf(seq, "Rx latency    %10u  %20llu\n",
>  			   rx_cnt[i], rx_cyc[i]);
>  	}
> +
> +	if (CHELSIO_CHIP_VERSION(adap->params.chip) >= CHELSIO_T7) {
> +		u32 stats[T7_PM_RX_CACHE_NSTATS];
> +
> +		t4_pmrx_cache_get_stats(adap, stats);
> +
> +		i = 0;
> +		seq_puts(seq, "\n\nPM RX Cache Stats\n");

[ ... ]

> +		seq_printf(seq, "%-40s    %u\n", "Write Overflow Eviction",
> +			   stats[i++]);
> +		seq_printf(seq, "%-40s    %u\n", "Read Overflow Eviction",
> +			   stats[i++]);
> +	}
>  	return 0;
>  }

[Severity: Low]
[Finding: main-2-6]
[Sources: opus-5-5]
t4_pmrx_cache_get_stats() fills all T7_PM_RX_CACHE_NSTATS (27) entries:

	for (i = 0, j = 0; i < T7_PM_RX_CACHE_NSTATS / 3; i++, j += 3) {

but only 25 of them are printed here. Are stats[25] and stats[26] meant to
be skipped? If they are reserved, a comment saying so would help.

[ ... ]

> @@ -1411,18 +1617,13 @@ static unsigned int xdigit2int(unsigned char c)
>  static ssize_t mps_trc_write(struct file *file, const char __user *buf,
>  			     size_t count, loff_t *pos)
>  {
> -	int i, enable, ret;
> -	u32 *data, *mask;
> -	struct trace_params tp;
> -	const struct inode *ino;
> -	unsigned int trcidx;
> +	struct t4_linux_debugfs_data *d = file_inode(file)->i_private;
> +	struct adapter *adap = d->adap;
> +	unsigned int trcidx = d->data;
>  	char *s, *p, *word, *end;
> -	struct adapter *adap;
> -	u32 j;
> -
> -	ino = file_inode(file);
> -	trcidx = (uintptr_t)ino->i_private & 3;
> -	adap = ino->i_private - trcidx;
> +	struct trace_params tp;
> +	u32 *data, *mask, j, reg;
> +	int i, enable, ret;
>  
>  	/* Don't accept input more than 1K, can't be anything valid except lots
>  	 * of whitespace.  Well, use less.

[Severity: High]
[Finding: main-6-12]
[Sources: opus-5-5]
This isn't a bug introduced by this patch, but since this function is
being reworked: what happens on a zero-length write?

mps_trc_write() only rejects count > 1024, and vfs_write() passes
count == 0 through to ->write():

	if (count > 1024)
		return -EFBIG;
	p = s = kzalloc(count + 1, GFP_USER);
	...
	if (s[count - 1] == '\n')
		s[count - 1] = '\0';

With count == 0, doesn't this read s[-1], one byte before the kzalloc(1)
object, and then write to it if that byte happens to be '\n'?

mbox_write() in the same file rejects !count. With trace4..trace7 added on
T7, more files now reach this handler.

[ ... ]

> @@ -1755,8 +2005,19 @@ static int mps_tcam_show(struct seq_file *seq, void *v)
>  			tcamx = t4_read_reg64(adap, MPS_CLS_TCAM_X_L(idx));
>  		}
>  
> -		cls_lo = t4_read_reg(adap, MPS_CLS_SRAM_L(idx));
> -		cls_hi = t4_read_reg(adap, MPS_CLS_SRAM_H(idx));
> +		/* t7b changes MPS_T5_CLS_SRAM_H_A to indirect register */
> +		if (is_t7(adap->params.chip)) {
> +			u32 tmp_ctl = 0;
> +
> +			tmp_ctl |= SRAMWRN_V(0) |
> +				SRAMINDEX_V(idx & SRAMINDEX_M);
> +			t4_write_reg(adap, MPS_T5_CLS_SRAM_H_A, tmp_ctl);
> +			cls_lo = t4_read_reg(adap, MPS_T5_CLS_SRAM_L_A);
> +			cls_hi = t4_read_reg(adap, MPS_T5_CLS_SRAM_H_A);
> +		} else {
> +			cls_lo = t4_read_reg(adap, MPS_CLS_SRAM_L(idx));
> +			cls_hi = t4_read_reg(adap, MPS_CLS_SRAM_H(idx));
> +		}

[Severity: Low]
[Finding: main-5-11]
[Sources: opus-5-5]
This SRAM read and the new T7 TCAM read above both select an index and
then read data, with no lock held:

	t4_write_reg(adap, MPS_CLS_TCAM_DATA2_CTL_A, ctl);
	val = t4_read_reg(adap, MPS_CLS_TCAM0_RDATA1_REQ_ID1_A);

What stops another reader from changing the index between the select
write and the data reads?

The seq_file mutex only serialises readers of one open file.
cudbg_collect_tcam_index() in cudbg_lib.c uses the same registers and also
takes no lock.

Could a second reader of mps_tcam, or an ethtool dump, make this print one
entry's MAC/mask together with another entry's VLD/PF/VF/port map?

[ ... ]

> @@ -3754,32 +4044,175 @@ DEFINE_SHOW_ATTRIBUTE(tp_stats);
>  
>  /* Add an array of Debug FS files.
>   */
> -void add_debugfs_files(struct adapter *adap,
> -		       struct t4_debugfs_entry *files,
> -		       unsigned int nfiles)
> +static void create_debugfs_file_entry(struct t4_linux_debugfs_entry *f,
> +				      const char *name,
> +				      const struct file_operations *ops,
> +				      umode_t mode, unsigned char data)
>  {
> -	int i;
> +	f->name = name;
> +	f->ops = ops;
> +	f->mode = mode;
> +	f->data = data;
> +}

[Severity: Low]
[Finding: main-2-7]
[Sources: opus-5-5]
This isn't a bug, but the "Add an array of Debug FS files." comment now
sits above create_debugfs_file_entry(), which only fills in a single
entry.

Also, t4_read_cim_ibq() and t4_read_cim_obq() are removed, but
cudbg_read_cim_ibq() and cudbg_read_cim_obq() in cudbg_lib.c still have
comments naming them:

	/* t4_read_cim_ibq will return no. of read words or error */
	/* t4_read_cim_obq will return no. of read words or error */

[ ... ]

> +static void add_debugfs_files_multicore(struct adapter *adap)
> +{
> +	static struct t4_linux_debugfs_entry common_files[] = {
>  		{ "cim_la", &cim_la_fops, 0400, 0 },
>  		{ "cim_pif_la", &cim_pif_la_fops, 0400, 0 },
>  		{ "cim_ma_la", &cim_ma_la_fops, 0400, 0 },
>  		{ "cim_qcfg", &cim_qcfg_fops, 0400, 0 },
> -		{ "clk", &clk_fops, 0400, 0 },
>  		{ "devlog", &devlog_fops, 0400, 0 },
> +	};
> +	static struct t4_linux_debugfs_entry t4_files[] = {
> +		{ "ibq_tp0", &cim_ibq_fops, 0400, 0 },
> +		{ "ibq_tp1", &cim_ibq_fops, 0400, 1 },
> +		{ "ibq_ulp", &cim_ibq_fops, 0400, 2 },
> +		{ "ibq_sge", &cim_ibq_fops, 0400, 3 },
> +		{ "ibq_pcie", &cim_ibq_fops, 0400, 4 },
> +		{ "ibq_ncsi", &cim_ibq_fops, 0400, 5 },

[Severity: Medium]
[Finding: main-1-1]
[Sources: opus-5-5]
On T4 to T6, qids 3 and 4 used to be exposed as ibq_sge0 and ibq_sge1. Is
qid 4 really the PCIe queue on those chips? The non-T7 table in
cim_qcfg_show() still names it SGE1:

	static const char * const qname[] = {
		"TP0", "TP1", "ULP", "SGE0", "SGE1", "NC-SI",
		...

If so, ibq_pcie dumps the SGE1 inbound queue on T4 to T6. The same
renaming is in t5_files.

Separately, t4_setup_debugfs() now creates "mc0" on T4, where the old
else branch created "mc":

	case CHELSIO_T4:
	case CHELSIO_T5:
		val = t4_read_reg(adap, MA_EXT_MEMORY0_BAR_A);
		add_debugfs_mem(adap, "mc0", MEM_MC0,
				EXT_MEM0_SIZE_G(val));

EXT_MEM_ENABLE_F and EXT_MEM0_ENABLE_F are the same bit, and
MA_EXT_MEMORY_BAR_A and MA_EXT_MEMORY0_BAR_A are the same register, so
only the file name changes.

Are these renames on pre-T7 adapters intended? The commit message does
not mention them.

[ ... ]

> +	default:
> +		for (i = 0; i < adap->params.num_up_cores; i++) {
> +			snprintf(name, sizeof(name), "core_%u", i);
> +			adap->debugfs_multicore[i] =
> +				debugfs_create_dir(name, adap->debugfs_root);
> +
> +			if (i == 0) {
> +				add_debugfs_files(adap, adap->debugfs_multicore[i], i,
> +						  t7_files, ARRAY_SIZE(t7_files));
> +			}
> +
> +			add_debugfs_files(adap, adap->debugfs_multicore[i], i,
> +					  common_files, ARRAY_SIZE(common_files));

[Severity: Medium]
[Finding: main-1-3]
[Sources: opus-5-5]
common_files includes cim_pif_la and cim_ma_la, so every core_N directory
gets its own copy with coreid set to N. Do those files actually return
per core data?

cim_pif_la_open() and cim_ma_la_open() never read d->coreid:

	t4_cim_read_pif_la(adap, (u32 *)p->data,
			   (u32 *)p->data + 6 * CIM_PIFLA_SIZE, NULL, NULL);

t4_cim_read_pif_la() and t4_cim_read_ma_la() only access the adapter
global CIM_DEBUGCFG_A and LA data registers. That means every
core_N/cim_pif_la shows the same data.

Each copy also reaches the same unserialised sequence in
t4_cim_read_pif_la():

	cfg = t4_read_reg(adap, CIM_DEBUGCFG_A);
	if (cfg & LADBGEN_F)
		t4_write_reg(adap, CIM_DEBUGCFG_A, cfg ^ LADBGEN_F);
	...
	t4_write_reg(adap, CIM_DEBUGCFG_A, cfg);

If two readers overlap, can the second one save cfg after the first has
cleared LADBGEN_F, and then restore it with the LA left disabled?

[ ... ]

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/l2t.c b/drivers/net/ethernet/chelsio/cxgb4/l2t.c
> index 426189d6c25a9..dab34913b15c9 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/l2t.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/l2t.c

[ ... ]

> @@ -425,7 +426,7 @@ struct l2t_entry *cxgb4_l2t_get(struct l2t_data *d, struct neighbour *neigh,
>  	int hash = addr_hash(d, addr, addr_len, ifidx);
>  
>  	if (neigh->dev->flags & IFF_LOOPBACK)
> -		lport = netdev2pinfo(physdev)->tx_chan + 4;
> +		lport = netdev2pinfo(physdev)->lport + 4;
>  	else
>  		lport = netdev2pinfo(physdev)->lport;

[Severity: Low]
[Finding: main-1-2]
[Sources: opus-5-5]
This changes the L2T port programmed for loopback neighbours, which is a
datapath change rather than a debugfs one. It only matters on T7, where
the port init code in t4_hw.c sets the two fields differently:

	pi->tx_chan = t4_get_tp_port_chan(pi->adapter, port);
	pi->lport = port;

The selftest loopback path in sge.c still uses the channel:

	TXPKT_INTF_V(pi->tx_chan + 4);

Does the hardware expect a channel based or a port based loopback number?
As written, one of these two sites looks inconsistent on T7.

Would this be better as a separate patch, next to the change that made
tx_chan and lport diverge?

[ ... ]
