Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408787;
	b=v0j0MOJjrk3iPxjjkSKr1uLaMcg0+BnY2rK7wopAg4PhK6bvwIt0wW5nHorw4jxVTg7F
	 TxWn1hR4gmyWEjjh4LxBujzp+dqmDCG5Cp4TJn1EzfWT5pAD0WzQ5tC4AWF4bTIrjbVMn
	 LFySmK/Det+OjR7wuxivBDxrCAHZZTMD0gX7F+zrQYycJCoyc86KvruSvOD0o7Q5lUXkl
	 yzJ1Np5worpOsZXBL0OgRJXOmgWq8KGgyRpYuacPYmQfUm/rSxkrUtxxskWa1bRTkMCRC
	 LJTFRRIFOlNBQC3vyVxGGVmDEm7HAJKMm4gHIuT30RNEDep8LeRKvgT+4KFh7vUgMrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408787;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Xic8FBFPPhSlsRiBoYcS+ZHtkS32gfz+LlubbdHCrhA=;
	b=qGU8+3Fm2sVPFuXklBkRZnnZ5gyKWjtmdV3OJDohBPuPYffbXKOlX77oDAYexFx8z8Ln
	 8CMCsmrJlQJBwa72Pm7mad7nriILHfgZ1qFuWo7Jp1XwBh5Hdp0VOzgRG2R+A8FUAlXnK
	 FOzIJJHJE4oIYPZ7qs7b4mcpmLOzy1FcITsQD3obzJH62rIa4+6ruN2UyoKg2p+EucPWO
	 aXxIfzD9yoEhz9MgMhDBFBuzni1l+QlXPMPs2w48PAFGAioCLyGl0goTXF9qSr3a9maAA
	 3kRwTCAYrmzz89/lUPXgCUuxczdkK7SVjZyCT4xVTYhCp4WJT/2ikzVrYJ6qJiG0CAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aW8VDNGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567B9606A32A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 21:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aW8VDNGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82931F000DA;
	Sun, 27 Dec 2026 21:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408787;
	bh=Xic8FBFPPhSlsRiBoYcS+ZHtkS32gfz+LlubbdHCrhA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aW8VDNGnRYAA3bKwhA1pQgTUKjlXENhLZUnc3kpDJavTaiFaIVPsidn60qUsD9K6u
	 idKo354no4YVFq77nqaLvMAdHqGPeUlYI25YDfZJhrHa0qBMN5Hwq3brsSG615BkZY
	 st7v7br6gJFBHwIQ77autxSrTI3jxqclUXe3gpqJmak9i/E3iEn5zrLEHFR5HZG1N2
	 NAmMrU4f4i45dFci3xhCNM5zX7sc+1WdqV7TXRuX6dHh42rXDST2otaMWjRysI2X/W
	 PYzH9pqj+W+xVDTOChhlQWdLqbUGa+do3lxYWG14eimguTcmHqSbEth+k7Yz2s1Al4
	 Kvu0+QAG/3qfg==
Subject: Re: [PATCH 2/2] netlink: rewind msg_iter when a send fails
From: netdev-bot+sashiko@kernel.org
To: axboe@kernel.dk
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, kuniyu@google.com
Date: Sun, 27 Dec 2026 21:59:46 +0000
Message-ID: <179840878640.179043.1327769143674113776@kernel.org>
In-Reply-To: <20261222213917.288217-3-axboe@kernel.dk>
References: <20261222213917.288217-3-axboe@kernel.dk>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the destination address includes a multicast group
  (dst_group != 0), the new revert lets the same message be broadcast…
- [Low] With the iterator restored, an io_uring SEND/SENDMSG to a netlink
  socket whose destination receive buffer is full now busy-retries.
- [Low] The patch fixes a user-visible bug (liburing issue #1707): an
  io_uring SEND/SENDMSG on a netlink socket completes with -ENODATA…

--

netlink: rewind msg_iter when a send fails

This patch rewinds msg->msg_iter in netlink_sendmsg() when
security_netlink_send() or netlink_unicast() fails after the payload has
been copied into the skb. The goal is to let callers like io_uring retry
a SEND or SENDMSG that got -EAGAIN with the same msghdr, rather than
completing with -ENODATA.

Link: https://github.com/axboe/liburing/issues/1707

> Link: https://github.com/axboe/liburing/issues/1707
> Signed-off-by: Jens Axboe <axboe@kernel.dk>

[Severity: Low]
Should this have a Fixes: tag? The -ENODATA completion in the liburing
issue comes from the zero length check in netlink_sendmsg():

	if (len == 0) {
		pr_warn_once("Zero length message leads to an empty skb\n");
		return -ENODATA;
	}

That check was added by:

Fixes: f123cffdd8fe ("net: netlink: af_netlink: Prevent empty skb by adding a check on len.")

>From that commit on, a retry on a consumed iterator fails with -ENODATA.
The patch also has no Cc: stable.

> diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
> index ee573ba6396dc..1b518d42665da 100644
> --- a/net/netlink/af_netlink.c
> +++ b/net/netlink/af_netlink.c
> @@ -1917,7 +1917,7 @@ static int netlink_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>  	err = security_netlink_send(sk, skb);
>  	if (err) {
>  		kfree_skb(skb);
> -		goto out;
> +		goto out_revert;
>  	}
>  
>  	if (dst_group) {
> @@ -1926,6 +1926,10 @@ static int netlink_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>  	}
>  	err = netlink_unicast(sk, skb, dst_portid, msg->msg_flags & MSG_DONTWAIT);
>  
> +out_revert:
> +	/* Nothing was sent, don't leave the iterator consumed for a retry */
> +	if (err < 0)
> +		iov_iter_revert(&msg->msg_iter, len);

[Severity: Medium]
Is the "Nothing was sent" comment accurate when dst_group is set?

Between the two hunks, netlink_sendmsg() has already delivered the
message to the multicast group before netlink_unicast() runs:

	if (dst_group) {
		refcount_inc(&skb->users);
		netlink_broadcast(sk, skb, dst_portid, dst_group, GFP_KERNEL);
	}
	err = netlink_unicast(sk, skb, dst_portid, msg->msg_flags & MSG_DONTWAIT);

netlink_broadcast_filtered() queues a clone to every bound mc_list
member. Suppose netlink_unicast() then gets -EAGAIN from
netlink_attachskb(), because the destination receive buffer is full or
NETLINK_S_CONGESTED is set. The group listeners already have the
payload, but the iterator is rewound anyway.

On -EAGAIN under IO_URING_F_NONBLOCK, io_send() and io_sendmsg() reissue
the request with the same kmsg->msg. Every reissue runs all of
netlink_sendmsg() again, including netlink_broadcast().

Netlink uses datagram_poll() and never charges the sender's
sk_wmem_alloc, so arming apoll reports EPOLLOUT right away:

io_queue_async()
  io_arm_poll_handler() -> IO_APOLL_READY
  io_req_task_queue()
    io_sendmsg()->netlink_sendmsg()->netlink_broadcast()

This repeats until io_req_alloc_apoll() runs out of APOLL_MAX_RETRY and
the request moves to io-wq.

Can one SQE sent without MSG_DONTWAIT deliver about 128 copies of the
same multicast message this way? Before this patch, the first reissue
hit the len == 0 check and returned -ENODATA before scm_send() or the
broadcast. Listeners saw the message only once.

NETLINK_USERSOCK grants NL_CFG_F_NONROOT_SEND. An unprivileged sender
whose unicast peer is not reading looks like enough to trigger this.

Should the revert be skipped once the broadcast has gone out? Should the
commit message also cover the dst_group case?

[Severity: Low]
Even without dst_group, does this turn a full destination receive buffer
into a burst of immediate reissues for io_uring?

The -EAGAIN depends on the receiver's state in netlink_attachskb():

	if ((rmem == skb->truesize || rmem <= READ_ONCE(sk->sk_rcvbuf)) &&
	    !test_bit(NETLINK_S_CONGESTED, &nlk->state)) {

The sender's poll is datagram_poll() in netlink_ops, which only checks
sock_writeable() on the sender. netlink_alloc_large_skb() does not
charge the sender's write memory, so EPOLLOUT is always reported.

As a result, io_arm_apoll() returns IO_APOLL_READY and io_queue_async()
requeues the request at once. Each pass allocates a new skb, copies up
to sk_sndbuf - 32 bytes and runs security_netlink_send() again. This
continues until APOLL_MAX_RETRY runs out and the request finally blocks
in netlink_attachskb() from io-wq.

The commit message describes the new behaviour as "waiting for room and
sending the message". Does that only happen after about 127 wasted
reissues? Could the commit message mention this?

>  out:
>  	scm_destroy(&scm);
>  	return err;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222213917.288217-1-axboe%40kernel.dk
