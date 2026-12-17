Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477883;
	b=jvdUQ0uiEmZKKHnGLz+/cEIAJSXsTCv0nEoncPC+wfvoebacW8nuLQGAjtpaGnJpqFaz
	 zRG2Grvymbe9vmCHEvzBTt3hcCyBkPZQAtmMhu+xvZXV0rh8A+G79lxdSogYjWxOwQPQy
	 lVwJZA7VoePqenBF7wyQKxWVVNiGNThjBcqSNn62s1LJ0XquAvVdKWyEt37XDM2aw+WZO
	 gilbLhkv2k7lnzy90sI5LzeOcK63lMrl1PXSphaaQtnve17+PDDF9plfdObkQfh64SQJQ
	 qH5GJPHxv26kwoV3L8vtIoMeZuhuNadDkV9XLaUChsrEuL25K2UBsBJGwfGTZxM8GSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477883;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=46tS1nCEZzdOdfiKX19rXtHPjKl8VDi80XTsyN5/P/0=;
	b=NEfP75TkolPfi/66L6qKDoxIg0NW7ubJz/9IgO2+UkYHSBvGAogMhNf9GHbx+lCvJ2s2
	 rLf4kpmneROg8xxXfOjSsF5/thrRxpTSrD16tEbkac/V6vvP82iiOfSpVkZ09ruPI/BK9
	 E9AbrKfC/X0oEANUysbRyrvFhZQDUBbxFs2CVr7oBheRWVUbY+friB5HmHhIXZrk/Etjh
	 k1NUs/1q/An3euO2Clb9n1Su96T6y/yknYvSKLybqSr8+vlYmi8jywFHexgdCaalMWogS
	 dsT2HC2+XleT6VjyBV69l9fxu1Ko5PMuStxuli+fBk1VymDfJxZf+TNCyd/Klbjh04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJDFHByo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FC0606A334
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJDFHByo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B33C1F01567;
	Thu, 17 Dec 2026 03:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477883;
	bh=46tS1nCEZzdOdfiKX19rXtHPjKl8VDi80XTsyN5/P/0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oJDFHByoEjGqUW+7ePRZb9KXQHxJeJ7fu7A/flK4Ycqaw4ik12yAXQx2JV/fe1dPk
	 JEZjyyPePPrYdUDLiTVpir+zlIaq6M9s4fcxfTAp7PjVBJi3xvC356b1GzKXOvxWp6
	 zz0+g4zSK8oPxpzvP3W/KTKNxRlfb5bb9KifE5AGuTCU6HjgBwtUwtRSRPX4rqyw4/
	 6MU6+J20FSYOeV5z7yX6vh2YuXRhOBCFaaY8nFQhOa/CZMRT6ZlPoZw6ex4633L1to
	 a1dl3+XiDyMUqQunsRlRyFHED8+3PiBDXo/NbnMNfnYbAeKQoG+KkuvRHj2LXijxG+
	 aeSkVPjh6VLcA==
Subject: Re: [PATCH net-next v5 09/16] ipv4: fib: split common nexthop logic
 to fib_core.c
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:42 +0000
Message-ID: <179747788208.3147.9602606574349413486@kernel.org>
In-Reply-To: <20261213142444.4623-10-fmancera@suse.de>
References: <20261213142444.4623-10-fmancera@suse.de>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the patch only moves "all the
  functions for common nexthop initialization and release from…
- [Low] net/core/Makefile adds `fib_core.o` to the unconditional `obj-y`
  list (next to fib_notifier.o), so every CONFIG_NET kernel builds it,…
- [Low] net: fib_core.c missing direct linux/export.h include for
  EXPORT_SYMBOL_GPL
- [Low] net: fib_core.c narrows SPDX license from GPL-2.0-or-later to
  GPL-2.0-only

--

ipv4: fib: split common nexthop logic to fib_core.c

This patch creates net/core/fib_core.c and moves the shared FIB nexthop
helpers there, so IPv6 can use them when the IPv4 routing stack is not
built. It also adds CONFIG_IPV4=n stubs and gating in the FIB and route
headers, in net/ipv4/nexthop.c and in the IPv4 sysctl table.

> This patch creates fib_core.c and move all the functions for common
> nexthop initialization and release from fib_semantics.c to fib_core.c.
> Note that fib_core.c is under net/core.

[Severity: Medium]

Is this description complete? The patch does more than move init and
release code out of fib_semantics.c.

rtm_ipv4_policy and the exported ip_valid_fib_dump_req() move out of
net/ipv4/fib_frontend.c. The message doesn't mention that file.

fib_nexthop_info() and fib_add_nexthop() also move. These are netlink
fill helpers, not init or release code.

include/net/ip_fib.h gets new CONFIG_IPV4=n stubs for
fib_info_notify_update(), fib_nh_init(), fib_nh_release() and
fib_flush(). include/net/route.h gets a stub for rt_cache_flush(), and
the rt_flush_dev() guard changes from CONFIG_INET to
IS_ENABLED(CONFIG_IPV4).

When CONFIG_IPV4=n, net/ipv4/nexthop.c behaves differently:
nexthop_is_good_nh() returns false for AF_INET, and nh_netdev_event()
skips nexthop_sync_mtu() on NETDEV_CHANGEMTU.

nh_create_ipv4() calls fib_nh_init(). With CONFIG_IPV4=n, creating an
AF_INET nexthop would then fail with -EAFNOSUPPORT from the new stub,
and no extack message is set:

static inline int fib_nh_init(struct net *net, struct fib_nh *fib_nh,
			      struct fib_config *cfg, int nh_weight,
			      struct netlink_ext_ack *extack)
{
	return -EAFNOSUPPORT;
}

The net.ipv4.fib_sync_mem sysctl is also hidden when CONFIG_IPV4=n.

CONFIG_IPV4 is still def_bool y at this commit, so none of this shows up
at runtime yet. The later patch in the series ("ipv4: make CONFIG_IPV4
boolean") makes the option selectable. From then on, users would see
the missing sysctl and the failing AF_INET nexthop creation.

Could the commit message describe the fib_frontend.c move, the netlink
helper move, and the CONFIG_IPV4=n behaviour changes?

> diff --git a/net/core/Makefile b/net/core/Makefile
> index c20e520358b8e..315e437a49d8c 100644
> --- a/net/core/Makefile
> +++ b/net/core/Makefile
> @@ -12,7 +12,7 @@ obj-$(CONFIG_SYSCTL) += sysctl_net_core.o
>  obj-y		     += dev.o dev_api.o dev_addr_lists.o dst.o netevent.o \
>  			neighbour.o rtnetlink.o utils.o link_watch.o filter.o \
>  			sock_diag.o dev_ioctl.o tso.o sock_reuseport.o \
> -			fib_notifier.o xdp.o flow_offload.o gro.o \
> +			fib_notifier.o fib_core.o xdp.o flow_offload.o gro.o \
>  			netdev-genl.o netdev-genl-gen.o netdev_work.o gso.o

[Severity: Low]

Should fib_core.o be built only when CONFIG_INET is enabled? Here it is
in the unconditional obj-y list, so every CONFIG_NET kernel builds it,
including CONFIG_INET=n kernels.

All of its users seem to need INET:

  net/Makefile:
    obj-$(CONFIG_INET)		+= ipv4/

The IPv6 users in net/ipv6/route.c, ip6_fib.c and ip6mr.c are also part
of the IP stack. net/mpls/af_mpls.c calls ip_valid_fib_dump_req() only
inside #if IS_ENABLED(CONFIG_INET), and uses its own
mpls_valid_fib_dump_req() otherwise.

A CONFIG_NET=y, CONFIG_INET=n kernel would now include rtm_ipv4_policy,
fib_nh_common_init(), fib_nh_common_release(), fib_nexthop_info(),
fib_add_nexthop() and the EXPORT_SYMBOL_GPL'd ip_valid_fib_dump_req(),
and nothing can call them there. Before this patch they lived in
fib_semantics.o and fib_frontend.o, which were only built with INET.

Would obj-$(CONFIG_INET) += fib_core.o still meet the goal of building
IPv6 without IPv4? The object stays unconditional through the end of
the series.

[ ... ]

> diff --git a/net/core/fib_core.c b/net/core/fib_core.c
> --- /dev/null
> +++ b/net/core/fib_core.c
> @@ -0,0 +1,307 @@
> +// SPDX-License-Identifier: GPL-2.0-only

[Severity: Low]
The SPDX tag on the new file is GPL-2.0-only. Everything in it is
moved verbatim from two files that are tagged GPL-2.0-or-later.

>From net/ipv4/fib_semantics.c:

  rt_fibinfo_free(), free_nh_exceptions(), rt_fibinfo_free_cpus(),
  fib_nh_common_release(), fib_nh_common_init(), fib_nexthop_info(),
  fib_add_nexthop()

>From net/ipv4/fib_frontend.c:

  rtm_ipv4_policy, ip_valid_fib_dump_req()

Moving code between files shouldn't change its license. Narrowing
or-later code to GPL-2.0-only also isn't something this patch can do
on behalf of the original authors.

Was GPL-2.0-only intended here? Or should fib_core.c keep
GPL-2.0-or-later to match where the code came from? Nothing later in
the series changes the tag.

> +#include <linux/inetdevice.h>
> +#include <linux/types.h>
> +#include <net/addrconf.h>
> +#include <net/lwtunnel.h>
> +#include <net/route.h>
> +
> +static void rt_fibinfo_free(struct rtable __rcu **rtp)
> +{
> +	struct rtable *rt = rcu_dereference_protected(*rtp, 1);
> +
> +	if (!rt)
> +		return;
> +
> +	/* Not even needed : RCU_INIT_POINTER(*rtp, NULL);
> +	 * because we waited an RCU grace period before calling
> +	 * free_fib_info_rcu()
> +	 */
> +
> +	dst_dev_put(&rt->dst);
> +	dst_release_immediate(&rt->dst);
> +}
> +
> +static void free_nh_exceptions(struct fib_nh_common *nhc)
> +{
> +	struct fnhe_hash_bucket *hash;
> +	int i;
> +
> +	hash = rcu_dereference_protected(nhc->nhc_exceptions, 1);
> +	if (!hash)
> +		return;
> +	for (i = 0; i < FNHE_HASH_SIZE; i++) {
> +		struct fib_nh_exception *fnhe;
> +
> +		fnhe = rcu_dereference_protected(hash[i].chain, 1);
> +		while (fnhe) {
> +			struct fib_nh_exception *next;
> +
> +			next = rcu_dereference_protected(fnhe->fnhe_next, 1);
> +
> +			rt_fibinfo_free(&fnhe->fnhe_rth_input);
> +			rt_fibinfo_free(&fnhe->fnhe_rth_output);
> +
> +			kfree(fnhe);
> +
> +			fnhe = next;
> +		}
> +	}
> +	kfree(hash);
> +}
> +
> +static void rt_fibinfo_free_cpus(struct rtable __rcu * __percpu *rtp)
> +{
> +	int cpu;
> +
> +	if (!rtp)
> +		return;
> +
> +	for_each_possible_cpu(cpu) {
> +		struct rtable *rt;
> +
> +		rt = rcu_dereference_protected(*per_cpu_ptr(rtp, cpu), 1);
> +		if (rt) {
> +			dst_dev_put(&rt->dst);
> +			dst_release_immediate(&rt->dst);
> +		}
> +	}
> +	free_percpu(rtp);
> +}
> +
> +void fib_nh_common_release(struct fib_nh_common *nhc)
> +{
> +	netdev_put(nhc->nhc_dev, &nhc->nhc_dev_tracker);
> +	lwtstate_put(nhc->nhc_lwtstate);
> +	rt_fibinfo_free_cpus(nhc->nhc_pcpu_rth_output);
> +	rt_fibinfo_free(&nhc->nhc_rth_input);
> +	free_nh_exceptions(nhc);
> +}
> +
> +int fib_nh_common_init(struct net *net, struct fib_nh_common *nhc,
> +		       struct nlattr *encap, u16 encap_type,
> +		       void *cfg, gfp_t gfp_flags,
> +		       struct netlink_ext_ack *extack)
> +{
> +	int err;
> +
> +	nhc->nhc_pcpu_rth_output = alloc_percpu_gfp(struct rtable __rcu *,
> +						    gfp_flags);
> +	if (!nhc->nhc_pcpu_rth_output)
> +		return -ENOMEM;
> +
> +	if (encap) {
> +		struct lwtunnel_state *lwtstate;
> +
> +		err = lwtunnel_build_state(net, encap_type, encap,
> +					   nhc->nhc_family, cfg, &lwtstate,
> +					   extack);
> +		if (err)
> +			goto lwt_failure;
> +
> +		nhc->nhc_lwtstate = lwtstate_get(lwtstate);
> +	}
> +
> +	return 0;
> +
> +lwt_failure:
> +	rt_fibinfo_free_cpus(nhc->nhc_pcpu_rth_output);
> +	nhc->nhc_pcpu_rth_output = NULL;
> +	return err;
> +}
> +
> +int fib_nexthop_info(struct sk_buff *skb, const struct fib_nh_common *nhc,
> +		     u8 rt_family, unsigned char *flags, bool skip_oif)
> +{
> +	if (nhc->nhc_flags & RTNH_F_DEAD)
> +		*flags |= RTNH_F_DEAD;
> +
> +	if (nhc->nhc_flags & RTNH_F_LINKDOWN) {
> +		*flags |= RTNH_F_LINKDOWN;
> +
> +		rcu_read_lock();
> +		switch (nhc->nhc_family) {
> +		case AF_INET:
> +			if (ip_ignore_linkdown(nhc->nhc_dev))
> +				*flags |= RTNH_F_DEAD;
> +			break;
> +		case AF_INET6:
> +			if (ip6_ignore_linkdown(nhc->nhc_dev))
> +				*flags |= RTNH_F_DEAD;
> +			break;
> +		}
> +		rcu_read_unlock();
> +	}
> +
> +	switch (nhc->nhc_gw_family) {
> +	case AF_INET:
> +		if (nla_put_in_addr(skb, RTA_GATEWAY, nhc->nhc_gw.ipv4))
> +			goto nla_put_failure;
> +		break;
> +	case AF_INET6:
> +		/* if gateway family does not match nexthop family
> +		 * gateway is encoded as RTA_VIA
> +		 */
> +		if (rt_family != nhc->nhc_gw_family) {
> +			int alen = sizeof(struct in6_addr);
> +			struct nlattr *nla;
> +			struct rtvia *via;
> +
> +			nla = nla_reserve(skb, RTA_VIA, alen + 2);
> +			if (!nla)
> +				goto nla_put_failure;
> +
> +			via = nla_data(nla);
> +			via->rtvia_family = AF_INET6;
> +			memcpy(via->rtvia_addr, &nhc->nhc_gw.ipv6, alen);
> +		} else if (nla_put_in6_addr(skb, RTA_GATEWAY,
> +					    &nhc->nhc_gw.ipv6) < 0) {
> +			goto nla_put_failure;
> +		}
> +		break;
> +	}
> +
> +	*flags |= (nhc->nhc_flags &
> +		   (RTNH_F_ONLINK | RTNH_F_OFFLOAD | RTNH_F_TRAP));
> +
> +	if (!skip_oif && nhc->nhc_dev &&
> +	    nla_put_u32(skb, RTA_OIF, nhc->nhc_dev->ifindex))
> +		goto nla_put_failure;
> +
> +	if (lwtunnel_fill_encap(skb, nhc->nhc_lwtstate,
> +				RTA_ENCAP, RTA_ENCAP_TYPE) < 0)
> +		goto nla_put_failure;
> +
> +	return 0;
> +
> +nla_put_failure:
> +	return -EMSGSIZE;
> +}
> +
> +#if IS_ENABLED(CONFIG_IP_ROUTE_MULTIPATH) || IS_ENABLED(CONFIG_IPV6)
> +int fib_add_nexthop(struct sk_buff *skb, const struct fib_nh_common *nhc,
> +		    int nh_weight, u8 rt_family, u32 nh_tclassid)
> +{
> +	const struct net_device *dev = nhc->nhc_dev;
> +	struct rtnexthop *rtnh;
> +	unsigned char flags = 0;
> +
> +	rtnh = nla_reserve_nohdr(skb, sizeof(*rtnh));
> +	if (!rtnh)
> +		goto nla_put_failure;
> +
> +	rtnh->rtnh_hops = nh_weight - 1;
> +	rtnh->rtnh_ifindex = dev ? dev->ifindex : 0;
> +
> +	if (fib_nexthop_info(skb, nhc, rt_family, &flags, true) < 0)
> +		goto nla_put_failure;
> +
> +	rtnh->rtnh_flags = flags;
> +
> +	if (nh_tclassid && nla_put_u32(skb, RTA_FLOW, nh_tclassid))
> +		goto nla_put_failure;
> +
> +	/* length of rtnetlink header + attributes */
> +	rtnh->rtnh_len = nlmsg_get_pos(skb) - (void *)rtnh;
> +
> +	return 0;
> +
> +nla_put_failure:
> +	return -EMSGSIZE;
> +}
> +#endif
> +
> +const struct nla_policy rtm_ipv4_policy[RTA_MAX + 1] = {
> +	[RTA_UNSPEC]		= { .strict_start_type = RTA_DPORT + 1 },
> +	[RTA_DST]		= { .type = NLA_U32 },
> +	[RTA_SRC]		= { .type = NLA_U32 },
> +	[RTA_IIF]		= { .type = NLA_U32 },
> +	[RTA_OIF]		= { .type = NLA_U32 },
> +	[RTA_GATEWAY]		= { .type = NLA_U32 },
> +	[RTA_PRIORITY]		= { .type = NLA_U32 },
> +	[RTA_PREFSRC]		= { .type = NLA_U32 },
> +	[RTA_METRICS]		= { .type = NLA_NESTED },
> +	[RTA_MULTIPATH]		= { .len = sizeof(struct rtnexthop) },
> +	[RTA_FLOW]		= { .type = NLA_U32 },
> +	[RTA_ENCAP_TYPE]	= { .type = NLA_U16 },
> +	[RTA_ENCAP]		= { .type = NLA_NESTED },
> +	[RTA_UID]		= { .type = NLA_U32 },
> +	[RTA_MARK]		= { .type = NLA_U32 },
> +	[RTA_TABLE]		= { .type = NLA_U32 },
> +	[RTA_IP_PROTO]		= { .type = NLA_U8 },
> +	[RTA_SPORT]		= { .type = NLA_U16 },
> +	[RTA_DPORT]		= { .type = NLA_U16 },
> +	[RTA_NH_ID]		= { .type = NLA_U32 },
> +};
> +
> +int ip_valid_fib_dump_req(struct net *net, const struct nlmsghdr *nlh,
> +			  struct fib_dump_filter *filter,
> +			  struct netlink_callback *cb)
> +{
> +	struct netlink_ext_ack *extack = cb->extack;
> +	struct nlattr *tb[RTA_MAX + 1];
> +	struct rtmsg *rtm;
> +	int err, i;
> +
> +	rtm = nlmsg_payload(nlh, sizeof(*rtm));
> +	if (!rtm) {
> +		NL_SET_ERR_MSG(extack, "Invalid header for FIB dump request");
> +		return -EINVAL;
> +	}
> +
> +	if (rtm->rtm_dst_len || rtm->rtm_src_len  || rtm->rtm_tos   ||
> +	    rtm->rtm_scope) {
> +		NL_SET_ERR_MSG(extack, "Invalid values in header for FIB dump request");
> +		return -EINVAL;
> +	}
> +
> +	if (rtm->rtm_flags & ~(RTM_F_CLONED | RTM_F_PREFIX)) {
> +		NL_SET_ERR_MSG(extack, "Invalid flags for FIB dump request");
> +		return -EINVAL;
> +	}
> +	if (rtm->rtm_flags & RTM_F_CLONED)
> +		filter->dump_routes = false;
> +	else
> +		filter->dump_exceptions = false;
> +
> +	filter->flags    = rtm->rtm_flags;
> +	filter->protocol = rtm->rtm_protocol;
> +	filter->rt_type  = rtm->rtm_type;
> +	filter->table_id = rtm->rtm_table;
> +
> +	err = nlmsg_parse_deprecated_strict(nlh, sizeof(*rtm), tb, RTA_MAX,
> +					    rtm_ipv4_policy, extack);
> +	if (err < 0)
> +		return err;
> +
> +	for (i = 0; i <= RTA_MAX; ++i) {
> +		int ifindex;
> +
> +		if (!tb[i])
> +			continue;
> +
> +		switch (i) {
> +		case RTA_TABLE:
> +			filter->table_id = nla_get_u32(tb[i]);
> +			break;
> +		case RTA_OIF:
> +			ifindex = nla_get_u32(tb[i]);
> +
> +			filter->dev = dev_get_by_index_rcu(net, ifindex);
> +			if (!filter->dev)
> +				return -ENODEV;
> +			break;
> +		default:
> +			NL_SET_ERR_MSG(extack, "Unsupported attribute in dump request");
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (filter->flags || filter->protocol || filter->rt_type ||
> +	    filter->table_id || filter->dev) {
> +		filter->filter_set = 1;
> +		cb->answer_flags = NLM_F_DUMP_FILTERED;
> +	}
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(ip_valid_fib_dump_req);

[Severity: Low]
net/core/fib_core.c uses EXPORT_SYMBOL_GPL() for
ip_valid_fib_dump_req(), but the include list at the top of the new
file doesn't pull in <linux/export.h> directly. It only builds today
because one of linux/inetdevice.h, net/addrconf.h, net/lwtunnel.h or
net/route.h brings it in transitively.

scripts/misc-check (check_missing_include_linux_export_h) flags this
exact case. A W=2 build will now warn about net/core/fib_core.c, and
the file will break if a later header cleanup drops the transitive
include.

Since this is a new file, could it include <linux/export.h> explicitly
alongside the other headers? None of the later patches in the series
add it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
