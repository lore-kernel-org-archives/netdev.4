Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358245;
	b=tuiiqFAUzyscwbOTqjn/xHXl7wSJePi/qSHCaigG2JUTemoklTD4k0a9I0yuOpISPxKs
	 hSzC3JqZdoevxvwc+Z0dGmsx97P6xwFHOgy8uwSYCU1PGrXT6gWTp16jxRL0d5VNc74ZA
	 WnQmxy3gQfLKAY7PxeZfYRq+UDD8GCDks/KPrl2bJz7q43OTTE/5D1jkAS0fo99HyvMEE
	 k/Db0Aa8Sq+ncyN5C8fRbsnDfWO6aDV0QTN1tAsFUdS3GnQH2K/DUjPpGLWh01CPSwJXi
	 V01K7iLKpO23HZhaBRIGGsLgIHZ7Q0+4v73OjqafnRVmc1zbNZeenBVWNIyFw6/8BlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358245;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1fxE9lRFxMsP28gLrJDpQr5E2kGuc4o7r5vQD48eRlU=;
	b=TwlATDERVSo97eCmkXmuwuIAUiwMUMAmRou1i8XCMyVghw/9vXifgqLLOVUrEhq0EChK
	 KWSAJfaLzgaXDxLKUokYlP1C4MleUtnhL1EdRynq0gFtBVa8sTZiQ50y50gbDfMWSs2kw
	 hSVRw9KXM/JlAMXmpH2/9/7uoiu0z7ErrncX4mExKBvW5KTIH7b0VSUQrZWZ9PPHUGbFK
	 ZxmERZ/Rlpz9ymgM8nQ4iUBjVttFZ6Zw/Ux+uYYRAVR9lWc3M+6PHHFNHF3ROhBvF7z6X
	 1x2s2iTw9K9VJF2p8FC01VozqN92lTGCIeYZS4LIytlLAPnCHdT+eTT1vN36LlNBQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oNK/5l0g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70968606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNK/5l0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619BF1F000DA;
	Sun, 27 Dec 2026 07:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798358245;
	bh=1fxE9lRFxMsP28gLrJDpQr5E2kGuc4o7r5vQD48eRlU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oNK/5l0gqWhbgncRTY3gOapcUhDcghfT1fW+wHr1TGPCpmXnX4q1qJG+EV2+ljo7C
	 Hinr4VBB2N3XP3WXZq/p6Orek6Cq26Hq4F2E2XbzKk2p41g6JpHRnugY7blG+EA3wN
	 IrPERygdLN+xIlPGJSPTAYyTE2D6+TLn3Ef7wS+BYoxgs4DpPe5OeISuaGC/K5Q+Yb
	 TKJr7cY+aH17+kudZuHJxovmudUnQEzJXcP5bFv/cKaALFsJVUujCh4pG7L1riCc4f
	 GJDwQRdjeilehf4xUwDGkcNyHlMaA5v7xp4N8L6h2C4Cov0v0e+NtiDb4ZLxB8eNPU
	 uQgWHcwJ5qJBQ==
Subject:
 Re: [PATCH net v3 1/2] net: bound IPv6 checksum extension-header walks
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: netdev@vger.kernel.org, chunjie.zhu@citrix.com, luoxuanqiang@kylinos.cn,
 xen-devel@lists.xenproject.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Sun, 27 Dec 2026 07:57:23 +0000
Message-ID: <179835824390.179043.6430140106524161429@kernel.org>
In-Reply-To: <20261223070357.728128-1-shawnq1@163.com>
References: <20261223070357.728128-1-shawnq1@163.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message presents the change to
  skb_checksum_setup_ipv6() (net/core/skbuff.c) as avoiding wasted pull…
- [Low] skb_checksum_setup_ipv6() (net/core/skbuff.c) checks the new
  limit after the switch has already processed the current header.

--

net: bound IPv6 checksum extension-header walks

This commit adds an extension header counter to skb_checksum_setup_ipv6()
and stops the walk once IP6_MAX_EXT_HDRS_CNT is exceeded. Chains that have
not reached a transport header by then are rejected through the existing
-EPROTO path.

> skb_checksum_setup_ipv6() follows extension headers until it finds a
> transport header, but does not apply the IPv6 extension-header count limit.
> Xen netback invokes this helper for guest TX checksum requests before the
> receive-side parser runs. A long nonlinear chain can therefore cause repeated
> pull-tail work before the request is rejected elsewhere.

[Severity: Low]
Is it accurate that these packets are always "rejected elsewhere"?

Before this patch, a CHECKSUM_PARTIAL or GSO IPv6 packet with 13 or more
extension headers followed by a valid TCP or UDP header could pass
skb_checksum_setup_ipv6() in net/core/skbuff.c. In
drivers/net/xen-netback/netback.c, xenvif_tx_submit() then handed it to
netif_receive_skb(), and it could be bridged or routed.

The forwarding path does not appear to reject such a chain. The only
extension header walk in ip6_forward() is in ip6_forward_proxy_check(), which
depends on proxy_ndp and does not drop over-limit chains.

With this patch the helper returns -EPROTO, and the packet is freed in the
driver:

drivers/net/xen-netback/netback.c:xenvif_tx_submit() {
    ...
		if (checksum_setup(queue, skb)) {
			netdev_dbg(queue->vif->dev,
				   "Can't setup checksum in net_tx_action\n");
    ...
			kfree_skb(skb);
			continue;
		}
    ...
}

The changelog also mentions only xen-netback. handle_incoming_queue() in
drivers/net/xen-netfront.c uses the same helper and gains the same drop,
counted in rx_errors:

drivers/net/xen-netfront.c:handle_incoming_queue() {
    ...
		if (checksum_setup(queue->info->netdev, skb)) {
			kfree_skb(skb);
			packets_dropped++;
			queue->info->netdev->stats.rx_errors++;
			continue;
		}
    ...
}

Could the commit message say that packets which were previously forwarded are
now dropped, and that xen-netfront is affected as well?

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c80..bbbd7e61712cc 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -6476,6 +6477,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>  			done = true;
>  			break;
>  		}
> +		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> +			break;

[Severity: Low]
Should the 13th extension header be processed before the walk stops here?

The check in skb_checksum_setup_ipv6() (net/core/skbuff.c) runs after the
switch has already pulled, read and advanced past the current header. After
the 12th extension header, the test evaluates 11 >= 12 and the loop continues.

If the next header is also an extension header, it goes through
skb_maybe_pull_tail() and OPT_HDR() before the test evaluates 12 >= 12 and
breaks. On a nonlinear skb this can mean one more __pskb_pull_tail() for a
packet that is about to be rejected.

include/net/ipv6.h describes the constant as a limit on traversed headers:

/* Hard limit on traversed IPv6 extension headers */
#define IP6_MAX_EXT_HDRS_CNT		 12

and ipv6_skip_exthdr() checks the counter before reading each header:

net/ipv6/exthdrs_core.c:ipv6_skip_exthdr() {
    ...
		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
			return -1;
		hp = skb_header_pointer(skb, start, sizeof(_hdr), &_hdr);
    ...
}

The accept/reject threshold is still correct, so the effect is limited to one
extra header access per rejected packet.

Would it make sense to check the counter before each extension header is
pulled? A plain check at the top of the loop would wrongly reject a transport
header that directly follows 12 extension headers, so that case would still
need to be allowed.

>  	}
>  
>  	err = -EPROTO;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223070348.728093-1-shawnq1%40163.com
