Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112825;
	b=EkUjUjHxFWpCUaMYb5YpuMhkgAML7L+/v+JkE1rCGbFYSvsPWGrjr658Px+Ka/ydZg1P
	 YDlgPwpiATxkGm314Gldxe0OHhAgRr0pV35GXLJC+EPDT/xNYI9LT04p2v7z0mBKozYhk
	 JIXs/+MgHjKpYOGgL1PmdntFkTCVz4VBVxlIV1XL2T5IGMVt0o39MNUJCvsx21UquzhJp
	 jhAI5s6dD6I/My7udRNYziLJ6LNlsyETnTVXjVmnj/3OdOtvxWD5CcUeazx+Q74V/wCa+
	 Ulprzux72Mv40DfzdUjmlXwnZkOwKgpZFqM199voY6x4AjvIj6M9AsbKkaXUt/upsbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112825;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J3+5G3loGcjK1PoZ8M+mCnRatMv27pVTuzRrHzR9l4A=;
	b=to2EnHiLIxzxh7jXY7bWQiEucjwlWBHj0wcWLi1qw+id7NY9XlekexQESIAlsuZ8yso8
	 S2rNRbOugNI7HycA5fJTXueTpGx8TkScaOHixrSNvdRuCsDOM5dGSuf8lz1n7JmC/LmCv
	 mnzjxI8nCnacdrL5kROx/aEZJ7gT6DvA9jCKcaWEgDQZLdo+jEpit8oY8ksw4pVH2317x
	 od7dofy9vripgzSf6fgm4BwshEaNCEoWvCUKUc7zpI9UsG+Et8NbO1zr2rO9thouR9tt/
	 +ceP1AAnz8L4KvDtbCNWTThEw4ZB07qw40+L8+dxpbBqY6GFDNsNTeo7AFwj7ky3w2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nGPR55LE;
	arc=none smtp.remote-ip=95.215.58.129
Received: from out-129.mta1.migadu.com (out-129.mta1.migadu.com [95.215.58.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43652606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nGPR55LE
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YEdKaSE+G4/76sBXGxwF0e44atUmqr3m8sNcEfNsd3g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798112822; v=1; x=1798717622;
 b=nGPR55LEdrDiz6DAdlG3yOb2hTBaBSXYi/4eLVdqc3qHrJ4PJmm+H3W2gBaWWXVciitHGWfp
 C69Hsg11CF/H9/6V5sU4TL35JurQ8nUXfxpX8htHeq+Wn1q+vyP/66Vz1SI2tFdy0G69XRvoC2z
 Y1j/FvWGhZxoKJ3U9ZuJ6mfI=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7146644fc3fbb07b;
	Thu, 24 Dec 2026 11:47:02 +0000
X-Mizu-Trace-ID: 7146644fc3fbb07b
X-Migadu-Flow: FLOW_OUT
Message-ID: <d5b7ac94-934b-4f86-b78f-698f5a859369@linux.dev>
Date: Thu, 24 Dec 2026 19:46:57 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net: free core-allocated per-cpu stats after
 priv_destructor()
To: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 wireguard@lists.zx2c4.com
References: <20261223102725.383490-1-theodorlarionov@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261223102725.383490-1-theodorlarionov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 6:27 PM, Theodor Arsenij Larionov Trichkine wrote:
> netdev_run_todo() frees the core-allocated per-cpu stats before calling
> dev->priv_destructor(). A driver that only quiesces its datapath in the
> destructor can still update the stats in between.
> 
> WireGuard does that since commit db2952dfbdf1 ("wireguard: device:
> leverage core stats allocator"): the handshake workers and the peer
> NAPI instances are only stopped in wg_destruct(), so update_rx_stats()
> can write to the freed per-cpu area. This use-after-free corrupts
> whatever gets allocated there next, e.g. a fib6 route cache:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000118-0x000000000000011f]
>   RIP: 0010:__fib6_drop_pcpu_from.part.0+0x103/0x310
> 
> Free the stats after priv_destructor(). The device is still pinned by
> the kobject reference dropped at the end of the loop, so this is fine
> even when the destructor calls free_netdev(). No destructor frees these
> stats itself.
> 
> Fixes: 34d21de99cea ("net: Move {l,t,d}stats allocation to core and convert veth & vrf")
> Fixes: db2952dfbdf1 ("wireguard: device: leverage core stats allocator")
> Suggested-by: Paolo Abeni <pabeni@redhat.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
> ---
> Found with a custom syzkaller-based fuzzer.
> 
> v3:
>   - free the stats in the core; the wg_stop() quiesce in v2 left
>     packets on peer->rx_queue after napi_disable()
>   - v2: https://lore.kernel.org/netdev/20261215075220.973519-1-theodorlarionov@gmail.com/
> v2:
>   - cancel the handshake workers; v1 flushed the freezable workqueue
>     under RTNL
>   - napi_disable()/napi_enable(); napi_synchronize() is a no-op on !SMP
>   - v1: https://lore.kernel.org/netdev/20261209100126.123746-1-theodorlarionov@gmail.com/
> 
> Possibly related syzbot reports:
>   general protection fault in __fib6_drop_pcpu_from (6)
>   https://syzkaller.appspot.com/bug?extid=1e7754bbf472315fa1e2
>   general protection fault in __fib6_drop_pcpu_from (7)
>   https://syzkaller.appspot.com/bug?id=2faf8b62933cd4c2221c6e1babc5cc0a2f3c00b5
>   general protection fault in __fib6_drop_pcpu_from (8)
>   https://syzkaller.appspot.com/bug?id=720b4a284d4d0cd43e38c0b918c21038cf8b5b70
>   general protection fault in dst_dev_put (7)
>   https://syzkaller.appspot.com/bug?id=780f554e4d489bd0205400f9fcfcd4f3d7b4e5ea
>   general protection fault in dst_dev_put (8)
>   https://syzkaller.appspot.com/bug?id=ac1d140e92ae45461c3d66eae7bb4df980be0d7b
>   general protection fault in wg_packet_receive
>   https://syzkaller.appspot.com/bug?id=508816a33dbf17dd721533884e51359373912e81
>   general protection fault in wg_packet_send_staged_packets
>   https://syzkaller.appspot.com/bug?extid=74b619ee17a93629f02c
>   general protection fault in get_work_pool (2)
>   https://syzkaller.appspot.com/bug?id=de35c5142a1ab96aa894e0e461a74cff9ea38c5a
>   general protection fault in get_work_pool (3)
>   https://syzkaller.appspot.com/bug?extid=4e0017337d722bcb26a9
> 
>  net/core/dev.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415ed..2b56dfa5170b 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -12183,9 +12183,9 @@ void netdev_run_todo(void)
>  
>  		netdev_name_node_alt_flush(dev);
>  		netdev_name_node_free(dev->name_node);
> -		netdev_do_free_pcpu_stats(dev);
>  		if (dev->priv_destructor)
>  			dev->priv_destructor(dev);
> +		netdev_do_free_pcpu_stats(dev);
>  		if (dev->needs_free_netdev)
>  			free_netdev(dev);
>  

This only moves the free of tstats. The root cause is still there: the
peer NAPI keeps running after

	  dev = netdev_wait_allrefs_any(&list);
	  BUG_ON(netdev_refcnt_read(dev) != 1);

and still passes skbs to the stack:

	  skb->dev = dev;
	  ...
	  napi_gro_receive(&peer->napi, skb);

Is it worth changing the core for a wireguard-only problem while this remains ?

If the goal is only tstats, checking netif_running() in
wg_packet_rx_poll() and before update_rx_stats() in the handshake
worker is enough.

To really stop the NAPI, v2 was the right direction. The packets left in
peer->rx_queue can be dropped in wg_stop() after napi_disable().

