Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152447;
	b=lsyTfCqiqLgdSa7us95wDzjJ5ZiNeE8Q8kPZzHFDWDb0ly4W43dsGTW1xxweEYGd/irI
	 Nslr/fEuECr4yWO3zn0gRa1f1zs04i4GNclgOUbrv9dtdeiCGgH/07oWeObHqYxs8R1lG
	 xHsXVBqEpnb6giwuYmn0LNBRyOLAopULks3b4puiWxtaw8QuTxjRqjn5puxW4Xzgf+Je9
	 Oa1d4PMw7jyV2+6/eD67umiXtQ8wynpYGJ2xyHtQRjZmDykAWzhX1ydftMW6AmMTkwSe/
	 T4YnFZd/nZ/7bNWwpCwv4eQpA9ajKOPAiw0ZKVLLdDv7Kj3YYKZE3voPtMqMqzctf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7JDb39MFQ6UUjkbhwMbduic6hresoq9Fpv0hTErMwZM=;
	b=YzFzo2bpVsi1envF2KZjPCSTkLh4k5L/ypOCFNtbM/HJsaJpAmtMNiTKXIwTTIdJwN8x
	 uHJ2q8YDRs0p3OMvHWNmITTreciAJO0Td4+CNkoLoV7yEVcq+cex/CBXLX27OzQK+WSh3
	 2ou/F8q+joHzRDWl7O8LS0gUqeDSskt+OCRsnMoEYkOPQvPlSbAK7b9Q8xTKiQKJBBql0
	 uJMTwL5m6xUoQxH8IDkpVzQ9+Awo6TdPMoU+CItevoDwdAmLN8qVtZkjnnojWG42Ugtgr
	 /6xWKNTu6uUwGWDiDitY4NemxYCnqfN67mKwM2fLWVxe/j5fJ2MokF6IEvp8kQ2kNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJf5pJRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A177606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 22:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJf5pJRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692BB1F000D9;
	Thu, 24 Dec 2026 22:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152446;
	bh=7JDb39MFQ6UUjkbhwMbduic6hresoq9Fpv0hTErMwZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IJf5pJREY80NE4AtVaTB3QrNssSE5YbOdCMVUDlGEsCVFX3pE5Mls87FY9hg+r1lu
	 IlPPhm03kVxYbP/afaJpL/BXQO/vW2BW7YHGrFj2hZLH8skoqnxLFwjwk1a9kvBnuQ
	 idqFTSpXjdVA6LRViM2X72cePrxTXT1SQZ+eKkHZ/ej04/G2+KTMfyFflvE28bIglk
	 kGjcC1C4bu5wMqmu+psEIy5ZZFs6od9p/xRLJ5joPw2yyV4Ut8T8PZq1K1O8pEsf20
	 nguggYlLWdVR6mWnhLaBmRHBLb3uRslmvcJ13iF8aui3VZ1NwzyeLPncLNs67q9j2K
	 zfYvH1d/bP1lQ==
Subject: Re: [PATCH] amt: fix TOCTOU use-after-free in amt_err_lookup()
From: netdev-bot+sashiko@kernel.org
To: 1850029304@qq.com
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 22:47:25 +0000
Message-ID: <179815244596.179043.13455604368254032873@kernel.org>
In-Reply-To: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
References: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says this is a reachable 'TOCTOU use-after-
  free', in which 'a concurrent amt_dev_stop() can unregister the…

--

amt: fix TOCTOU use-after-free in amt_err_lookup()

This patch moves the amt->dev->stats.rx_dropped increment on the drop
path of amt_err_lookup() so it happens before rcu_read_unlock_bh().
amt_rcv() already does it in that order.

> amt_err_lookup() validates amt under rcu_read_lock_bh(), but the drop
> path calls rcu_read_unlock_bh() before accessing
> amt->dev->stats.rx_dropped. After the unlock, a concurrent
> amt_dev_stop() can unregister the net_device and free amt,
> so the stats update can access freed memory.

[Severity: Medium]

Is this description of amt_dev_stop() accurate? amt_dev_stop() is the
ndo_stop handler. It does not seem to unregister the device or free amt:

drivers/net/amt.c:amt_dev_stop() {
    ...
	sk = rtnl_dereference(amt->sk);
	RCU_INIT_POINTER(amt->sk, NULL);
	if (sk)
		rcu_assign_sk_user_data(sk, NULL);
	synchronize_net();
	if (sk)
		udp_tunnel_sock_release(sk);
    ...
}

amt lives in netdev_priv(). That memory is only released by free_netdev()
after the device has been unregistered.

Can the old ordering race with teardown at all? The only way into
amt_err_lookup() appears to be ICMP error delivery:

ip_local_deliver_finish()
  ip_protocol_deliver_rcu()
    icmp_rcv()
      icmp_socket_deliver()
        udp_err()
          __udp4_lib_err_encap()
            up->encap_err_lookup() -> amt_err_lookup()

The udp_queue_rcv_skb() encap resubmit and gue_err_proto_handler() paths
are also nested inside this chain. ip_local_deliver_finish() wraps the
whole chain in an RCU read-side section:

net/ipv4/ip_input.c:ip_local_deliver_finish() {
    ...
	rcu_read_lock();
	ip_protocol_deliver_rcu(net, skb, ip_hdr(skb)->protocol);
	rcu_read_unlock();
    ...
}

The path also runs in softirq with BH disabled. So the
rcu_read_unlock_bh() in amt_err_lookup() only ends a nested section.

Neither the synchronize_net() in amt_dev_stop() nor the grace period
before free_netdev() can complete until the outer section ends. That is
after the old rx_dropped increment.

The code change itself looks fine as a way to match amt_rcv(). Could the
subject and commit message describe it as a consistency or hardening
change rather than a use-after-free fix? Should the Fixes: tag be
dropped as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_2F39F671005799059C7E934F21B79F927007%40qq.com
