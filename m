Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702689;
	b=WJV+AXUyNeNNSTIEQBopWfyWE/Q+5AwamP50JDlw2RXugxgx2Ybxo+asIsyxl5r7lkdq
	 +aBV/kDW2oGMlkXKQVCwBkGWeAmnqUN7aY3pGmwiAySPfOtfaqvQH8YTSnE2n/iOtUifr
	 Cbrmv8R5cMHiZ+LNQX6rxbC7wGK7gRG4a9kWbbVQaFjNrM8fRTROHLqkPwZf5Q39kopII
	 z/3tFxIknfpiR6Kxtm9p3tRWYR10ZYLjFqkiIjYTDMKLoLsqZFqjpO580QmYxSSHMRf9K
	 roQ0ssgTa1PylOuwndzqZkxa1GhfQgvX3WtvdlsYLn2BdRKTwS+wCkXymmwkh6QTJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702689;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8P7/YHXtXnPcBVaDMaraT8IeXWzH9GbK7JEohWjO4wQ=;
	b=dzmHqw2s+4OKeOTZFJ1Wdg04iarhmsS71iog/9enjRljYasBAodhfUP+UDbg04lOhzbN
	 rNrIywgWU+ocYoETr8j41aAsxu165J5rzF+P308YAdyShj9GP3HxdW+3+hPvEBh8X+6ts
	 +GJOAmL8atnBb7ibN9bsllWFesGMDMatkLj4xtFkTl/GZ1xGuBPQ/57F5u1+yTdTBRVa/
	 m4FDHaF6K8AHmVrIqxSxYB9iBKCkOT5NRzEwiNaZThd6M+PeYJS0mTvopOAFQg527PGuS
	 ArDP0VQLlOoyXOoUYkbDRejJNtySg4sk2RRfn3j7oc6t1vKQd3CsxxMKalCZn8NNz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z57sNoOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F01D606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z57sNoOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996621F000DA;
	Thu, 31 Dec 2026 07:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702689;
	bh=8P7/YHXtXnPcBVaDMaraT8IeXWzH9GbK7JEohWjO4wQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z57sNoOue/L3pPzVwsv7nNb+6QCOQE9kmq/Jmtc1KPdDqqPTocO63L7uN4CLWlv6W
	 Z2vxAp8w1bKEEByMfCph0hxjl41yvvB2ICSwW+OXAIqftlZilPiS98qnpo5v8HLJ6l
	 ++04R/ItCpLW/FT75OUbBVb6E2oKkD6ARrX65CrdGDm4UzqLrBfx2oNLnnMa1Ecc1G
	 BxVionWLLQOZkG3J0bI2CrpzW2V6A+R6/cxvQc0MikRVdLEA42+vD+103IeZT31b+u
	 oaJZOYAqZRKVGoQg4Eqo58ywDmaz9mTqdS5aaZAbWotfSObfDzQGFBxUctngB+k7SF
	 H1qHzLzBffWTQ==
Subject:
 Re: [PATCH net 1/3] packet: hold device reference in packet_sendmsg_spkt()
From: netdev-bot+sashiko@kernel.org
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Thu, 31 Dec 2026 07:38:08 +0000
Message-ID: <179870268815.2435140.3308361434035317591@kernel.org>
In-Reply-To: <20261229164035.659440-2-willemb@google.com>
References: <20261229164035.659440-2-willemb@google.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] packet: dev refcount held across memcpy_from_msg() in
  packet_sendmsg_spkt()
- [Low] The commit message does not describe the user-visible impact of
  the bug or its relationship to the earlier partial fix.
- [Low] The patch adds a new caller of dev_get_by_name() in
  packet_sendmsg_spkt().
- [Low] Removing the retry loop in packet_sendmsg_spkt() also removes the
  post-copy check of the absolute frame size for VLAN-tagged frames.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  packet_sendmsg_spkt() derives the skb layout (reserved headroom, hhlen…

--

packet: hold device reference in packet_sendmsg_spkt()

This commit replaces the RCU lookup and retry loop in packet_sendmsg_spkt()
with a device reference held across sock_wmalloc() and memcpy_from_msg().
This keeps the skb layout and the transmitting device consistent if the
device name moves to another device while the sender sleeps.

> packet_sendmsg_spkt() looks up the device under RCU, drops RCU to sleep
> in sock_wmalloc() and memcpy_from_msg(), then retries the lookup by
> name.
>
> If the name moves to another device across the retry, the skb headroom,
> tailroom, and network header layout match the old device rather than the
> one being transmitted to.

[ ... ]

> Found during an LLM analysis and verified with a custom repro that stalls
> memcpy_from_msg() via userfaultfd, renames spkt0 from tun (hhlen=0) to veth
> (hhlen=14) and resumes.
>
> Fixes: 1a35ca80c1db ("packet: dont call sleeping functions while holding rcu_read_lock()")

[Severity: Low]
This isn't a bug in the code, but could the commit message say what the
repro showed after the rename from tun to veth? For example, was it a crash,
a KASAN report, a malformed frame, or only a wrong network_header offset?

Could it also mention commit 03390aa32e66 ("packet: use consistent
hard_header_len in non-ring send paths"), which was Cc: stable?

That commit added this logic to packet_sendmsg_spkt() in
net/packet/af_packet.c, which this patch deletes:

	/* Keep the allocation-time header length across retry. */
	if (!skb)
		hard_header_len = READ_ONCE(dev->hard_header_len);

The hunks here also depend on the local hard_header_len variable and
LL_RESERVED_SPACE_EX() from that commit, while the Fixes: tag points only at
the much older 1a35ca80c1db.

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 5aa539d04eaad..019e4d11db70e 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c

[ ... ]

> @@ -2019,12 +2021,9 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
>  	 */
>  
>  	saddr->spkt_device[sizeof(saddr->spkt_device) - 1] = 0;
> -retry:
> -	rcu_read_lock();
> -	dev = dev_get_by_name_rcu(sock_net(sk), saddr->spkt_device);
> -	err = -ENODEV;
> +	dev = dev_get_by_name(sock_net(sk), saddr->spkt_device);

[Severity: Low]
This isn't a functional bug, but should packet_sendmsg_spkt() use
netdev_get_by_name() here? The comment above dev_get_by_name() in
net/core/dev.c says:

/* Deprecated for new users, call netdev_get_by_name() instead */

The new reference is untracked and is released with plain dev_put() on both
the success and error exits. It is held across sock_wmalloc(GFP_KERNEL) and
memcpy_from_msg(), which can both sleep.

If the reference delays unregister_netdevice(), the reference tracker output
can't attribute it to this function.

Would netdev_get_by_name(net, name, &tracker, GFP_KERNEL) paired with
netdev_put(dev, &tracker) work here? The current form does match the
dev_get_by_index() and dev_put() use in packet_snd() and tpacket_snd().

>  	if (dev == NULL)
> -		goto out_unlock;
> +		return -ENODEV;
>  
>  	err = -ENETDOWN;
>  	if (!(dev->flags & IFF_UP))
> @@ -2043,58 +2042,53 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
>  		extra_len = 4; /* We're doing our own CRC */
>  	}
>  
> -	/* Keep the allocation-time header length across retry. */
> -	if (!skb)
> -		hard_header_len = READ_ONCE(dev->hard_header_len);
> +	hard_header_len = READ_ONCE(dev->hard_header_len);
>  
>  	err = -EMSGSIZE;
>  	if (len > dev->mtu + hard_header_len + VLAN_HLEN + extra_len)
>  		goto out_unlock;
>  

[ ... ]

> +	reserved = LL_RESERVED_SPACE_EX(dev, hard_header_len);
> +	hhlen = dev->header_ops ? hard_header_len : 0;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
the layout computed here in packet_sendmsg_spkt() still become stale on the
same device?

The device reference pins the net_device, but not its hard_header_len,
header_ops or type. A bond with no slaves can change these in place when its
first slave has a different link type:

bond_enslave()
  bond_setup_by_slave() or bond_ether_setup()

For example, bond_setup_by_slave() in drivers/net/bonding/bond_main.c does:

	bond_dev->header_ops	    = slave_dev->header_ops ?
				      &bond_header_ops : NULL;

	bond_dev->type		    = slave_dev->type;
	bond_dev->hard_header_len   = slave_dev->hard_header_len;

If that happens while the sender is stalled in memcpy_from_msg(), nothing
afterwards compares the layout with the current device state. Would the skb
then be sent with a network_header offset that doesn't match the bond's new
link-layer format?

The old retry loop also kept the original layout in this case, and
packet_snd() uses the same snapshot pattern. The later commit in this series,
"packet: validate TX header length against snapshotted hard_header_len",
handles concurrent header length changes by validating against the snapshot.

> +
> +	err = -ENOBUFS;
> +	skb = sock_wmalloc(sk, len + reserved + dev->needed_tailroom, 0,
> +			   GFP_KERNEL);

[ ... ]

> +	err = memcpy_from_msg(skb_put(skb, len), msg, len);
> +	if (err)
> +		goto out_free;
>  
>  	if (!dev_validate_header(dev, skb->data, len) || !skb->len) {
>  		err = -EINVAL;
> -		goto out_unlock;
> +		goto out_free;
>  	}
>  	if (len > (dev->mtu + hard_header_len + extra_len) &&
>  	    !packet_extra_vlan_len_allowed(dev, skb)) {
>  		err = -EMSGSIZE;
> -		goto out_unlock;
> +		goto out_free;
>  	}

[Severity: Medium]
Can a stalled user copy in packet_sendmsg_spkt() now pin the device
indefinitely?

The reference from dev_get_by_name() is held across sock_wmalloc() and
memcpy_from_msg(), and is only dropped by dev_put() on the exit paths.
If the message buffer is backed by a FUSE mapping or a userfaultfd
region, memcpy_from_msg() can sleep for as long as userspace likes. The
old code held no device reference while sleeping there.

packet_create() only requires CAP_NET_RAW in the user namespace that
owns the netns. With CONFIG_USER_NS=y, could an unprivileged user do the
following?

  - create a veth pair with veth0 in netns1 and veth1 in netns2
  - stall a SOCK_PACKET sendmsg() to veth0 in memcpy_from_msg()
  - destroy netns2

Tearing down veth1 also unregisters its peer veth0, which then waits for
the reference held by the stalled sender:

cleanup_net()
  default_device_exit_batch()
    veth_dellink()
    rtnl_unlock()
      netdev_run_todo()
        netdev_wait_allrefs_any()

With CONFIG_DEBUG_NET_SMALL_RTNL=y the wait would instead be in
rtnl_net_flush_workqueue().

cleanup_net() runs on the single-threaded netns_wq and holds
pernet_ops_rwsem for read. While it is stuck, no other network namespace
on the host can be destroyed, and down_write(&pernet_ops_rwsem) callers
such as register_pernet_subsys() and unregister_pernet_subsys() block
too, which affects module load and unload. In the
netdev_wait_allrefs_any() case the log also fills with repeated
"waiting for %s to become free" messages.

packet_snd() and tpacket_snd() already hold a device reference across
sleeping allocations or user copies behind the same capability check, so
this isn't a new class of exposure for AF_PACKET. It is new for the
SOCK_PACKET path, though.

Is matching packet_snd() an intentional tradeoff here? Or could the name
change be handled without holding the reference across the copy, for
example by repeating the lookup afterwards and failing or rebuilding the
skb if the device or its header layout has changed?

[Severity: Low]
With the retry loop gone, can packet_sendmsg_spkt() now send a VLAN-tagged
frame that exceeds the current MTU plus VLAN_HLEN?

This check now runs only before sock_wmalloc() and memcpy_from_msg():

	if (len > dev->mtu + hard_header_len + VLAN_HLEN + extra_len)
		goto out_unlock;

The remaining check after the copy uses the live dev->mtu, but it is bypassed
when packet_extra_vlan_len_allowed() returns true. That helper looks only at
dev->type and the 802.1Q EtherType, not at how far the frame exceeds the MTU.

For example, on an Ethernet device:

  - a 1518 byte tagged frame passes the first check at MTU 1500
  - the MTU is lowered to 1400 while memcpy_from_msg() is stalled, so the
    limit becomes 1418
  - the frame still reaches dev_queue_xmit()

The old code would have repeated the first check after the copy and returned
-EMSGSIZE.

Should the full bound be repeated on the held device after the copy?
packet_snd() has the same post-copy check without an upper bound, and the old
check was also not atomic with the MTU update in __netif_set_mtu().

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229164035.659440-1-willemb%40google.com
