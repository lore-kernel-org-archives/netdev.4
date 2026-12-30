Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662196;
	b=0VtMF6JcTmIP5IWr+HLW3AlSGYvM1chFJ4F0iGIeuOnC5ZZJ2kSn331Y+3TIVHhVlT66
	 rahVPy3e88ILrtCWpL6Dzm54rb9r8dZ/EpsucHRf5L3kxeG12y0nxTWNciParwYzmw9G4
	 qjVIvplbFNly5Rhg13p1JAOtf97Op1iL/18x+nB8+vmKLx+hfkzwMD1k/0XV1Dn1Xb9SU
	 QGCPiqCM+KadVCItYRB9uPJH78UxVaHKSsEmb0BYDxI0tBzWJtN5ER9oc58M0M/Cbq5bO
	 lZ0nzliDVX3q94VY6fLHrXqrCC4ll0MC/WAMRyiVJu/RYE4Y7EbTQYlZlgJjd2Ku4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662196;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KLRNi5kHpHeM8ENOT9zd2i1PsGQjrDc98+BJ/FPHgPw=;
	b=JFMnVzFPTv6e1fr5/YGiBVoHPT2L1BNJYCByxa+4Oio0FnfEsITunYcLDVn1NjhPSYXp
	 0csrdF/y+59naumqqPg0Xs5yVIzWUWs4IWfhhuUK416mNjy18PyLZulFmfvh/gUEk5iYH
	 6u4hn/W6wvpjZZm2BEfRK5cwh1OfRm9h3ZcChzk8wdNBxBfdNi+aRwCbGHHYpQKJz1YhP
	 UnH5qlwdcV6gl/Ai4YvmaZ89/D5Z8bUx+0ch11yAEWF6yhT8z/QIlvxf92bkFnvJsYWo2
	 MAIr8LfhCb4Prrs9Robp1SSOO96wDWYi1upXYVBhydtWavvJqBRA3ImGAs8o4/5GCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aClmCkRc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7596606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aClmCkRc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38F561F000DA;
	Wed, 30 Dec 2026 20:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662195;
	bh=KLRNi5kHpHeM8ENOT9zd2i1PsGQjrDc98+BJ/FPHgPw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aClmCkRcQsu897x5qErs2T0BjCcL5Ak0AGPiRTE/ErQj/cu8ggV66GpNoybeqBs5m
	 KfM9FruKtivKg3A+RO8TdMPU/ijD3O5jxAMLkAvXCwaOv527ToUMajx8F38ZqtWPcN
	 ujzd9+YRGvdi8nw/C9fxF2Ht94E3O6DtoSlSf1G/0S/ygBgmJ+545Y8MpK3XLK4Otv
	 9SdHK2HAGKL6jNtA6d9/SoPci7Q6V/aQHLgdmAzLxn6vbMVQQeFX98CqtKIIgHgWd9
	 BqTlOmSEcsg2uSy19N2nxLOeHHzB4cdzAOZ2RFW1dDtjOqDE1q9AhoXrDdS3+YX1xe
	 mWOjdbg0xCFpw==
Subject:
 Re: [PATCH net] tun: purge the write queue when a detached queue is closed
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mst@redhat.com, netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 20:23:14 +0000
Message-ID: <179866219475.2435140.7979019025284966820@kernel.org>
In-Reply-To: <20261228202335.412249-1-omermetekaya0@gmail.com>
References: <20261228202335.412249-1-omermetekaya0@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] With vhost-net TX zerocopy enabled (experimental_zcopytx=1) and
  rx-frames non-zero, a packet left batched on a tun queue still pins…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the selftest
  detach_close_delete (tools/testing/selftests/net/tun.c:529-535) runs…

--

tun: purge the write queue when a detached queue is closed

This commit adds a tun_queue_purge() call to the branch of __tun_detach()
that handles closing an already detached queue. Packets batched on
sk_write_queue while the queue was detached are then freed on close, instead
of pinning the socket, the skbs and the netns.

> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index a177a35eeb494..2780a8512aee3 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -643,6 +643,7 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
>  		tun_set_real_num_queues(tun);
>  	} else if (tfile->detached && clean) {
>  		tun = tun_enable_queue(tfile);
> +		tun_queue_purge(tfile);

[Severity: High]
Can this purge be reached when the batched packet is a vhost-net TX zerocopy
skb?

With experimental_zcopytx=1 and a non-zero rx-frames value, handle_tx_zerocopy()
in drivers/vhost/net.c takes a reference on nvq->ubufs for each zerocopy
packet. It also sets MSG_MORE when the avail ring looks non-empty:

    atomic_inc(&ubufs->refcount);
    ...
    msg.msg_flags |= MSG_MORE;

tun_get_user() attaches the ubuf with skb_zcopy_init(), and tun_rx_batched()
then parks the skb without orphaning its frags or checking tfile->detached:

    __skb_queue_tail(queue, skb);

If the next descriptor is invalid, get_tx_bufs() returns a negative value and
the loop in handle_tx_zerocopy() ends with no flushing packet sent:

    if (unlikely(head < 0))
            break;

When vhost-net is then closed, the wait for that ubuf reference comes before
the tun file reference is dropped:

vhost_net_release()
    vhost_net_flush()
        vhost_net_ubuf_put_and_wait()
            wait_event(ubufs->wait, !atomic_read(&ubufs->refcount));
    ...
    sockfd_put(tx_sock);

The parked skb holds the reference, so the wait doesn't finish and
sockfd_put() isn't reached. That means tun_chr_close() -> __tun_detach() ->
tun_queue_purge() never runs for this file.

Would this leave the closing task in an uninterruptible wait, with the tun
socket, the skb and the netns still pinned, until something else such as
deleting the tun device purges the queue?

vhost_net_set_backend() appears to have the same ordering, calling
vhost_net_ubuf_put_wait_and_free(oldubufs) before sockfd_put(oldsock), while
holding n->dev.mutex.

The circular wait itself is older than this patch and also affects attached
queues. However, the commit message says:

    Tested in QEMU with vhost-net
    leaving one batched packet on a detached queue: the netns was never
    released before and is released after the change.

Does that still hold when TX zerocopy is enabled?

Some options might be to not batch zerocopy skbs in tun_rx_batched(), to
orphan their frags before queueing, or to flush the tun batch when the vhost
backend is stopped. For detached queues, not queueing in tun_rx_batched()
when tfile->detached is set would also avoid it.

[Severity: Low]
This isn't a bug introduced by this patch, but could the selftest for this
branch be extended to cover the fix?

The existing detach_close_delete test in tools/testing/selftests/net/tun.c
reaches the branch changed here:

    TEST_F(tun, detach_close_delete)
    {
            EXPECT_EQ(tun_detach(self->fd, self->ifname), 0);
            close(self->fd);
            self->fd = -1;
            EXPECT_EQ(tun_delete(self->ifname), 0);
    }

It never leaves a packet in sk_write_queue and doesn't check that the socket
or netns is released, so it would pass with or without the new
tun_queue_purge() call.

A regression test would need rx-frames > 0, a sender that passes MSG_MORE
(such as vhost-net) to leave one packet on the detached queue, and a check
that the netns goes away after close. A plain write() wouldn't be enough,
since tun_chr_write_iter() always passes more=false.

>  		sock_put(&tfile->sk);
>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228202335.412249-1-omermetekaya0%40gmail.com
