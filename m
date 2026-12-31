Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744977;
	b=2DxqGbO0Rt8aOTutoGeIVfejYLqvJDEaekvPZrz9bY+tBtlVSXztBRFMuhX8ALhjpFxj
	 vO7BV2SalKoUU51/8xKCRCi0sYIqp9HCemQvXM7QCTePla5YgxhG7MB8IyvKZB06vT3q6
	 SWmf43tZCPQ4eKrhXjfYLrh1TmYQ23wY8hZsgLq5mwyQci0u7LNKuyD6eUg9WydXkMf3S
	 YPcXWPGDMiumREuQegOHjxIuGdeLTK4u5Eqn/tOsoNNZwWgrITrRzIgh8QUPWI34POBip
	 nDKpP+gMxCsHePzc4EG+oYChKeWgVJQ2E/G2VUY2hyJ/4avbPObgxZQHwe4gnyDja0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744977;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N/5snKCzGLfAfaIKi41z9rBerjQsz6cO9ccXsKqeKhM=;
	b=qbUUagdHWZ76op4O5z5S9V8/Gpw5G0izi+ydMYMcFNU4mLqkUPv/5EDafGF505h+Mi4k
	 i+qcNiZAEsoMmaBbr8OEwCmxEYWoEPpEqXEmfMif+IukLdx1B9DOCqf7mwa4uQTdMC27i
	 qKCRvZlxBt/wJMGyb3lcQMa2DzO6JP83WZXHEDvu8qzJdlTLk0AoUphZIX/GbAF6gCGcj
	 nNrjI0t4+EJ7EMg+wsYUqrP8quXrPNme6uft2V22yFX0bjnHfjPlza8dvI5jL23f+zUqH
	 iuykPrAzIntPiXAZwYtbTsASIGHWwGjrB/YUd/LJGhZGshK14jhRE+VsZIiMJH8ecKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp7G8EiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C17606A68D
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp7G8EiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9EEC1F000E0;
	Thu, 31 Dec 2026 19:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744977;
	bh=N/5snKCzGLfAfaIKi41z9rBerjQsz6cO9ccXsKqeKhM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cp7G8EiBUcPpOv1BgnCKrOYOyegNms3EJYC9M/pmfoCVFSYsaciQfiW3Q9zitR4B2
	 opm4wfC69YeyXhnM2YEyVGeCCrSRKqTLa/1bjDhf7XE097G6cHA8MZGgOV+azxuX5w
	 5Q1B/ij2PjQtJRMq63MZ3Ir+0YxyR2tmm2U/BfJGb5WMN/K3Sm+Yu34bu+F7qwjjzb
	 k7EAx+zkvyP/78BG/4QFpCwrNH7xF4IfkRr+/Z83pESxPUp5DFnNq2pth5zKufhTWe
	 O2HroDZK4heSLJqLNhJH5Wfk4haGFARrUFMBOoa6v0MNF9bQyjqprJ+oNbP5T9tbKT
	 c73cyuAfdKNXw==
Subject:
 Re: [PATCH net v2] i40e: Take mac_filter_hash_lock in debugfs vsi dump
From: netdev-bot+sashiko@kernel.org
To: 18983559317@163.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Thu, 31 Dec 2026 19:22:56 +0000
Message-ID: <179874497628.2435140.5094613276951303840@kernel.org>
In-Reply-To: <20261229072159.387078-1-18983559317@163.com>
References: <20261229072159.387078-1-18983559317@163.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 (3) · Medium: 1 (1) · Low: 0 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] i40e_dbg_dump_vsi_seid() in
  drivers/net/ethernet/intel/i40e/i40e_debugfs.c drops pf->switch_mutex…
- [High] Holding pf->switch_mutex does not protect the vsi->netdev
  dereferences in i40e_dbg_dump_vsi_seid() (i40e_debugfs.c lines 74-85).

Unanswered issues:
- [Medium] The patch makes i40e_dbg_dump_vsi_seid() call dev_info() once
  per MAC/VLAN filter while holding vsi->mac_filter_hash_lock with…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the other
  debugfs handlers in i40e_debugfs.c still look up a VSI and use it with…
- [High] This problem wasn't introduced by this patch, but
  i40e_validate_cloud_filter() in…
- [High] This problem wasn't introduced by this patch, but the ring loops
  in i40e_dbg_dump_vsi_seid() index vsi->rx_rings (line 196),…
- [Medium] This problem wasn't introduced by this patch, but the debugfs
  command parsers read past the end of the heap buffer for short…
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for i40e_dbg_dump_vsi_seid() (i40e_debugfs.c line 55) describes @pf as…
- [Low] This problem wasn't introduced by this patch, but an out-of-range
  positive SEID given to 'dump vsi' can select a different VSI instead…
- [Low] This problem wasn't introduced by this patch, but the new
  mac_filter_hash_lock section in i40e_dbg_dump_vsi_seid() does not…

--

i40e: Take mac_filter_hash_lock in debugfs vsi dump

This commit takes pf->switch_mutex in i40e_dbg_dump_vsi_seid() to keep the
VSI from being released while "dump vsi <seid>" runs. It also takes
vsi->mac_filter_hash_lock around the MAC filter hash walk and the
vsi->active_filters readout, so the dump cannot follow filters that
i40e_sync_vsi_filters() has unlinked and freed.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
> index 0b52509cb14c4..9a0467b894616 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
> @@ -62,10 +62,12 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)

[Severity: Low]
This is a pre-existing issue, but the kernel-doc above
i40e_dbg_dump_vsi_seid() in i40e_debugfs.c describes @pf as "the i40e_pf
created in command write".

i40e_dbg_command_write() doesn't create a PF, it uses the existing one:

	struct i40e_pf *pf = filp->private_data;

Could the @pf description be corrected?

>  	struct i40e_vsi *vsi;
>  	int i, bkt;
>  
> +	mutex_lock(&pf->switch_mutex);
>  	vsi = i40e_dbg_find_vsi(pf, seid);

[Severity: High]
This isn't a bug introduced by this patch, but do the other debugfs handlers
in i40e_debugfs.c need the same protection for the VSI lookup?

These use the pointer from i40e_dbg_find_vsi() without pf->switch_mutex:

    i40e_dbg_dump_desc()
    i40e_dbg_command_write(): "del vsi", "add pvid", "del pvid"
    i40e_dbg_netdev_ops_write(): "change_mtu", "set_rx_mode", "napi"

i40e_dbg_dump_vsi_no_seid() also walks pf->vsi[] unlocked, and
i40e_dbg_dump_vf() dereferences the slot with no lock or NULL check:

	vsi = pf->vsi[vf->lan_vsi_idx];
	dev_info(&pf->pdev->dev, "vf %2d: VSI id=%d, seid=%d, qps=%d\n",
		 vf_id, vf->lan_vsi_id, vsi->seid, vf->num_queue_pairs);

If i40e_vsi_release() runs concurrently, for example from a VF reset, can
these handlers use a freed VSI, or a NULL one in i40e_dbg_dump_vf()?

Can two concurrent "del vsi <seid>" writes from separate opens also free the
same VSI twice? Both can get the same pointer from i40e_dbg_find_vsi(), and
i40e_vsi_release() uses set_bit(__I40E_VSI_RELEASING), which doesn't reject
the second caller.

i40e_vsi_clear() then still reaches kfree(vsi) when the slot is already
NULL:

	if (!pf->vsi[vsi->idx]) {
		...
		goto unlock_vsi;
	}
	...
unlock_vsi:
	mutex_unlock(&pf->switch_mutex);
free_vsi:
	kfree(vsi);

[Severity: Low]
This is a pre-existing issue, but can an out-of-range positive seid select
the wrong VSI here?

i40e_dbg_command_write() parses the seid into an int, and
i40e_dbg_find_vsi() rejects only negative values. The value is then narrowed
to u16 by the helper in i40e.h:

i40e_pf_get_vsi_by_seid(struct i40e_pf *pf, u16 seid)

With "dump vsi 65552" (0x10010), the lookup would match VSI 16 if it exists,
and i40e_dbg_dump_vsi_seid() would print "vsi seid 65552" above the data for
VSI 16.

>  	if (!vsi) {
>  		dev_info(&pf->pdev->dev,
>  			 "dump %d: seid not found\n", seid);
> +		mutex_unlock(&pf->switch_mutex);
>  		return;
>  	}
>  	dev_info(&pf->pdev->dev, "vsi seid %d\n", seid);

[Severity: High]
Does pf->switch_mutex protect the vsi->netdev dereferences that follow this
line in i40e_dbg_dump_vsi_seid()?

	if (vsi->netdev) {
		struct net_device *nd = vsi->netdev;

		dev_info(&pf->pdev->dev, "    netdev: name = %s, state = %lu, flags = 0x%08x\n",
			 nd->name, nd->state, nd->flags);

i40e_vsi_release() in i40e_main.c frees the netdev without taking
switch_mutex. Only the final i40e_vsi_clear() call takes it and removes the
VSI from pf->vsi[]:

	if (vsi->netdev) {
		free_netdev(vsi->netdev);
		vsi->netdev = NULL;
	}
	i40e_vsi_clear_rings(vsi);
	i40e_vsi_clear(vsi);

With a VMDq2 VSI created by "add vsi", can this happen?

CPU1 ("dump vsi <seid>")            CPU2 ("del vsi <seid>")
mutex_lock(&pf->switch_mutex)
vsi = i40e_dbg_find_vsi()
nd = vsi->netdev
                                    i40e_vsi_release()
                                      free_netdev(vsi->netdev)
reads nd->name, nd->flags, ...

Moving the unlock to the end of the dump wouldn't close this one. Would the
netdev need its own protection, or could i40e_vsi_release() unpublish the
VSI or detach the netdev under a lock that the dump also holds?

> @@ -92,6 +94,8 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)
>  		dev_info(&pf->pdev->dev, "    MAC address: %pM Port MAC: %pM\n",
>  			 pf->hw.mac.addr,
>  			 pf->hw.mac.port_addr);
> +
> +	spin_lock_bh(&vsi->mac_filter_hash_lock);
>  	hash_for_each(vsi->mac_filter_hash, bkt, f, hlist) {
>  		dev_info(&pf->pdev->dev,
>  			 "    mac_filter_hash: %pM vid=%d, state %s\n",

[Severity: Medium]
Can this keep bottom halves disabled for a long time when the VSI has many
MAC/VLAN filters?

i40e_dbg_dump_vsi_seid() now calls dev_info() once per filter with
mac_filter_hash_lock held. If a legacy (non-nbcon) or boot console is
registered, printk flushes each line synchronously from this context.

That would stall other users of the lock, such as i40e_sync_vsi_filters()
and the VF MAC/VLAN handlers, and could trigger soft lockup warnings.

Would it work to copy the filters to a temporary buffer under the lock and
print them after the unlock?

[Severity: High]
This isn't a bug introduced by this patch, but does
i40e_validate_cloud_filter() in i40e_virtchnl_pf.c have the same problem
that is being fixed here?

It walks vsi->mac_filter_hash twice without mac_filter_hash_lock when a VF
sends a cloud filter request with a destination MAC and no destination IP:

	if (mask.dst_mac[0] && !mask.dst_ip[0]) {
		vsi = pf->vsi[vf->lan_vsi_idx];
		f = i40e_find_mac(vsi, data.dst_mac);
		...
		if (mask.vlan_id) {
			hash_for_each_safe(vsi->mac_filter_hash, bkt, h, f,
					   hlist) {

If the host changes the VF MAC at the same time, i40e_ndo_set_vf_mac() calls
i40e_sync_vsi_filters(), which frees the unlinked filters outside the lock:

			hlist_del(&f->hlist);
			kfree(f);

Can the walk then read a freed filter, or follow ->hlist.next into the
private deletion list?

The v2 changelog says an inaccurate claim about all other readers was
removed. Could the commit message mention that this unlocked reader remains?

> @@ -102,7 +106,9 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)
>  		 vsi->active_filters, vsi->promisc_threshold,

[Severity: Low]
This is a pre-existing issue, but the vsi->promisc_threshold read in
i40e_dbg_dump_vsi_seid() isn't synchronized with its writers by
mac_filter_hash_lock.

i40e_sync_vsi_filters() in i40e_main.c updates it after dropping the lock:

	spin_unlock_bh(&vsi->mac_filter_hash_lock);
	...
		vsi->promisc_threshold = 0;
	...
		vsi->promisc_threshold = (vsi->active_filters * 3) / 4;

If the dump runs between that unlock and one of these assignments, can the
printed active_filters and promisc_threshold come from different updates?

>  		 (test_bit(__I40E_VSI_OVERFLOW_PROMISC, vsi->state) ?
>  		  "ON" : "OFF"));
> +	spin_unlock_bh(&vsi->mac_filter_hash_lock);
>  	nstat = i40e_get_vsi_stats_struct(vsi);
> +	mutex_unlock(&pf->switch_mutex);

[Severity: High]
Is it too early to drop switch_mutex here? i40e_dbg_dump_vsi_seid() keeps
using the VSI until the end of the function.

nstat isn't a copy, because i40e_get_vsi_stats_struct() returns
&vsi->net_stats. After this unlock the function still reads nstat->*,
vsi->net_stats_offsets, vsi->num_queue_pairs, the rx_rings, tx_rings and
xdp_rings arrays, vsi->info, vsi->tc_config and the vsi->bw_* fields.

If i40e_vsi_release() is waiting for the mutex in i40e_vsi_clear(), can this
happen?

CPU1 ("dump vsi <seid>")            CPU2 (i40e_vsi_release())
                                    i40e_vsi_clear()
                                      mutex_lock() blocks
mutex_unlock(&pf->switch_mutex)
                                      i40e_vsi_free_arrays()
                                      pf->vsi[vsi->idx] = NULL
                                      mutex_unlock()
                                      kfree(vsi)
reads nstat->rx_packets, ...

The later rcu_read_lock() covers only the i40e_ring objects, which are freed
with kfree_rcu(). The VSI and the ring pointer arrays use plain kfree().

The commit message says:

    Hold pf->switch_mutex across i40e_dbg_dump_vsi_seid() to prevent the VSI
    from being released concurrently

Should the mutex_unlock() move to after the last vsi access, so the code
matches that description?

[Severity: High]
This is a pre-existing issue, but can the ring loops further down in
i40e_dbg_dump_vsi_seid() index a NULL or freed ring pointer array during a
reset?

	struct i40e_ring *rx_ring = READ_ONCE(vsi->rx_rings[i]);
	...
	struct i40e_ring *tx_ring = READ_ONCE(vsi->tx_rings[i]);
	...
	struct i40e_ring *xdp_ring = READ_ONCE(vsi->xdp_rings[i]);

The checks for a NULL ring run only after the array has been indexed.

i40e_vsi_reinit_setup() in i40e_main.c frees and reallocates the arrays on a
VSI that is still in pf->vsi[], without switch_mutex or a grace period:

	i40e_vsi_free_arrays(vsi, false);
	i40e_set_num_rings_in_vsi(vsi);
	ret = i40e_vsi_alloc_arrays(vsi, false);

When XDP is being enabled, i40e_xdp_setup() also sets the program before the
rebuild allocates xdp_rings:

	old_prog = xchg(&vsi->xdp_prog, prog);

	if (need_reset) {
		...
		i40e_reset_and_rebuild(pf, true, true);

In that window i40e_enabled_xdp_vsi() is true while vsi->xdp_rings is still
NULL. Holding switch_mutex to the end of the dump wouldn't close this race.

>  	dev_info(&pf->pdev->dev,
>  		 "    net_stats: rx_packets = %lu, rx_bytes = %lu, rx_errors = %lu, rx_dropped = %lu\n",
>  		 (unsigned long int)nstat->rx_packets,

[Severity: Medium]
This isn't a bug introduced by this patch, but do the debugfs command
parsers in i40e_debugfs.c read past the end of cmd_buf for short commands?

The buffer is sized from the write length, so the last valid index is count:

	cmd_buf = kzalloc(count + 1, GFP_KERNEL);

Without a trailing newline, these writes appear to go past it:

"dump" (count = 4), in i40e_dbg_command_write():
	if (strncmp(&cmd_buf[5], "switch", 6) == 0) {

"dump desc" (count = 9), in i40e_dbg_command_write():
	if (strncmp(&cmd_buf[10], "rx", 2) == 0) {

"change_mtu" (count = 10), in i40e_dbg_netdev_ops_write():
	cnt = sscanf(&cmd_buf[11], "%i %i",
		     &vsi_seid, &mtu);

Separately, the "dump desc rx|tx|xdp" branches don't check the sscanf()
result before passing the values on:

	int ring_id, desc_n;
	...
	cnt = sscanf(&cmd_buf[12], "%i %i %i",
		     &vsi_seid, &ring_id, &desc_n);
	i40e_dbg_dump_desc(cnt, vsi_seid, ring_id,
			   desc_n, pf, RING_TYPE_RX);

With "dump desc rx <seid>", is ring_id used uninitialized in the
i40e_dbg_dump_desc() range check?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229072159.387078-1-18983559317%40163.com
