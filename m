Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907745;
	b=toJivxeBIcp7SWJVxrP8Vx2GzppveBQp52L2wxw1XUK7XEoxNpMWHQl+WPns68GFx4KP
	 vk0Lba/3+Vy/exWTPLFw7IekoV5jRjuEqGjZn6MYXMJk6rvP3p8059mWJ/Jt6jbDOT2SM
	 skC1BavApuc2oJmEpAS+wOKSVx1XSwO6a+OENjROoNEbss0zVdAG6ZfcDmSLAsdF6umKT
	 8hhpwc96VwaTqkTiBKoAbR6a2oLEgLRX9W5BPrChSb3Nf1DGpuEgyHf1lzc+H1j9RHhq3
	 1q9GGU+Fm4e+YyG/lNatiYoQxPA9Dv68XkirJSGZ1anxrHqVpbtfCEfyAE+I8he5CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907745;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Qr6YkT617Jje5Zl+T75pOK7seOE8CTFJ3nDmd6EJF9E=;
	b=cfDHFwTB32gjQVqgm1LKxe2lghaaj9gDQMInmbl0G9PTxgdbUj1ARNF16mluvS/zhhkd
	 dBCEeVZkb7EfNGfeoHia0XcBF92ERrignUUsfA4IBlEViQGRvDkHf9r8B7DZn3Dun3J+O
	 LtMxJdsgLwmJ5Qq9SCkbD3JBQt221yfODgKLrPPyu3GnJkfZ9F0faivA/l3Y+jUAmcLGe
	 cSqLMp1s/wz/sDIfQN3uzMB4DU/uaT3tTkZA/aDtPsnWPRBvipf7lhueXczTGI7wm3Esr
	 4vN3EzQ8LIalO2gwzxN04O1qJiGplt42jVXH+CAyrSeLJiL6vsUvWR7A9l6kXd2+KGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEJSIcZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBFA606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEJSIcZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A07D1F00A11;
	Thu, 10 Dec 2026 13:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907745;
	bh=Qr6YkT617Jje5Zl+T75pOK7seOE8CTFJ3nDmd6EJF9E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LEJSIcZkR5ZP144FERCsbaEDnD6o7ghEAJ7HyWJNlzLEiOni5+29Z69Bg7BZEdCh4
	 rmWoCaQ56/byggwXSvSKjfZex3HecSwsIWQ1j4yPhx0L20aPcIvaHCEr6j8ZLXHFet
	 QLEWQbW6WYRjuL55CWqNJAAFhHUM7JkunUCdfrF3xpJ8NeNWjFGYuMYpAC3FCVqmfL
	 u7FH4WcvytxaYU92fSpe/ydTtx9eZ6BuKRGGwA7GuRy1ZUTgTdfUTAP2MOzmq3IN3Q
	 J4yPOtp3R0rZZEBH14PrxDk79gtdrDEQQlJ32Q4LTwCLHPNrEHR2uRfQUCZg8tiPcA
	 gTKx1M9U42Khg==
Subject:
 Re: [PATCH net-next v1] qlcnic: fix use-after-free of learned MAC filters
From: netdev-bot+sashiko@kernel.org
To: 18983559317@163.com
Cc: shshaikh@marvell.com, manishc@marvell.com, GR-Linux-NIC-Dev@marvell.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 13:02:24 +0000
Message-ID: <179690774400.3148.13664316256236208667@kernel.org>
In-Reply-To: <20261208130201.93748-1-18983559317@163.com>
References: <20261208130201.93748-1-18983559317@163.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (3) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a
  remote-triggerable, unbounded leak of struct qlcnic_filter.
- [High] This problem wasn't introduced by this patch, but a concurrent
  unlink race can oops the kernel.
- [High] This problem wasn't introduced by this patch, but a failed
  allocation leaves the filter state half-initialised and leads to a…
- [Medium] This problem wasn't introduced by this patch, but rx_fhash
  entries are never freed at teardown.

--

qlcnic: fix use-after-free of learned MAC filters

This commit adds an rcu_head to struct qlcnic_filter. It converts the
three kfree() calls in qlcnic_prune_lb_filters() and
qlcnic_delete_lb_filters() to kfree_rcu(). The goal is to keep the
periodic prune from freeing a filter while the lockless TX and NAPI
loopback lookups still dereference it.

> diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
> index e58176badc1f2..bbf97df5079f3 100644
> --- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
> +++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
> @@ -650,7 +650,7 @@ void qlcnic_prune_lb_filters(struct qlcnic_adapter *adapter)
>  				adapter->fhash.fnum--;
>  				hlist_del(&tmp_fil->fnode);
>  				spin_unlock_bh(&adapter->mac_learn_lock);
> -				kfree(tmp_fil);
> +				kfree_rcu(tmp_fil, rcu);

[Severity: High]
Does kfree_rcu() on its own close the race described in the commit
message? The unlink just above is still hlist_del(), which poisons the
node:

include/linux/list.h:hlist_del() {
	__hlist_del(n);
	n->next = LIST_POISON1;
	n->pprev = LIST_POISON2;
}

The lockless reader in qlcnic_send_filter() still walks fhash with
hlist_for_each_entry_safe(). That macro loads the next pointer from the
current node:

	hlist_for_each_entry_safe(tmp_fil, n, head, fnode) {
		if (ether_addr_equal(tmp_fil->faddr, (u8 *)&src_addr) &&

Suppose the TX path has just picked the node the pruner is removing. It
can then read n = LIST_POISON1. The node's memory is now kept alive by
kfree_rcu(), but hlist_entry_safe(LIST_POISON1) returns a non-NULL
bogus pointer, so the next tmp_fil->faddr read faults.

Wouldn't this turn the use-after-free into a poison pointer oops, in the
same prune-vs-lookup window?

The same applies to rx_fhash. qlcnic_find_mac_filter() walks it from the
loopback branch of qlcnic_add_lb_filter() without rx_mac_learn_lock.

The insertion side is not RCU-safe either. qlcnic_send_filter() and
qlcnic_add_lb_filter() publish new nodes with a plain hlist_add_head():

	spin_lock(&adapter->mac_learn_lock);
	hlist_add_head(&(fil->fnode), head);

On weakly ordered CPUs, could a lockless reader see head->first point to
a node whose faddr, vlan_id or next stores are not yet visible?

The other unlink sites, qlcnic_add_lb_filter() on fhash and
qlcnic_delete_rx_list_mac() on rx_fhash, also still use hlist_del().

Would it be better to switch the writers to hlist_del_rcu() and
hlist_add_head_rcu(), and the TX and NAPI readers to
hlist_for_each_entry_rcu()?

[Severity: High]
This is a pre-existing issue, but can the pruner race with another
unlinker here? The victim is picked during an unlocked walk.
qlcnic_sre_macaddr_change() is called outside the lock. The lock is then
taken only around hlist_del(), and nothing rechecks that the node is
still on the list.

In NAPI context, the non-loopback branch of qlcnic_add_lb_filter() also
unlinks fhash nodes when an RX frame's source MAC/VLAN matches:

			if (!ret) {
				hlist_del(&tmp_fil->fnode);
				adapter->fhash.fnum--;
			}

qlcnic_delete_rx_list_mac() does the same on rx_fhash.

Say NAPI unlinks an expired filter A after the pruner has selected it.
The pruner's own hlist_del(&A->fnode) then runs __hlist_del() with
pprev == LIST_POISON2, and fnum is decremented twice.

If NAPI instead unlinks the node the pruner saved as its n cursor, the
pruner loads LIST_POISON1 from that node on the next iteration. This
case doesn't need the node to be expired.

qlcnic_delete_lb_filters() on the close path has the same race.
__qlcnic_down() calls it after netif_tx_disable() but before
qlcnic_napi_disable():

	netif_tx_disable(netdev);
	...
	if (adapter->fhash.fnum)
		qlcnic_delete_lb_filters(adapter);
	...
	qlcnic_napi_disable(adapter);

So "its caller already quiesces TX" in the commit message holds for TX,
but isn't RX still running at that point?

>  			}
>  		}
>  	}
> @@ -665,7 +665,7 @@ void qlcnic_prune_lb_filters(struct qlcnic_adapter *adapter)
>  				adapter->rx_fhash.fnum--;
>  				hlist_del(&tmp_fil->fnode);
>  				spin_unlock_bh(&adapter->rx_mac_learn_lock);
> -				kfree(tmp_fil);
> +				kfree_rcu(tmp_fil, rcu);

[Severity: High]
This isn't a bug introduced by this patch, but can rx_fhash.fhead be
NULL in this loop? qlcnic_alloc_lb_filters_mem() sets
rx_fhash.fbucket_size before the GFP_ATOMIC allocation and does not
reset it when the allocation fails:

	adapter->rx_fhash.fbucket_size = adapter->fhash.fbucket_size;

	head = kzalloc_objs(struct hlist_head, adapter->rx_fhash.fbucket_size,
		            GFP_ATOMIC);

	if (!head)
		return;

__qlcnic_set_multi() then enables learning anyway:

		qlcnic_alloc_lb_filters_mem(adapter);
		adapter->drv_mac_learn = 1;
		if (adapter->flags & QLCNIC_ESWITCH_ENABLED)
			adapter->rx_mac_learn = true;

With fbucket_size non-zero and fhead NULL, this loop reads head->first
from &adapter->rx_fhash.fhead[i]. The NAPI non-loopback branch of
qlcnic_add_lb_filter() does the same through qlcnic_find_mac_filter().

If the earlier fhash allocation fails instead, fhash.fbucket_size is
already set and drv_mac_learn is still 1. Wouldn't qlcnic_send_filter()
then dereference &adapter->fhash.fhead[hindex] in the TX path?

>  			}
>  		}
>  	}
> @@ -692,7 +692,7 @@ void qlcnic_delete_lb_filters(struct qlcnic_adapter *adapter)
>  			adapter->fhash.fnum--;
>  			hlist_del(&tmp_fil->fnode);
>  			spin_unlock_bh(&adapter->mac_learn_lock);
> -			kfree(tmp_fil);
> +			kfree_rcu(tmp_fil, rcu);

[Severity: Medium]
This is a pre-existing issue, but are the struct qlcnic_filter entries in
rx_fhash ever freed? qlcnic_delete_lb_filters() walks only fhash.fhead,
and __qlcnic_down() calls it only when fhash.fnum is non-zero.

On remove, qlcnic_free_lb_filters_mem() frees the bucket array without
walking it:

	if (adapter->rx_fhash.fmax)
		kfree(adapter->rx_fhash.fhead);

This leaks any filters still linked into rx_fhash.

Every caller of qlcnic_prune_lb_filters() is also gated only on
fhash.fnum:

	if (adapter->fhash.fnum)
		qlcnic_prune_lb_filters(adapter);

So rx_fhash entries are not aged out while fhash is empty. Can rx_fhash
then fill up to fmax and stop loopback learning?

[Severity: High]
This isn't a bug introduced by this patch, but the commit message says:

  "this keeps all three free sites of struct qlcnic_filter consistent"

and:

  "qlcnic_delete_rx_list_mac() only unlinks the node and is untouched."

Do the paths that only unlink leak the filter? In the non-loopback
branch of qlcnic_add_lb_filter():

			if (!ret) {
				hlist_del(&tmp_fil->fnode);
				adapter->fhash.fnum--;
			}

and in qlcnic_delete_rx_list_mac():

	if (!ret) {
		hlist_del(&fil->fnode);
		adapter->rx_fhash.fnum--;
	}

In both cases the last reference to the object is dropped. Because fnum
goes down, the fmax checks don't limit re-learning. The next TX from
that MAC allocates a new filter in qlcnic_send_filter(). The next RX
frame that spoofs that source MAC unlinks and leaks it again.

With mac learning enabled, could a peer on the L2 segment grow kernel
memory without bound this way?

A plain kfree() at these sites wouldn't be safe given the lockless TX
walk. They would need hlist_del_rcu() followed by kfree_rcu(), matching
the rest of the conversion.

>  		}
>  	}
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208130201.93748-1-18983559317%40163.com
