Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798920924;
	b=2cBbwdlCDwDOnS+G2sWiz7SMBtMbi1PAYKEmVKF/c4vW5xzp20RjpiZdUols6AXcqDRH
	 MQCoALUBqkUI5cIQRDmhdAcIJw2/IQo5nqO3vzBolgDMeJ1FixUp0evfYnFmH5f2xhGRW
	 C0AXXU3AtNUGrhldh2eozr4B/LlsbnnMKzXRwPeDP07Hz61QQBqk4CONdaD+EBfcVwh1o
	 0/ErBpNWAFIjZjIHyoJ/eVn8i3x6TTZQ0rH0URXLIGu/0dYWJm6yFdqRit94Gduf/QfVQ
	 n2V8Ue9U4/LxfvsV49blIB8y4Zoyq9o2fKfCLIJEdJAnbhbXnAXwDKQ4aiOEmavfrxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798920924;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=LzolXqyCEdcaVTefxlZ7XD3sjdIlC6F5+jZ449QP+Nc=;
	b=EL7zUS/0bGMQFKw9gVg3lDcusyhiZ7gYUWJGLg/WBH5WujR0WftCQnL+tT273RSKKQZV
	 MOQqceHFOVs0SlD0u3iKGrDevneRcpcgqy86uBH79tTxAUVYPgTkYkvH4sXKls/O5BIMV
	 Pfu3paQROiHBXd5L6aGnEjVbYgivUg5MSEPp3+vf5yQH6tH5ewUDRKaCgChlz/UGOiZfs
	 JQSAJrC6NB2rVINiqmIV9+EGpGTXSgfcV/ZRMh+oJYibyrFvhjLO8e1VCbZwhcj5dyL1c
	 IvDSHiN1W45TZ0TCy0J67uZFzUdd1n9r01Bi6ZYIWsv61pPY9bchXm7rvhhL78YRYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=2pTIQ1mf;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=GGwdzSlD;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45930606A683;
	Sat,  2 Jan 2027 20:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45930606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=2pTIQ1mf;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=GGwdzSlD
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 702KESJd002766;
	Sat, 2 Jan 2027 21:14:33 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id AA9CD1209F4;
	Sat,  2 Jan 2027 21:14:22 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798920863; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LzolXqyCEdcaVTefxlZ7XD3sjdIlC6F5+jZ449QP+Nc=;
	b=2pTIQ1mfCuAVK7GVx5bp428XvgCAP6TVUqVgSNIDHz4J7GiWSLr5jlo1ab9YhCXt85nVTn
	0uKWlyQQxpESc4DA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798920863; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LzolXqyCEdcaVTefxlZ7XD3sjdIlC6F5+jZ449QP+Nc=;
	b=GGwdzSlDbDBNDulfEjRv8iga5PC1hm/gTZ5MQ6S0Y5yHqzMQq9pS/e+1gD1e1iel64w/us
	b/HuyjTfzZZhSZGE3UPRWHAQ5FQ8c2RxxLw6XBUbgXgdj6l8crjl0IeO+JsSewkXpo01LX
	N4zXPOvzTz5qpMZl4drriZmLUX947OsNPI9cyMMpS50arFpDKvyl++6N1TXlSFTeqwffmc
	qjxAZ5jgp2MQ8Kssv4x+My4tmckooMF0uyayCh9XQel+8kEmvZSpOmkz1yAs0CXicK/Wdx
	YdLzkF6UD2cYCAPpIHe7SE1aqxK3MXMWXmZ59kQrDVWHkyUycOl5hOHceaf20w==
Date: Sat, 2 Jan 2027 21:14:21 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Myeonghun Pak <mhun512@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        weiwan@google.com, ralf@mandelbit.com, stable@vger.kernel.org,
        Stefano Salsano
 <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea@common-net.org>,
        Andrea
 Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net] ipv4: release fib_info cached routes after a grace
 period
Message-Id: <20270102211421.f0fcb5369e70b5df4922636d@uniroma2.it>
In-Reply-To: <179867150320.2435140.9403373778301966781@kernel.org>
References: <20261229222731.36451-1-mhun512@gmail.com>
 <179867150320.2435140.9403373778301966781@kernel.org>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Wed, 30 Dec 2026 22:58:23 +0000
netdev-bot+sashiko@kernel.org wrote:

> [Severity: High]
> Can this crash during netns teardown when the cached route carries an
> lwtstate with its own dst_cache?

Hi Myeonghun,

Yes, I can reproduce this crash here. I used net/main at 32e1a480465c
with this patch on top. In a netns with only two devices (lo and a dummy),
I added a bunch of IPv4 routes with a seg6 encap. The dst_cache of these
routes holds an IPv6 PMTU exception for the SID. After creating and
deleting this netns a few times, the kernel crashes. Without this patch, I
do not see the crash with the same IPv4 seg6 routes.

This is the trace, trimmed:
  BUG: unable to handle page fault for address: ffff88819c80c000
  Oops: Oops: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
  RIP: 0010:percpu_counter_add_batch+0x27/0x130
  Call Trace:
   <TASK>
   dst_release+0x16a/0x1a0
   dst_cache_destroy+0x8e/0x120
   lwtstate_free+0x47/0x90
   dst_destroy+0x162/0x1c0
   rcu_do_batch+0x250/0x9e0
   rcu_core+0x244/0x550
   handle_softirqs+0x15a/0x6c0
   run_ksoftirqd+0x3b/0x60

Each netns has a per-CPU counter for IPv6 dsts such as the PMTU exceptions.
The last dst_release() of such a dst decrements it. ip6_route_net_exit()
frees it when the netns goes away.

The order is the one reported by Sashiko, and I checked it here too. Side
by side, and simplified, it looks like this:

  cleanup_net()                     RCU callbacks
  -------------                     -------------
  the IPv4 seg6 routes are removed
    queues free_fib_info_rcu()
  rcu_barrier(), in netdev_run_todo()
    waits for this callback ------> free_fib_info_rcu()
                                      dst_release(IPv4 dst)
                                        queues dst_destroy_rcu() --+
    does not wait for the new one                                  |
    [seg6 still has the IPv6 dst in its dst_cache]                 |
  ip6_route_net_exit()                                             |
    frees the counter                                              |
    [counter = NULL]                                               |
                                    dst_destroy_rcu() <------------+
                                      seg6_destroy_state()
                                        dst_cache_destroy()
                                          dst_release(IPv6 dst)
                                            decrements the counter
                                            [counter is NULL: crash]

The problem is that the dsts in the dst_cache are released too late. When a
route is removed, seg6 keeps its dst_cache until the lwtstate is freed,
with or without this patch. Some other lwtunnels also keep their dst_cache
until then.

> [snip]
> Going back to dst_release_immediate() would reintroduce the
> use-after-free you are fixing, so how should this be handled? Would it
> make sense to drop the lwtstate dst_cache references earlier, or to make
> sure the chained callbacks have finished before ip6_route_net_exit()
> destroys the counters?

I think a reasonable approach is to release the dsts in the dst_cache when
the route is removed, without waiting for the lwtstate to be freed. I am
working on a draft series that does this for seg6. I will keep testing it
together with this patch, check the results and give an update here.

Thanks,
Andrea
