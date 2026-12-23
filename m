Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986776;
	b=k9fL4MftBJloT/APt5B4eiyn7xsFBiZcbNQAa+Tk0MnZvfaqdw9aWI3cdVXIjgMJ4TQV
	 KSXEO2ggB9qnxcbf1ccqRu/toL5CFcA8iZ6u0r8YpHONQniGnQYB8mGaCxCq89FOau4A/
	 dsrwZp5cM3CNlwoNEiIzoCZkaZkv4+USgk1bMKkEIsjyssQTYs3x8JYrLYcQE45ucnXsn
	 AkEdMwr/5ITtHGlISOwBPe5aHNnczv/ReIoyFQmYdlTNATPMrXlqwxfDnWlk40iulQ55x
	 BmmzsLh4JpHGiEaPrTAZpzg7+VbGQOwta6hF+V7h8KpYq+cDyCZ33wK1Ls1X4IosanA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986776;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cE+Lh5U1iIbB5CiTVhAVesrd1Iv6c0sW4rlSU7vlKLo=;
	b=XIRu2mx+IuMbf/mqkm+3oQ+WAFVDdmAdNObcRpIaDNHhTjIZAA8Gl2mUVCvKNagbiAoW
	 d/kUlbJd3TMqUWl8DKD8PIR2K77KV664ChRqAjD4GemwspNaU5hweFmWlJCrEysq+yg8S
	 VsalRWwSM3/uAKLaLFhxtSSYtyTIYMgj6VbGWVTszSH1QZHT3A6talSIcqIhzSkKAn+XH
	 U96R7YDurAygJLMd4Y6rfqXgY2vnsfR7gC2ktUzo4yDXDLak+nYJUxGVngLfE301ODqYf
	 d/Y4QVAUe1YsxHiUCGNuUCOjbFpc8mhyfZkdHioEj086sugqXDjPLMKNmiJUD0mhcyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ssyl+1mv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C59606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ssyl+1mv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094281F000D9;
	Wed, 23 Dec 2026 00:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986775;
	bh=cE+Lh5U1iIbB5CiTVhAVesrd1Iv6c0sW4rlSU7vlKLo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ssyl+1mvJRiAhT6iasIM3XoNH1AFp5YDpXajcAlzx6JvJDk40PqQvx6MDX0072Gf8
	 uSxSsaqv7uVTaRyRiRWoVgarHPDPiYKexpRxsuvOt1vk88641IKQHRwsxb+Tl0tN2y
	 fN++PVCqTqcNh4xz4ddKBJQQL1xoAku9dOsm7swYyesYwcS/WgvTdwP+urW8uVNqHg
	 nOiNwxJGSU0wTXAEHJYeV/RX0ZBcp3dsnb4kkn7cPX7O0DfbJGiDNtIuaBopqy6u7f
	 mD0Ic7bHNcy7HCOplBbFCuel6XjMDVe+5YMljKTil2LEFyYGnvGUeQS07HLYYSo5GS
	 esYnTKYN1OC5A==
Subject:
 Re: [PATCH net v5 3/4] ipv6: route: protect confirm_neigh device access
From: netdev-bot+sashiko@kernel.org
To: n0ps1edzz@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, dsahern@kernel.org,
 edumazet@kernel.org, hangbin.liu@linux.dev, idosch@nvidia.com,
 kuba@kernel.org, kuniyu@google.com, kafai@fb.com, pabeni@redhat.com,
 horms@kernel.org, weiwan@google.com, willemb@google.com
Date: Wed, 23 Dec 2026 00:46:14 +0000
Message-ID: <179798677457.179043.4203566580816573008@kernel.org>
In-Reply-To: <1797609006134.2d25b849f1ae.3.n0ps1edzz@gmail.com>
References: <1797609006134.2d25b849f1ae.3.n0ps1edzz@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: missing refcount recheck after synchronize_net() in
  netdev_run_todo()
- [High] net: empty done list dereference in netdev_run_todo()
- [Medium] net: missing smp_wmb() before netdev_ref_replace() in dst
  teardown

--

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -257,16 +257,20 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
>  static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
>  {
>  	const struct rt6_info *rt = dst_rt6_info(dst);
> -	struct net_device *dev = dst_dev(dst);
> +	struct net_device *dev;
>  
> +	rcu_read_lock();
> +	dev = dst_dev_rcu(dst);
>  	daddr = choose_neigh_daddr(rt6_nexthop(rt, &in6addr_any), NULL, daddr);
>  	if (!daddr)
> -		return;
> +		goto out;
>  	if (dev->flags & (IFF_NOARP | IFF_LOOPBACK))
> -		return;
> +		goto out;
>  	if (ipv6_addr_is_multicast((const struct in6_addr *)daddr))
> -		return;
> +		goto out;
>  	__ipv6_confirm_neigh(dev, daddr);
> +out:
> +	rcu_read_unlock();
>  }
>  
>  static struct dst_ops ip6_dst_ops_template = {
>
>
>

[Severity: Medium]
This hunk relies on netdev_run_todo() only freeing dev after a grace
period that started once dst->dev_rcu no longer points at it. That
needs the store of blackhole_netdev to be visible before the reference
drop that netdev_wait_allrefs_any() keys off, and I don't see anything
guaranteeing that order.

dst_dev_put(), rt6_uncached_list_flush_dev() and rt_flush_dev() do
rcu_assign_pointer(..., blackhole_netdev) and then
netdev_ref_replace(). rcu_assign_pointer() is a store-release, so it
orders earlier accesses before the pointer store but not the later
__dev_put(). With CONFIG_PCPU_DEV_REFCNT=y that is a plain
this_cpu_dec(*dev->pcpu_refcnt), which on arm64, powerpc or riscv can
become visible before the pointer store does, and netdev_refcnt_read()
reads the per-cpu counters with plain loads.

So on a weakly ordered machine the todo loop can see the count at 1 and
start synchronize_net(), a CPU can pass its quiescent state, enter
ip6_confirm_neigh(), take rcu_read_lock() and still load the old dev
from dst_dev_rcu(dst), and then the device is freed under it once the
grace period ends.

Would an smp_wmb() between the rcu_assign_pointer() and
netdev_ref_replace() in those three helpers be enough here, or is the
ordering meant to come from somewhere else in the series?

[Severity: High]
The netdev_run_todo() rework earlier in this series, which this reader
depends on, can also pop from an empty done list.
netdev_wait_allrefs_any() returns once some device on list reads
netdev_refcnt_read() == 1, but the returned pointer is thrown away and
list is rescanned. If the count of that device rises again before the
rescan, for example because a dst_dev_rcu() reader such as
get_netdev_for_sock() did dev_hold(), or because the per-cpu shards
summed in netdev_refcnt_read() are read while holds and puts move
between CPUs, nothing is moved onto done.

The loop then runs synchronize_net() and calls list_first_entry() on
the empty on-stack done list. That yields a struct net_device pointer
computed from the stack list_head, list_del(&dev->todo_list) scribbles
over the stack, and dev_net(dev) and the BUG_ON() read garbage.

Since ip6_confirm_neigh() only becomes safe once this writer side is
correct, can the rescan be followed by a list_empty(&done) check that
goes back to waiting instead of falling through?

[Severity: High]
This reader does not take a device reference itself, but it depends on
the synchronize_net() that an earlier patch in this series added to
netdev_run_todo(), and that wait covers every dst_dev_rcu() user. Some
of those convert the RCU pointer into a real reference:
get_netdev_for_sock() in net/tls/tls_device.c and
smc_pnet_find_roce_resource() / smc_pnet_find_ism_resource() in
net/smc/smc_pnet.c load dev from __sk_dst_get(sk) with dst_dev_rcu(),
call dev_hold() and keep the reference after rcu_read_unlock().

If such a reader loads the old dev just before dst_dev_put() or
rt6_uncached_list_flush_dev() installs blackhole_netdev, the todo loop
can see netdev_refcnt_read(dev) == 1, move dev onto done and enter
synchronize_net(). The reader then runs dev_hold(), the count goes to
2, the reader leaves its read-side section, the grace period ends and
BUG_ON(netdev_refcnt_read(dev) != 1) fires on the device just popped
from done.

The grace period is exactly what lets those readers finish taking
their reference, so the count needs to be rechecked once
synchronize_net() returns. Should devices that are no longer at 1 be
moved back onto list and waited for again in netdev_wait_allrefs_any(),
or do you want to handle readers that upgrade to dev_hold() some other
way?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/1797609006134.2d25b849f1ae.0.n0ps1edzz%40gmail.com
