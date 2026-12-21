Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816058;
	b=WOMLzQtMnef6uHHjkr/BvRK8lENPAKtW17uFRua+dcDov7E+6wyOqyN62GhFSIZCs+Xm
	 uHcAUPJgEZviWKkscgp1P/jirMNUwE9a9ZGxrYlXS3snjJRGiuk+CwMQ2eT1kkXpdSEXV
	 ayDO3+9hHE16HQRUyatiO5toCBkA45t/x7XuYD1A8WtSRfIhPIViHlt8t/i93NP3tr1MY
	 z5d/x9BJ5y9LLFSD+AOzj40qjkqr3k672JrZidJk9kBf2tdAQMuPdvUOu9NKNTMaXz64f
	 DuFSbFHR158l66E4ffk1FAHYo8Tvrb903eRn2kP/f+u5gqyQLVPXeAacQvoprgtkRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V8LCIIG9yqPsenIkHacj2Kc2Cloyt/OF/jemi2MapNU=;
	b=4j80cluTNAbVMgYXbAWibwYOmwX4bxwYQfPjRiCzclSEB9NVeSAX4yPd4Ookm6odKuHV
	 8xAZsI/XiHmgtUL6Wqrpmn0Lkl0l40grJ0syGvUTUvoK7jddMikjRlJnWnryWsthkhRxO
	 PsqnJ30oJJJ/dajHqkUsGux5ooVaIckkH+JdkK9Y/2jly2XeNp/dHt41wTc1LxmbQhkAN
	 ZgB+HVAuKeU9L40Vg8kiece0UPqeZH7DURdo/a3fDumtXY3RlU/4IVTjHx9vcyXyo0hpr
	 p23fMZm8sVGVDVpbcq5Z5BRjClyT30BBK39ovIH3EX+KiOBZz+QvTbnSRpFmTdSnLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Np2wUdiU;
	arc=none smtp.remote-ip=91.218.175.138
Received: from mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF89606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Np2wUdiU
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3C6R/gJsEILeuEaQrJgMxKd4AupI476//gj2rGnPvKI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797816054; v=1; x=1798420854;
 b=Np2wUdiU087FNJs5PUF2DM+k2NYQBeJn/HlvcsynYqGc2tbt7c+fud7rvAjW+1euSffglJ5G
 rzkeq+yMX+AOql0pdacaSa6MxmGbjxY933+bsBXJUPup2LnO5ZH647xgdNskQ1eIV+4co5pIog3
 0mrLfUYQwWpUIfB/gIAK8TdQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6296d3ca556af679;
	Mon, 21 Dec 2026 01:20:54 +0000
X-Mizu-Trace-ID: 6296d3ca556af679
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 09:20:46 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Dust Li <dust.li@linux.alibaba.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] vxlan: fix NULL vn6_sock dereference in igmp
 join/leave
Message-ID: <ayh-7ifeElm7xiHH@fedora>
References: <20261218115225.320275-1-dust.li@linux.alibaba.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218115225.320275-1-dust.li@linux.alibaba.com>

On Fri, Dec 18, 2026 at 07:52:25PM +0800, Dust Li wrote:
> When the kernel is booted with ipv6.disable=1, AF_INET6 socket creation
> fails with -EAFNOSUPPORT. Since commit d074bf960044 ("vxlan: correctly
> handle ipv6.disable module parameter"), vxlan_sock_add() tolerates this
> error for collect-metadata devices and falls back to an IPv4-only
> socket, leaving vxlan->vn6_sock NULL.
> 
> Such a device can still be configured with an IPv6 multicast group, and
> vni-filtering devices can have IPv6 remotes per VNI. Bringing the device
> up then dereferences the NULL vn6_sock in vxlan_igmp_join():
> 
>   # ip link add veth0 type veth peer name veth1
>   # ip link set veth0 up
>   # ip link add vxlan0 type vxlan external local 2002:fee1::1 \
> 	group ff07::1 dev veth0 dstport 4789
>   # ip link set vxlan0 up
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000010
>   RIP: 0010:vxlan_igmp_join+0x41/0xe0
>   Call Trace:
>    <TASK>
>    vxlan_multicast_join+0x72/0x200
>    vxlan_open+0x9d/0x100
>    __dev_open+0x117/0x220
>    __dev_change_flags+0x182/0x1d0
>    netif_change_flags+0x20/0x60
>    do_setlink.constprop.0+0x314/0x1280
>    rtnl_newlink+0x89c/0xc90
>    ...
> 
> vxlan_igmp_leave() has the same problem. The transmit path already
> handles a NULL vn6_sock gracefully; make the multicast join/leave paths
> do the same: fail the join with -EAFNOSUPPORT so that bringing the
> device up (or adding a VNI with an IPv6 remote to a running device)
> fails cleanly, and treat leave as a no-op since no group could have
> been joined without an IPv6 socket.
> 
> This is triggered by the test_vxlan_vnifiltering.sh selftest when run on
> a kernel booted with ipv6.disable=1.
> 
> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
> Signed-off-by: Dust Li <dust.li@linux.alibaba.com>
> ---
>  drivers/net/vxlan/vxlan_multicast.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
> index a5ef6f66f00d..79f8431a1aeb 100644
> --- a/drivers/net/vxlan/vxlan_multicast.c
> +++ b/drivers/net/vxlan/vxlan_multicast.c
> @@ -38,6 +38,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
>  	} else {
>  		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>  
> +		if (!sock6)
> +			return -EAFNOSUPPORT;
> +
>  		sk = sock6->sk;
>  		lock_sock(sk);
>  		ret = ipv6_sock_mc_join(sk, ifindex, &ip->sin6.sin6_addr);
> @@ -72,6 +75,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
>  	} else {
>  		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>  
> +		if (!sock6)
> +			return 0;
> +
>  		sk = sock6->sk;
>  		lock_sock(sk);
>  		ret = ipv6_sock_mc_drop(sk, ifindex, &ip->sin6.sin6_addr);
> -- 
> 2.53.0.apsara
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
