Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869368;
	b=Ik8kheNPUwCFK2oDD5kDQywb9vshJkSxmdgVbAU6dAoCjlSEF3rPQty9vZ0mcsQwwoB3
	 T753XKtMkZgfrToZ2Zf+zKNGo5biKdUrvEWIVOAgyelKMm8RDndM7hasMLVBTwq+bdJe+
	 nkXnEv+EDz17H9y83uF/g65tpk5TUSqf9F+GrT2NpPKLUKapGpkW4t2/x+HOjvewtACxm
	 XJqbD8O9mRQr3ojEP/Z4fUhYko1uhKp0iFHX8bGA/EpuMHtbVsjRHIRz4kHUb62hFeJAZ
	 HQ+KzrxSts+pcaX7ilVOCa3fIpkwEpgRADmRoQC/cXXDKlNOfaiB0zcGXcO+77y0DuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869368;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EOjXApK14ylKstrttZUSIRbrAs4IxL9H79dmh3j6qRc=;
	b=io2rMjP8y8pCSS+dtOgP2bBNpomWHoZSsh1c/CLilbL7X2QSrlOKCh2mocyQ4gNBFG+C
	 PxrTTdgwd5w+akIf/i8c85d300tEEQQqxP/gj964RshfjTdzoMFmXt/PAA2LGdVa24PAK
	 2PNDSmKX1tpW65ji7pAk+PwwfsmP/D+NLcd3vMgEySdigXr8hY2tOFJPA+3DR4NhORrPY
	 kCR1TXr8tALJtmj3bxA76U9UOJ15kQexnyF3UfV6ByzfQHDei3OaBjb/+ezHsDbc1D98C
	 Dr9+ajvYW5H+sutRUYH/m95Am3G2NBtAuLykQmnvqSuS1A7lbevKyLyxvBzvBlfjelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy+c2TSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4716606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy+c2TSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BC71F000DA;
	Mon, 21 Dec 2026 16:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869368;
	bh=EOjXApK14ylKstrttZUSIRbrAs4IxL9H79dmh3j6qRc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zy+c2TSVG65XY3FwKZBltDg6jn1fn0Qlv9DoSRW8BZDIW+FzOcONcB1tgS12aDaYi
	 4aBc7PkRyK/BG+2n4VSWFQdPJTKj7bEbRHP2jW+H1plIUlhQe6Ln0T5zyRJfwMN007
	 20OR9KPS0QpMZXrCQczyd6XSvxkI4A7z1Q7WwCHEZPKrSxyOZrKPoSsYDrWZ6XxdT3
	 1hADTyOxPaUmtBEs/Uc5u/tnbt2rdL3StNKUDS+qtBOipml8SxXaWzXba5PW8+vdi4
	 dP6DMGungHoCzVn9t7tkjXuh7Ow8MrvVO3eSERXeLKoWW56bjXE5B+99ujknfLOYLt
	 BKWbD8Gw3mEnw==
Subject:
 Re: [PATCH net] rocker: Annotate concurrent accesses to FDB ageing intervals
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: jiri@resnulli.us, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, qikeyu2017@gmail.com,
 horms@kernel.org, sfeldma@gmail.com, idosch@mellanox.com,
 netdev@vger.kernel.org, jianhao.xu@seu.edu.cn, ziwenwang@seu.edu.cn
Date: Mon, 21 Dec 2026 16:09:27 +0000
Message-ID: <179786936721.3147.4568861337494983344@kernel.org>
In-Reply-To: <20261217152713.2521186-1-runyu.xiao@seu.edu.cn>
References: <20261217152713.2521186-1-runyu.xiao@seu.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (3) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch says it annotates concurrent accesses to the FDB
  ageing intervals, but one concurrent writer is still a plain store.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the FDB
  cleanup timer can dereference a freed ofdpa_port.
- [High] This problem wasn't introduced by this patch, but aged-out
  learned FDB entries are leaked.
- [High] This problem wasn't introduced by this patch, but learn/age-out
  notification work items can run after their ofdpa_port and net_device…
- [Medium] This problem wasn't introduced by this patch, but a cleanup
  run that is already in progress can cancel the immediate run the…

--

rocker: Annotate concurrent accesses to FDB ageing intervals

This patch adds READ_ONCE() and WRITE_ONCE() annotations to the switch
and port FDB ageing intervals. ofdpa_fdb_cleanup() reads them from the
timer callback. ofdpa_port_attr_bridge_ageing_time_set() writes them when
the bridge configuration changes.

> diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> index 1e0558bd78c3b..79d6317c83328 100644
> --- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
> +++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> @@ -1972,7 +1972,7 @@ static void ofdpa_fdb_cleanup(struct timer_list *t)
>  	struct ofdpa_port *ofdpa_port;
>  	struct ofdpa_fdb_tbl_entry *entry;
>  	struct hlist_node *tmp;
> -	unsigned long next_timer = jiffies + ofdpa->ageing_time;
> +	unsigned long next_timer = jiffies + READ_ONCE(ofdpa->ageing_time);

[Severity: Medium]
Is there still a writer of ofdpa->ageing_time without an annotation?
ofdpa_init() arms the timer to fire right away, and only then sets the
field with a plain store:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_init() {
    ...
	timer_setup(&ofdpa->fdb_cleanup_timer, ofdpa_fdb_cleanup, 0);
	mod_timer(&ofdpa->fdb_cleanup_timer, jiffies);

	ofdpa->ageing_time = BR_DEFAULT_AGEING_TIME;
    ...
}

The timer softirq can run ofdpa_fdb_cleanup() before that store. This
can happen on IRQ exit on the same CPU, or on another CPU if
ofdpa_init() is preempted and migrated.

rocker->wpriv comes from kzalloc() in rocker_world_init(), so the
callback can read 0 and re-arm at round_jiffies_up(jiffies). fdb_tbl is
still empty at that point, so nothing breaks at runtime. Still, only
the reader side of this pair is annotated.

The commit message says:

    The QEMU test also included fixes for port teardown and timer
    initialization.

Is that timer initialization fix needed before this patch? It isn't
named here, so a backport that follows the Fixes: tags would still
have the mismatch.

Could the store move before mod_timer(), or at least use WRITE_ONCE()?
Could the commit message also reference the companion patch?

The plain store to ofdpa_port->ageing_time in ofdpa_port_pre_init()
doesn't look concurrent. It runs before register_netdev(), so no FDB
entry can reference the port yet.

>  	unsigned long expires;
>  	unsigned long lock_flags;
>  	int flags = OFDPA_OP_FLAG_NOWAIT | OFDPA_OP_FLAG_REMOVE |
> @@ -1985,7 +1985,7 @@ static void ofdpa_fdb_cleanup(struct timer_list *t)
>  		if (!entry->learned)
>  			continue;
>  		ofdpa_port = entry->key.ofdpa_port;
> -		expires = entry->touched + ofdpa_port->ageing_time;
> +		expires = entry->touched + READ_ONCE(ofdpa_port->ageing_time);

[Severity: High]
This is a pre-existing issue, but can ofdpa_port point to a freed port
here? Port teardown frees the ofdpa_port before the cleanup timer is
stopped:

rocker_remove_ports()
    rocker_world_port_fini()
        ofdpa_port_fini()
            ofdpa_port_ig_tbl(ofdpa_port, OFDPA_OP_FLAG_REMOVE);
    unregister_netdev()
    rocker_world_port_post_fini()
        kfree(rocker_port->wpriv);
    free_netdev()
...
rocker_world_fini()
    ofdpa_fini()
        timer_delete_sync(&ofdpa->fdb_cleanup_timer);

ofdpa_port_fini() doesn't remove the fdb_tbl entries whose
key.ofdpa_port is this port. The only per-port purge is
ofdpa_port_fdb_flush(), which runs on STP state changes.

That flush returns early on the first ofdpa_port_fdb_learn() error,
such as an ofdpa_flow_tbl_bridge() allocation failure or a
rocker_cmd_exec() failure. Any entries it hasn't reached yet stay in
the table.

It can also race with ofdpa_port_ev_mac_vlan_seen(). That function
runs in hard IRQ from rocker_event_irq_handler(), checks stp_state
without synchronization, and can add a learned entry after the flush.

If a learned entry survives, this READ_ONCE() reads freed memory. If
the entry looks expired, the freed pointer then goes to
ofdpa_port_fdb_learn(), which uses pport, bridge_dev and ofdpa and
submits commands.

The commit message says port teardown fixes exist separately, but they
aren't part of this patch.

>  		if (time_before_eq(expires, jiffies)) {
>  			ofdpa_port_fdb_learn(ofdpa_port, flags,
>  					     entry->key.addr,

[Severity: High]
This isn't a bug introduced by this patch, but can the learn work queued
from here run after the ofdpa_port and its net_device are freed?
ofdpa_port_fdb_learn() stores the raw pointer without taking a
reference, then queues the work on system_wq:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_port_fdb_learn() {
    ...
	lw->ofdpa_port = ofdpa_port;
    ...
	schedule_work(&lw->work);
    ...
}

The work dereferences the pointer later:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_port_fdb_learn_work() {
    ...
	rtnl_lock();
	call_switchdev_notifiers(event, lw->ofdpa_port->dev, &info.info, NULL);
	rtnl_unlock();
    ...
}

Teardown never waits for this work. ofdpa_fini() only flushes
rocker->rocker_owq, and only after all ports have been freed.

A work item can be queued shortly before removal, from here or from the
hard IRQ MAC_VLAN_SEEN path. It then blocks on RTNL while
unregister_netdev() holds it.

Once RTNL is released, rocker_remove_ports() goes on to kfree() the
ofdpa_port and free_netdev() the device, and the work then runs on
that freed memory.

[Severity: High]
This is a pre-existing issue, but does this path leak the aged-out
struct ofdpa_fdb_tbl_entry? Right after this call the entry is only
unlinked:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_fdb_cleanup() {
    ...
			ofdpa_port_fdb_learn(ofdpa_port, flags,
					     entry->key.addr,
					     entry->key.vlan_id);
			hash_del(&entry->entry);
    ...
}

ofdpa_port_fdb() allocates each entry with kzalloc_obj(). Once the
entry is out of the hash, nothing else points to it. The only place an
FDB entry is freed is kfree(found) in the explicit-remove branch of
ofdpa_port_fdb().

ofdpa_port_fdb_flush() and ofdpa_fini() also call hash_del() without
kfree(). ofdpa_fini() does the same for the flow, group, internal VLAN
and neigh tables.

Learning is on by default (BR_LEARNING in ofdpa_port_pre_init()). A
peer that keeps sending frames with new source MACs creates entries
that leak once they age out.

> @@ -2505,12 +2505,13 @@ static int
>  ofdpa_port_attr_bridge_ageing_time_set(struct rocker_port *rocker_port,
>  				       u32 ageing_time)
>  {
> +	unsigned long ageing = clock_t_to_jiffies(ageing_time);
>  	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
>  	struct ofdpa *ofdpa = ofdpa_port->ofdpa;
>  
> -	ofdpa_port->ageing_time = clock_t_to_jiffies(ageing_time);
> -	if (ofdpa_port->ageing_time < ofdpa->ageing_time)
> -		ofdpa->ageing_time = ofdpa_port->ageing_time;
> +	WRITE_ONCE(ofdpa_port->ageing_time, ageing);
> +	if (ageing < READ_ONCE(ofdpa->ageing_time))
> +		WRITE_ONCE(ofdpa->ageing_time, ageing);
>  	mod_timer(&ofdpa_port->ofdpa->fdb_cleanup_timer, jiffies);

[Severity: Medium]
This isn't a bug introduced by this patch, but can a cleanup run that is
already in progress cancel the immediate run requested here?

Say ofdpa_fdb_cleanup() is running on another CPU and has already read
the old intervals. This mod_timer() sets the timer to expire right
away. The callback's last re-arm then replaces that with a later time
computed from the old values:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_fdb_cleanup() {
    ...
	mod_timer(&ofdpa->fdb_cleanup_timer, round_jiffies_up(next_timer));
}

A shorter ageing interval then may not take effect until the old
minimum interval has passed. Learned FDB entries stay in hardware
longer than configured.

READ_ONCE()/WRITE_ONCE() don't change this ordering. Would it help to
re-arm with timer_reduce() in the callback?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217152713.2521186-1-runyu.xiao%40seu.edu.cn
