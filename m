Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.136.29.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644868;
	b=fh8qkkJ06bT5FH9lRXZxisqK6METUUoIgWu6WM3U9PRuL5B9xC8rwLTsBpL4LpU8Iz+B
	 jea36T5YV2+yg3ujn/8WALm7evV07FFMnFbB3u/7snfD85BwCo2eNP2iBfcHKMT0+eDnk
	 vDG16BddEVHqlRIHfGWJXrZeu6v+GwNxURt0TaRZBncK9uV5cwtBckKclUPSh8ZFxBACd
	 CC+IoMJLbHVF5W7rrIziwydBT91oJook3ZqBUuP5x87sEhcq87fJYqOYPxN64BtbTqglg
	 eI7ovUhc07RQ+ItdCsENHhi+lw76P0ENy8uxu7LmzzKj+VaYWT+JxdifL3HIvYU5txg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644868;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=jVZTGOIkXIe0YRc8Z0V/7Q+gSLcjeMh8GXQpxi7zQjo=;
	b=Ph8SC5v5jUAeqriM3Xtt/hDSZO0oZiXP6vSTzDAv7XI06iy0uAy+uVbwSjOWQ50D0ayu
	 QKkh7E2TSbsVXDZUN7Qy+CEV8JpFT/kaweCa+LPOA/AN6cNPJEmeCd3cgYfmYfBMK7NIv
	 kq0fbxKlUVYpZrcgHaAGRMVsAVTupxVKvg9UcKF+qHm3kRx6vvsnXtVMJ6xevrRCws9rQ
	 f3yA7L6UWr4SO02jaMcduoTGpYuRdraKr4EwRhc8Et63aeWCsFZwV0wgiLOFsZ8LkBLFo
	 9ovcQ93rkU9LGjfBzOAZOnA2Nd4hl3KXTzYiUbrWMjLHTfxZwTl75ufimWMlQNhwDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=proxmox.com;
	spf=pass smtp.mailfrom=proxmox.com;
	arc=none smtp.remote-ip=94.136.29.106
Received: from proxmox-new.maurer-it.com (proxmox-new.maurer-it.com [94.136.29.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD87F606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD87F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=proxmox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proxmox.com
Received: from proxmox-new.maurer-it.com (localhost.localdomain [127.0.0.1])
	by proxmox-new.maurer-it.com (Proxmox) with ESMTP id 8B3B249584;
	Mon, 07 Dec 2026 13:00:58 +0100 (CET)
Date: Mon, 7 Dec 2026 13:00:56 +0100
From: Gabriel Goller <g.goller@proxmox.com>
To: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, andrea.mayer@uniroma2.it
Subject: Re: [PATCH net] ipv6: avoid recursive routing header processing for
 VRF-local routes
Message-ID: <axadzUiDHe81LaPB@luna.proxmox.com>
References: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com>
User-Agent: NeoMutt/20260616
X-Bm-Milter-Handled: 55990f41-d878-4baa-be0a-ee34c49e34d2
X-Bm-Transport-Timestamp: 1796644857298

On 05.12.2026 02:39, Dickson Wu via B4 Relay wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> When an SRH segment names a local address on a VRF slave,
> ip6_rt_get_dev_rcu() uses the VRF master as the route device while
> ip6_rt_init_dst() sets its input handler to ip6_input().
> ipv6_srh_rcv() recognizes local delivery only from IFF_LOOPBACK, so it
> calls dst_input(), which re-enters the routing header receiver for each
> remaining segment. ipv6_rpl_srh_rcv() has the same path.
> 
> On systems allowing unprivileged user namespaces, an unprivileged user
> can create this setup and send a 127-segment SRH, overflowing the
> kernel stack and panicking the host. An SRv6-enabled VRF slave can
> receive the packet from a peer as well.
> 
> Take the existing iterative path when the route's input handler is
> ip6_input(), while retaining the loopback test. Local addresses outside
> a VRF already take this path, because ip6_rt_get_dev_rcu() gives their
> routes the loopback device; VRF-local routes get the VRF master instead
> and miss it. This applies the existing hop-limit check to VRF-local
> segments in both receivers. Before decrementing Hop Limit, invalidate a
> CHECKSUM_COMPLETE receive checksum so the transport layer recomputes it
> from the changed packet.
> 
> A reproducer is available on request.
> 
> Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---

LGTM. Note that VRF-local segments now skip LOCAL_IN, like non-VRF ones already
do. That seems fine to me, but please mention it in the commit message.

Also check the sashiko review:
https://sashiko.dev/#/patchset/20261205-ipv6-srh-vrf2-v1-1-422e7756101c%40certik.com

I think the first one is valid, second one isn't AFAICS.

> Tested on net e9d78fc6741a in KVM, as an unprivileged user in a user
> namespace:
> - 127-segment SRH to a local address on a VRF slave, sent locally and
>   over veth, and a 127-segment RPL type 3 packet: the base kernel hits
>   the IRQ stack guard page and panics, the patched kernel survives.
> - one-segment SRH and RPL type 3 packets with CHECKSUM_COMPLETE (tc ct
>   action): UDP receives them with no checksum errors.
> - tools/testing/selftests/net/srv6_*.sh: same results before and after
>   (11 pass, srv6_encap_lookup_l3vpn_test.sh skips; the rpfilter match
>   was not available in the guest).
> - W=1 build, checkpatch --strict clean.
> A two-segment RPL packet shows UDP checksum errors with and without
> this patch; I haven't looked into that one.
> 
> This conflicts with net-next 47f89dfc930b ("seg6: update skb checksum
> when ipv6_srh_rcv() decrements the Hop Limit"). The resolution is to
> keep its update_csum_diff4() in ipv6_srh_rcv() and drop the
> CHECKSUM_NONE lines there; the RPL hunk is unaffected.
> 
> This was found and the fix prepared with AI coding tools (OpenAI Codex
> agents, with review by Claude). I went over the analysis and the patch
> before signing off.
> 
>  net/ipv6/exthdrs.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index ccc549de3c8a..2e0d247366d2 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -459,7 +459,8 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return -1;
>  	}
>  
> -	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
> +	if ((skb_dst_dev(skb)->flags & IFF_LOOPBACK) ||
> +	    skb_dst(skb)->input == ip6_input) {
>  		if (ipv6_hdr(skb)->hop_limit <= 1) {
>  			__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
>  			icmpv6_send(skb, ICMPV6_TIME_EXCEED,
> @@ -467,6 +468,8 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			kfree_skb_reason(skb, SKB_DROP_REASON_IP_TTL_EXCEEDED);
>  			return -1;
>  		}
> +		if (skb->ip_summed == CHECKSUM_COMPLETE)
> +			skb->ip_summed = CHECKSUM_NONE;
>  		ipv6_hdr(skb)->hop_limit--;
>  
>  		skb_pull(skb, skb_transport_offset(skb));
> @@ -618,7 +621,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return -1;
>  	}
>  
> -	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
> +	if ((skb_dst_dev(skb)->flags & IFF_LOOPBACK) ||
> +	    skb_dst(skb)->input == ip6_input) {
>  		if (ipv6_hdr(skb)->hop_limit <= 1) {
>  			__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
>  			icmpv6_send(skb, ICMPV6_TIME_EXCEED,
> @@ -626,6 +630,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			kfree_skb_reason(skb, SKB_DROP_REASON_IP_TTL_EXCEEDED);
>  			return -1;
>  		}
> +		if (skb->ip_summed == CHECKSUM_COMPLETE)
> +			skb->ip_summed = CHECKSUM_NONE;
>  		ipv6_hdr(skb)->hop_limit--;
>  
>  		skb_pull(skb, sizeof(struct ipv6hdr));
> -- 
> 2.43.0
> 
> 
> 
> 

