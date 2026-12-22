Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917092;
	b=B06GMKEL9TupgAJmPLaRzwCkUj2CtJvn4C4wearLSWAyiYHGA3m6ctODtH70DDS6RW3z
	 Z3mofxluZOhTpU9R9XQJ9tvpEvUgNx00EVHHpCR47a3LLeWMbQZ8tBEdVBsW3xS9i9UXU
	 dzUKqHl2a5GpuBIXAXA4lOtatUko790QrUhecXUvvUs6C2M7EIFJue81SjgpN9aoHHuGR
	 HhTE6uRE1mxntIKUGmuNUDMDMdkfiPi8OdtUjY9Ab5WDjGXFWOc+F8SJts7MBjHmuaEUZ
	 jDlgFRMHQMez2kmOQNszpRqxtM73h0bkhKB/8RXqRnK9Il544bYAtEv/pB2WMAwMbFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917092;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6D5H9zp5v6YNCLE+wRGKsoKK0qyTV8xB7UVgCvVDy9w=;
	b=L4p5fIB38BoGR4pPgJ/rgoTY5g74upLdqt+nlvGvSEXZWfqOfS8TvfVVjhAwEyfKwFam
	 mXqYUc7lodb4s/4eQjY5ztO9YXTCLv9RJslNnzPRfNnBL+6CVtaWfdSNQvKaQXhYafkAk
	 z4jXOb2JtKuDCqwxaAXnGASVNNPO4TQiLAfOIhyjqdho1tqJbQRZWW/gkKEfP61kjozv0
	 SkJfU0sAl/D2tobV0poQuQ+0l9msCIODV5pcubmabEnimNUQibKR4sTWHJDuhUf5Mzj6q
	 /kYfL6kmAFr/Z2bRkV4hSLP9RB5JXW+1paj8HthUfK9r9I8Rw44Ffq8yM8EUX+6iGZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjn3YISc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D53606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjn3YISc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4E6F1F000D9;
	Tue, 22 Dec 2026 05:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797917091;
	bh=6D5H9zp5v6YNCLE+wRGKsoKK0qyTV8xB7UVgCvVDy9w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Yjn3YIScyybJfK7JelwRH4K8SmcVllXIpC6Eu32i23B3o08unrF5VXGRKkrA/u9zS
	 Mc0SdAQQPN419aqH9SbFluiqFOe1RmZ5YKqng10TEIBgBa8qG9Uhrvg0AXftZAbRah
	 asIqpDKuO58Pk8k46DVzNB4EbnCdBrqP4L9IVFSH7TD/WYus2Fo8996qS/z/t3Cq++
	 7HMkVMxqg6B2fBzsKi2sW9f+rnUppK7Yv0p/IrtX89eRkxukhb+FIsKic4cDPtAAuP
	 W+KvMi2YIuWEHBczrReYwQOIjdrsAEnv1WxueP/BHehyfk6P4Z7rC9ajxA5ibTUsBQ
	 BXIhh0RqXhC9Q==
Subject: Re: [PATCH net] net/sched: cls_api: erase block->ports using
 insert-time ifindex
From: netdev-bot+sashiko@kernel.org
To: xy@heapracer.io
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Date: Tue, 22 Dec 2026 05:24:50 +0000
Message-ID: <179791709044.3133.12810552203870425210@kernel.org>
In-Reply-To: <20261218052448.2344143-1-xy@heapracer.io>
References: <20261218052448.2344143-1-xy@heapracer.io>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes the xa_erase() key, but it leaves the same bug
  class it claims to close (walkers of block->ports dereferencing a…

--

net/sched: cls_api: erase block->ports using insert-time ifindex

The patch stores the ifindex used at xa_insert() time in struct
tcf_block_ext_info. tcf_block_put_ext() then erases block->ports with that
stored key instead of the current dev->ifindex. This keeps a stale
net_device pointer from staying in a shared block's ports xarray when the
device's ifindex changes during a netns move before the Qdisc is destroyed.

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fed..87336583352f1 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c

[ ... ]

> @@ -1565,12 +1566,10 @@ EXPORT_SYMBOL(tcf_block_get);
>  void tcf_block_put_ext(struct tcf_block *block, struct Qdisc *q,
>  		       struct tcf_block_ext_info *ei)
>  {
> -	struct net_device *dev = qdisc_dev(q);
> -
>  	if (!block)
>  		return;
>  	if (tcf_block_tracks_dev(block, ei))
> -		xa_erase(&block->ports, dev->ifindex);
> +		xa_erase(&block->ports, ei->dev_ifindex);

[Severity: High]
This fixes the erase key. Can the walkers of block->ports still touch a
freed net_device on the delayed destroy path, though? Nothing seems to wait
for an RCU grace period between this xa_erase() and the final netdev_put().

The commit message says:

  "Because the Qdisc retains a net_device reference until after
   ops->destroy() completes in __qdisc_destroy(), the entry is erased
   before netdev_wait_allrefs_any() can release the net_device."

That ordering holds. However, it doesn't cover RCU readers that loaded the
pointer just before the erase.

Here is the delayed path, where an unlocked filter request holds the Qdisc
reference taken in __tcf_qdisc_find():

qdisc_put_unlocked()
  __qdisc_destroy()
    ops->destroy()  (clsact_destroy / ingress_destroy)
      tcf_block_put_ext()
        xa_erase(&block->ports, ei->dev_ifindex);
    ...
    netdev_put(dev, &qdisc->dev_tracker);

The rest of the destroy doesn't block for a grace period.
mini_qdisc_pair_swap() only does RCU_INIT_POINTER() plus
start_poll_synchronize_rcu(). __tcf_block_put() runs on a shared block that
is still referenced, and tcx_entry_free() uses kfree_rcu.

If the device is being unregistered at the same time, the waiter in
net/core/dev.c does this:

netdev_wait_allrefs_any() {
    ...
		rcu_barrier();
    ...
			msleep(wait);
    ...
		list_for_each_entry(dev, list, todo_list)
			if (netdev_refcnt_read(dev) == 1)
				return dev;
}

A netdev_put() during the msleep() lets the next check return the device.
netdev_run_todo() then reaches netdev_release(), which frees it
synchronously:

	/* no need to wait for rcu grace period:
	 * device is dead and about to be freed.
	 */
	kfree(rcu_access_pointer(dev->ifalias));
	kvfree(dev);

Meanwhile, tcf_blockcast_redir() and tcf_blockcast_mirror() in
net/sched/act_mirred.c walk block->ports under RCU. They dereference the raw
pointers without taking a reference:

	xa_for_each(&block->ports, index, dev) {
		if (index == exception_ifindex)
			continue;

		if (!dev_prev)
			goto assign_prev;

		tcf_mirred_to_dev(skb, m, dev_prev,
				  dev_is_mac_header_xmit(dev_prev),
				  mirred_eaction, retval);

tcf_blockcast_redir() also holds dev_prev across a full tcf_mirred_to_dev()
call.

The normal unregister path looks safe only because
unregister_netdevice_many_notify() calls synchronize_net() after
dev_shutdown() and before dropping dev_registered_tracker. The delayed
qdisc_put_unlocked() path has no equivalent.

Would this need a synchronize_net() between the erase and the final
netdev_put() on this path? Another option would be a tracked reference for
each block->ports entry.

The same window also seems to exist for a plain device delete before this
patch.

>  	tcf_chain0_head_change_cb_del(block, ei);
>  	tcf_block_owner_del(block, q, ei->binder_type);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218052448.2344143-1-xy%40heapracer.io
