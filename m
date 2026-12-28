Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463322;
	b=DYnguHX7bZRxNcAhvsvpHXA5FqqoAPnSCM/afDxwXKl7DoTHOhwCEUiJXlvlcrY34Xz2
	 rOT08lk9Ai0m8P7fsOBMuW0478DyjB9JYxfdDSZc6qCP1zDkFo+uhVToaAUVpTwtsDkJd
	 Ts/1EPX12IxcOZ90Av7SnUqpHXja4iY5W+KjmZOdvFYCbwWrvqRIg4+N0I+XuwCWzi3+f
	 WZDqx8eNmBnNDqcuoX0AIPBYRJsdy2Me6uEIx7qYEa6E45Jx+IEYDU+kEiaaN/0157RFZ
	 sdi0Ha4gq1xSb2JASKW8f8xTMc8TWU5uaQCuUU6K1U2v9YFcmJjsnxh/aRsRt1Irp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463322;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FvPp3XqDgdRYs+uFAL4wuqhCKX7kff5mlAH6j2rz98I=;
	b=pcBusSoqysIpFn9RCjKVF5V1Xx7UBjgAmNlFGiKdGqWjoEojWXAUfHq3oaI5fTBzRpJ7
	 lRHBI3umePTQp8C5GRpEMKoxJ95x0rT0eX0VTMH/Wg3HVfKvarTmPBVacdAYOlNyPvFJC
	 FKaVv+8GzNftZO64SrFycqYHkMLNemwWbiITM/3JDbWIOr+n8y7lUOBT6TxnwGSpbPDbZ
	 ZRDVUz9ItRKcby68Tz0LqIvfyUpmxZeBRC7kLbB7ag4/ax2vMTMvZxx0IeC6aiXJMPrTO
	 xLPcIWUArOS2Tqnc5gLkj9nDiWI96L0coU8oKiDyvPOG7F4VLKh2N1V8GjUUbp1lhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+GrACWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32770606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+GrACWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B4A1F000D9;
	Mon, 28 Dec 2026 13:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463321;
	bh=FvPp3XqDgdRYs+uFAL4wuqhCKX7kff5mlAH6j2rz98I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V+GrACWTTAKClMNRHt5bSv2gcj6ka0fPsh81wD6gZzRsVePJ5jWSiJZEDvJdsampF
	 VfH7fPHpcRF3qzae9zPsCpCkzg8uCzmYTR1QB1jHp0KRkQHQYsPs5mG9le+72iPIV8
	 yMqxTYSpqZ4gwLKy+ZF5QoQcuniesUy62z9jgfNjRLCioe5xPY3337z8NcBqim5ZYI
	 PHLmtnNTk7TvYRxTqRVJqUIJUHRTncOQZcDuOI76JHRekxC5Njk3U70MqXfDY1cDST
	 SlfIFfYsuHMtmJolKWe6d0fy//eqmc+6WNj/VSSlT2URioRWmoSOB/YEF4NjfZ/5ne
	 FrgcdSITi+ZzA==
Subject:
 Re: [PATCH net v1] i40e: Take mac_filter_hash_lock in debugfs vsi dump
From: netdev-bot+sashiko@kernel.org
To: 18983559317@163.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 13:08:40 +0000
Message-ID: <179846332083.179043.7446858469713139531@kernel.org>
In-Reply-To: <20261224130132.1681505-1-18983559317@163.com>
References: <20261224130132.1681505-1-18983559317@163.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 3 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message justifies the fix with "as every other reader
  of the hash does", but that is not true.
- [High] The added lock does not make "dump vsi <seid>" safe when the
  filters are being removed because the VSI itself is being released.
- [Low] i40e_dbg_dump_vsi_seid() now calls dev_info() once per MAC/VLAN
  filter while holding vsi->mac_filter_hash_lock with bottom halves…
- [Low] Two details in the commit message do not match the code.
- [Low] i40e: inaccurate Fixes tag and reader claim in commit message

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but "dump vsi
  <seid>" accepts an out-of-range SEID and can dump a different VSI.
- [Low] This problem wasn't introduced by this patch, but
  i40e_dbg_dump_vsi_seid() reads vsi->active_filters at line 105, after…

--

i40e: Take mac_filter_hash_lock in debugfs vsi dump

This commit takes vsi->mac_filter_hash_lock around the MAC/VLAN filter hash
walk in i40e_dbg_dump_vsi_seid(). The intent is to stop the debugfs dump from
following filters that i40e_sync_vsi_filters() has unlinked and freed.

> i40e_sync_vsi_filters() unlinks the MAC/VLAN filters to be removed from
> vsi->mac_filter_hash under mac_filter_hash_lock, chains them on a private
> list, and frees them after dropping the lock, once the AQ deletion has
> been issued.  i40e_dbg_dump_vsi_seid() walks the same hash with a plain
> hash_for_each() and no lock, so a "dump vsi" issued while filters are
> being removed can follow ->hlist.next into the private list and read
> filters that have already been freed.

[Severity: Low]
This isn't a runtime bug, but could two details in this paragraph be
corrected?

The first is "once the AQ deletion has been issued". For a partially filled
batch, the filters are freed inside the loop and the AQ delete is only issued
afterwards:

drivers/net/ethernet/intel/i40e/i40e_main.c:i40e_sync_vsi_filters() {
    ...
			hlist_del(&f->hlist);
			kfree(f);
		}

		if (num_del) {
			i40e_aqc_del_filters(vsi, vsi_name, del_list,
					     num_del, &retval);
		}
    ...
}

The second is the "dump vsi" trigger. In i40e_dbg_command_write(), the bare
command calls i40e_dbg_dump_vsi_no_seid(), which only lists the VSIs and never
walks the filter hash. Only "dump vsi <seid>" reaches the changed code.

> Take mac_filter_hash_lock around the walk, as every other reader of the
> hash does.

[Severity: High]
Is it accurate that every other reader of the hash takes the lock?

i40e_validate_cloud_filter() does both a lookup and a full walk without
mac_filter_hash_lock when mask.dst_mac[0] is set and mask.dst_ip[0] is clear:

drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c:i40e_validate_cloud_filter() {
    ...
		f = i40e_find_mac(vsi, data.dst_mac);
    ...
		if (mask.vlan_id) {
			hash_for_each_safe(vsi->mac_filter_hash, bkt, h, f,
					   hlist) {
				if (f->vlan == ntohs(data.vlan_id)) {
    ...
}

Neither caller, i40e_vc_add_cloud_filter() or i40e_vc_del_cloud_filter(),
takes the lock, and i40e_find_mac() relies on its caller to hold it.

Can the same use-after-free still be reached from VF cloud filter messages if
the host changes the MAC of that VF at the same time?

CPU0, service task
i40e_clean_adminq_subtask()
    i40e_vc_process_vf_msg()
        i40e_vc_add_cloud_filter()
            i40e_validate_cloud_filter()
                walks vsi->mac_filter_hash, no lock

CPU1, rtnetlink
i40e_ndo_set_vf_mac()
    __i40e_del_filter()
        frees new and failed filters immediately
    i40e_sync_vsi_filters()
        frees the remaining removed filters

The message path does not hold rtnl_lock(), so it isn't serialized against
i40e_ndo_set_vf_mac().

Could the lock be taken around both the lookup and the VLAN walk, here or in a
companion patch? Otherwise, could the changelog be corrected to name this
remaining site?

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
> index 0b52509cb14c4..e3970a04bcd4a 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_debugfs.c
> @@ -92,12 +92,15 @@ static void i40e_dbg_dump_vsi_seid(struct i40e_pf *pf, int seid)

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
"dump vsi <seid>" list the filters of a different VSI when the SEID is out of
range?

i40e_dbg_find_vsi() in i40e_debugfs.c only rejects negative values, then
passes the int to a helper in i40e.h that takes a u16:

i40e_pf_get_vsi_by_seid(struct i40e_pf *pf, u16 seid)

An input of 65536 + N is truncated to N. i40e_dbg_dump_vsi_seid() then prints
the original number as the VSI SEID, followed by the filters of VSI N.

Would rejecting values above U16_MAX in i40e_dbg_find_vsi() make sense?

>  		dev_info(&pf->pdev->dev, "    MAC address: %pM Port MAC: %pM\n",
>  			 pf->hw.mac.addr,
>  			 pf->hw.mac.port_addr);
> +
> +	spin_lock_bh(&vsi->mac_filter_hash_lock);

[Severity: Low]
This isn't a runtime bug, but does the Fixes: tag in the changelog point
at the commit that introduced this race?

278e7d0b9d68 ("i40e: store MAC/VLAN filters in a hash with the MAC
Address as key") only converted the walk in i40e_dbg_dump_vsi_seid()
from list_for_each_entry() on vsi->mac_filter_list to hash_for_each() on
vsi->mac_filter_hash. It didn't remove any locking there, as the walk
was already unlocked.

The locking scheme described in the changelog appears to come from an
earlier commit, 216590355cb0 ("i40e: Lock for VSI's MAC filter list").
That one added mac_filter_list_lock and made i40e_sync_vsi_filters()
move removed filters to tmp_del_list and kfree() them outside the lock.
It covered the paths in i40e_main.c but left the debugfs walk without
the lock. The unlocked walk itself goes back to 02e9c290814c ("i40e:
debugfs interface").

With the current tag, backport tooling could treat a tree that has
216590355cb0 but not 278e7d0b9d68 as unaffected.

Would this be a better tag, or was 278e7d0b9d68 chosen for a reason?

Fixes: 216590355cb0 ("i40e: Lock for VSI's MAC filter list")

The changelog also says that every other reader of the hash takes
mac_filter_hash_lock. i40e_validate_cloud_filter() in
i40e_virtchnl_pf.c doesn't: it calls i40e_find_mac() and then walks
vsi->mac_filter_hash with hash_for_each_safe(), both without the lock.
Could that sentence be reworded when the tag is updated?

[Severity: High]
What keeps the VSI alive here if the filters are being removed because the
VSI itself is being released?

Both mac_filter_hash_lock and mac_filter_hash are embedded in struct i40e_vsi.
i40e_dbg_dump_vsi_seid() in i40e_debugfs.c gets that pointer from
i40e_dbg_find_vsi() with no lock or reference, and i40e_dbg_command_write()
doesn't hold one either.

Can this sequence happen?

CPU0, dump vsi <seid>
i40e_dbg_dump_vsi_seid()
    vsi = i40e_dbg_find_vsi(pf, seid);

CPU1, VF reset
i40e_free_vf_res()
    i40e_vsi_release()
        i40e_sync_vsi_filters(vsi);
        i40e_vsi_clear(vsi);
            kfree(vsi);

CPU0
    spin_lock_bh(&vsi->mac_filter_hash_lock);

A concurrent debugfs "del vsi" command also calls i40e_vsi_release().
i40e_vsi_clear() holds pf->switch_mutex while it clears the pf->vsi[] entry,
but the dump path never takes that mutex.

The unreferenced lookup was there before this patch, but the dump previously
only read the freed VSI. With the lock added, spin_lock_bh() and
spin_unlock_bh() also write to it. The walk and the rest of the dump then keep
dereferencing it.

Should the lookup and the whole dump be serialized against VSI release, in
addition to taking the filter lock?

>  	hash_for_each(vsi->mac_filter_hash, bkt, f, hlist) {
>  		dev_info(&pf->pdev->dev,
>  			 "    mac_filter_hash: %pM vid=%d, state %s\n",
>  			 f->macaddr, f->vlan,
>  			 i40e_filter_state_string[f->state]);
>  	}

[Severity: Low]
Can this loop in i40e_dbg_dump_vsi_seid() in i40e_debugfs.c hold
mac_filter_hash_lock with bottom halves disabled for a long time?

It now calls dev_info() once per filter under the lock. If a legacy
(non-nbcon) or boot console is registered and prints KERN_INFO, each message
can be flushed synchronously from this context.

Other users of the lock, such as i40e_set_rx_mode() and
i40e_sync_vsi_filters(), would spin until the dump finishes.

Would it work to copy the entries to a temporary buffer under the lock and
print them after the unlock?

> +	spin_unlock_bh(&vsi->mac_filter_hash_lock);
>  	dev_info(&pf->pdev->dev, "    active_filters %u, promisc_threshold %u, overflow promisc %s\n",
>  		 vsi->active_filters, vsi->promisc_threshold,

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
i40e_dbg_dump_vsi_seid() in i40e_debugfs.c print a partial active_filters
count here?

The value is read after mac_filter_hash_lock is dropped, while
i40e_sync_vsi_filters() resets and recounts it under the same lock:

drivers/net/ethernet/intel/i40e/i40e_main.c:i40e_sync_vsi_filters() {
    ...
	vsi->active_filters = 0;
	hash_for_each(vsi->mac_filter_hash, bkt, f, hlist) {
		if (f->state == I40E_FILTER_ACTIVE)
			vsi->active_filters++;
    ...
}

If the recount runs right after the unlock, the printed number may not match
the filters just listed. Could active_filters be read into a local variable
before the unlock?

>  		 (test_bit(__I40E_VSI_OVERFLOW_PROMISC, vsi->state) ?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224130132.1681505-1-18983559317%40163.com
