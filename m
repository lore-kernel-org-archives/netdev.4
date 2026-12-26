Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252208;
	b=5rM4P895dbDWA8eSVESSwyR6rqrLBaZkPqLFg6eDUQCvM/VuIp1JTnpCv6lKzFAfOhog
	 69NxPLgZvWlX+4+W5L73QPwnAjJY9JjTGFemlstfsURgOqV6pckYEnT7bjB+h584lwNIO
	 MTZggv/3AJF00W1xatL6tJYa6hlB30+jHbCTrC9rS8wkNJZ1ml7rT2h1BK1x0oiA6BX3d
	 QTNKqYvJkQcvZ8SI5vmHlvfuOE79cxaEEA09A8PusnYZY93Y4RmJ5YjU6Rha7EphSjaR7
	 BT85Ler2vFRbwRZHdvwsP8BZPmkAdazS241Cad79dPuEwBvzWy2GK4XBxT48I5BSSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252208;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rSrWdO2IL+W0+h9VsZvLpbhC5MVW4jvlSf3soyqELl0=;
	b=LxzdNnAq1cgTRUzmiDukuwalBbXPK6K2OMWm2I4ajrDSMAEXaUPMfTdmMI7tVKucN+qs
	 XWAw+QmousCck+U6BIIkOCBL/TaMCjveAQuVwIqf8Sozuz7050k5Vfet58f23PGttLrE5
	 W1JOUq6RmRtkl8uAViOqKQHD3ue9xc81DRftafH2i9g36N8wxr79j/xZjev83OamL6Cwm
	 SeudzxuhN0YEcuKaON13NjXUTnW1BwQ7dHYRph8pV7JULDu5fpC4gClgPPX04D1gvbn/o
	 ygfc+zzwm8C1GGnySVP0AXmrksp1Ucbi6u+YavBYwmmE5PCIwIKqgFseT2Jo78JAVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OavR/5WX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6445606A324
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 02:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OavR/5WX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99DA1F000D9;
	Sat, 26 Dec 2026 02:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252208;
	bh=rSrWdO2IL+W0+h9VsZvLpbhC5MVW4jvlSf3soyqELl0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OavR/5WXtfk3Tq+24JwySGtTYuwlMPaXHKT25KTb0hDG5Hj6lzlJ7iqnYhBMp07iY
	 /FD+xJ9BH/MzKhyZtz2mrFyr60Jjqf6FmRlSHIDVICPbqj4XGbFm+7Gb/0e9hB8Gx2
	 YX9XYZ5jk54x1olHy3lBLYRRnlmVeWYPv5qXbyCBTXjlgwjRXlC10eNDNhf6jy2p0M
	 gdQ7rRHejj634iadjygzrL7doDCvbwDBILsP3EEpV1aPZRkDNwSKhL+83Npc68kitw
	 rXHzeujBqhbt3QEy5JmhB2DwGi6dE1IP2B3w37pez4QMYP4Z512kYi3Rml7x3FYOiu
	 jfqff1Oy3YpVQ==
Subject: Re: [PATCH net v2 6/6] selftests: net: test failed encap changelink
 does not alter state
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, tom@herbertland.com,
 netdev@vger.kernel.org, kuniyu@google.com
Date: Sat, 26 Dec 2026 02:30:07 +0000
Message-ID: <179825220724.179043.18044782990893064755@kernel.org>
In-Reply-To: <20261222021017.2722096-7-yuehaibing@huawei.com>
References: <20261222021017.2722096-7-yuehaibing@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new selftest always fails because of its ip6gretap "locate
  conflict" case.
- [Medium] run_case() in tools/testing/selftests/net/tunnel_encap.sh
  never checks that the captured encap state is non-empty.
- [Low] selftests: net: missing recv() length check reads uninitialized
  resp buffer
- [Low] selftests: net: unaligned char buffers cast to struct nlmsghdr in
  tunnel_encap
- [Low] selftests: net: tunnel_encap.sh masks partial skips and bypasses
  lib.sh helpers
- [Low] selftests: net: tunnel_encap.sh modprobes nonexistent ip6_tnl
  module
- [Low] selftests: net: read_ifindex() hand-rolls sysfs instead of
  if_nametoindex()
- [Low] selftests: net: unchecked addattr_l() and snprintf() allow OOB
  write in helper

--

selftests: net: test failed encap changelink does not alter state

This adds a regression test. It creates ip6tnl, ipip, sit, gre, gretap,
erspan, ip6gre and ip6gretap tunnels with FOU encapsulation, then uses a
small rtnetlink helper to send changelink requests that should fail. After
each failed request it checks that the encapsulation and MTU of the live
tunnel have not changed.

> diff --git a/tools/testing/selftests/net/tunnel_encap.sh b/tools/testing/selftests/net/tunnel_encap.sh
> new file mode 100755
> index 0000000000000..2fe6c339b1bf1
> --- /dev/null
> +++ b/tools/testing/selftests/net/tunnel_encap.sh
> @@ -0,0 +1,204 @@

[ ... ]

> +encap_state()
> +{
> +	$NSEXE ip -d link show dev t0 2>/dev/null |
> +		sed -n 's/.*\(encap [a-z]* encap-sport [^ ]* encap-dport [^ ]*\).*/\1/p'
> +}

[ ... ]

> +	before=$(encap_state)
> +	mtu_before=$(tunnel_mtu)
> +	out=$($NSEXE "$net_dir/tunnel_encap" t0 "$kind" "$@" 2>&1)
> +	rc=$?
> +	after=$(encap_state)
> +	mtu_after=$(tunnel_mtu)
> +
> +	if [ $rc -eq 0 ] || ! echo "$out" | grep -q -- "$expect"; then
> +		echo "FAIL: $kind: $name: unexpected result rc=$rc: $out"
> +		RET=1
> +		return
> +	fi
> +	if [ "$before" != "$after" ]; then

[Severity: Low]
Does a partial skip get reported anywhere other than in this echo?

When setup_tunnels() fails, run_case() prints SKIP and returns without
recording it. The end of the script only exits with $ksft_skip when ran
is 0, meaning every case was skipped. If the IPv4 cases run and pass but
fou6 or the IPv6 tunnel modules are missing, RET stays 0 and the script
prints the final PASS line and exits 0. The kselftest runner then sees a
full pass although the ip6tnl, ip6gre and ip6gretap cases never ran.

The script already sources lib.sh, which has log_test(),
log_test_skip() and EXIT_STATUS for this. ksft_exit_status_merge() ranks
skip above pass, so a partial skip would show up in the exit code.

Could run_case() set RET for each case, report through log_test() and
log_test_skip(), and have the script end with exit $EXIT_STATUS? That
would also remove the need for the ran counter and the open-coded
PASS/FAIL output.

[Severity: Medium]
Can this comparison pass without checking anything?

encap_state() prints only what the sed pattern matches. If the ip -d link
output does not match, it prints nothing. setup_tunnels() only checks the
exit status of "ip link add ... encap fou ...", and run_case() never checks
that before is non-empty. If the pattern misses, before and after are both
empty and this check passes.

The iproute2 print format could cause this. If tnl_print_encap() prints a
non-zero sport as "encap-sport %u" with no trailing space, the output would
read "encap-sport 4444encap-dport 5555" and the pattern would not match. I
could not confirm this from the kernel tree.

The ip6tnl "invalid encap type" case is affected the most. The bug it
targets clears the encap in ip6_tnl_encap_setup() but leaves hlen, and so
the MTU, unchanged. The result is after='' with the same MTU. If before was
also empty, the case would report PASS on an unfixed kernel.

Could the case fail or skip when before is empty, for example with a
[ -n "$before" ] check right after it is captured?

> +		echo "FAIL: $kind: $name: encapsulation changed: " \
> +		     "'${before:-none}' -> '${after:-none}'"
> +		RET=1
> +		return
> +	fi

[ ... ]

> +# ip6gretap: same as above for the L2 variant.
> +run_case ip6gretap "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4

[Severity: Medium]
Can this case ever get -EEXIST on the current kernel?

ip6gretap changelink goes through ip6gre_changelink() ->
ip6gre_changelink_common() -> ip6gre_tunnel_locate(net, p_p, 0).
ip6gre_tunnel_locate() hardcodes the device type:

net/ipv6/ip6_gre.c:ip6gre_tunnel_locate() {
    ...
	t = ip6gre_tunnel_find(net, parms, ARPHRD_IP6GRE);
    ...
}

ip6gre_tunnel_find() only returns a tunnel whose type matches:

		    link == t->parms.link &&
		    type == t->dev->type)
			break;

ip6gretap devices are set up through ip6gre_tap_setup() -> ether_setup(),
so their dev->type is ARPHRD_ETHER. t1 is never found, and this branch in
ip6gre_changelink_common() is skipped:

	t = ip6gre_tunnel_locate(net, p_p, 0);

	if (t) {
		if (t->dev != dev)
			return ERR_PTR(-EEXIST);
	} else {
		t = nt;
	}

The kernel then applies the encap (dport 6666) and t1's addresses to t0,
and the changelink returns 0. The helper gets an ACK with error 0 and exits
0. run_case() takes the [ $rc -eq 0 ] branch, prints "FAIL: ip6gretap:
locate conflict: unexpected result rc=0" and sets RET=1.

Wouldn't that make tunnel_encap.sh exit non-zero on every run? The ip6gre
(L3) case passes because those devices do have type ARPHRD_IP6GRE.

The missing conflict check for ip6gretap is a pre-existing kernel issue and
was not introduced by this patch. Because of it, changelink can leave two
ip6gretap tunnels with identical parameters. The earlier patch "ip6_gre:
apply encap after validating changelink" relies on this check for
ip6gretap, but the check never fires there.

Should this case be dropped or changed? Or should ip6gre_tunnel_locate() be
fixed first so ip6gretap lookups use the correct device type?

[ ... ]

> diff --git a/tools/testing/selftests/net/tunnel_encap.c b/tools/testing/selftests/net/tunnel_encap.c
> --- /dev/null
> +++ b/tools/testing/selftests/net/tunnel_encap.c
> @@ -0,0 +1,254 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Send a tunnel changelink request with the given encap type/port and
> + * tunnel parameters.
> + *
> + * Usage: tunnel_encap <dev> <kind> <encap_type> <dport> <local|-> \
> + *                     <remote|-> [collect_md]
> + *
> + * kind is one of ip6tnl, ipip, sit, gre, gretap, erspan, ip6gre or
> + * ip6gretap.  Used to verify that a failed changelink does not modify the
> + * tunnel.
> + */
> +#include <arpa/inet.h>
> +#include <errno.h>
> +#include <linux/if_link.h>
> +#include <linux/if_tunnel.h>
> +#include <linux/netlink.h>
> +#include <linux/rtnetlink.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/socket.h>
> +#include <unistd.h>
> +
> +static int addattr_l(struct nlmsghdr *n, int maxlen, int type,
> +		     const void *data, int alen)
> +{
> +	int len = RTA_LENGTH(alen);
> +	struct rtattr *rta;
> +
> +	if (NLMSG_ALIGN(n->nlmsg_len) + RTA_ALIGN(len) > (unsigned int)maxlen)
> +		return -1;
> +	rta = (struct rtattr *)((char *)n + NLMSG_ALIGN(n->nlmsg_len));
> +	rta->rta_type = type;
> +	rta->rta_len = len;
> +	if (alen)
> +		memcpy(RTA_DATA(rta), data, alen);
> +	n->nlmsg_len = NLMSG_ALIGN(n->nlmsg_len) + RTA_ALIGN(len);
> +	return 0;
> +}
> +
> +static struct rtattr *addattr_nest(struct nlmsghdr *n, int maxlen, int type)
> +{
> +	struct rtattr *nest = (struct rtattr *)((char *)n +
> +						NLMSG_ALIGN(n->nlmsg_len));
> +
> +	addattr_l(n, maxlen, type, NULL, 0);
> +	return nest;
> +}
> +
> +static void addattr_nest_end(struct nlmsghdr *n, struct rtattr *nest)
> +{
> +	nest->rta_len = (char *)n + NLMSG_ALIGN(n->nlmsg_len) - (char *)nest;
> +}
> +
> +static unsigned int read_ifindex(const char *name)
> +{
> +	char path[256], buf[32];
> +	unsigned int idx = 0;
> +	FILE *f;
> +
> +	snprintf(path, sizeof(path), "/sys/class/net/%s/ifindex", name);
> +	f = fopen(path, "r");
> +	if (!f)
> +		return 0;
> +	if (fgets(buf, sizeof(buf), f))
> +		idx = (unsigned int)strtoul(buf, NULL, 10);
> +	fclose(f);
> +	return idx;
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	char req[4096], resp[4096];

[Severity: Low]
What happens here if addattr_l() fails?

addattr_l() returns -1 when the attribute does not fit, but
addattr_nest() ignores that and returns the nest pointer anyway. If the
message already fills req[], that pointer is req + sizeof(req), and
addattr_nest_end() later writes nest->rta_len two bytes past the end of
the buffer. The addattr_l() calls in main() do not check the return
value either.

This can be reached from the command line because the length of argv[1]
is never limited. The snprintf() in read_ifindex() silently truncates
the path to 256 bytes, so an oversized argument can be crafted to still
resolve to a valid ifindex file. A 4059-byte name of that kind makes the
IFLA_IFNAME attribute fill req[] exactly, and both nests then start out
of bounds.

tunnel_encap.sh only ever passes "t0", so the test itself does not
trigger this. It is still a stack overwrite in the helper that is easy
to avoid. Could main() reject names of IFNAMSIZ or longer, and could the
addattr helpers exit with an error when the buffer is full rather than
leaving it to callers to notice?

[Severity: Low]
Can this use if_nametoindex() from <net/if.h> instead?

read_ifindex() opens /sys/class/net/<name>/ifindex and parses it by
hand. That gives the right answer only if /sys is mounted for the
current network namespace. "ip netns exec" remounts it, so
tunnel_encap.sh works, but running the helper under "unshare -n" or
"nsenter -n" without a matching /sys would fail the lookup, or return
the index of a device with the same name in another namespace.

if_nametoindex() asks the kernel directly in the caller's network
namespace and has no such dependency. Other helpers in this directory
already use it, for example ipsec.c, tap.c, psock_snd.c and
txring_overwrite.c. It would also let you drop this function entirely.

[Severity: Low]
Are these buffers guaranteed to be aligned for struct nlmsghdr?

req[] and resp[] are plain char arrays, so C only guarantees them 1-byte
alignment. main() casts them to struct nlmsghdr *, and through
NLMSG_DATA() to struct ifinfomsg * and struct nlmsgerr *. All of these
have 4-byte members and expect NLMSG_ALIGNTO alignment.

Most compilers will place arrays of this size on a suitable boundary,
but nothing requires it. If one ends up misaligned, the helper can take
a SIGBUS on strict-alignment architectures such as sparc64, and UBSan
builds would report the accesses.

Could both buffers be declared with
__attribute__((aligned(NLMSG_ALIGNTO))), or be wrapped in a union or
struct that contains a struct nlmsghdr?

> +	struct sockaddr_nl sa = { .nl_family = AF_NETLINK };
> +	struct nlmsghdr *nlh = (struct nlmsghdr *)req;
> +	struct ifinfomsg *ifi;
> +	struct rtattr *li, *data;
> +	struct in6_addr laddr6, raddr6;
> +	struct in_addr laddr4, raddr4;
> +	int encap_type_attr, encap_dport_attr;
> +	int local_attr, remote_attr, collect_md_attr;
> +	__be16 dport;
> +	int have_local, have_remote, collect_md, is_v6, is_gre;
> +	struct iovec iov;
> +	struct msghdr msg;
> +	const char *kind;
> +	unsigned int idx;
> +	uint16_t type;
> +	ssize_t len;
> +	int fd;
> +
> +	if (argc < 7) {
> +		fprintf(stderr,
> +			"usage: %s <dev> <kind> <encap_type> <dport> <local|-> <remote|-> [collect_md]\n",
> +			argv[0]);
> +		return 2;
> +	}
> +	kind = argv[2];
> +	is_gre = !strcmp(kind, "gre") || !strcmp(kind, "gretap") ||
> +		 !strcmp(kind, "erspan") || !strcmp(kind, "ip6gre") ||
> +		 !strcmp(kind, "ip6gretap");
> +	if (strcmp(kind, "ip6tnl") && strcmp(kind, "ipip") &&
> +	    strcmp(kind, "sit") && !is_gre) {
> +		fprintf(stderr, "unsupported tunnel kind: %s\n", kind);
> +		return 2;
> +	}
> +	is_v6 = !strcmp(kind, "ip6tnl") || !strcmp(kind, "ip6gre") ||
> +		!strcmp(kind, "ip6gretap");
> +
> +	if (is_gre) {
> +		encap_type_attr = IFLA_GRE_ENCAP_TYPE;
> +		encap_dport_attr = IFLA_GRE_ENCAP_DPORT;
> +		local_attr = IFLA_GRE_LOCAL;
> +		remote_attr = IFLA_GRE_REMOTE;
> +		collect_md_attr = IFLA_GRE_COLLECT_METADATA;
> +	} else {
> +		encap_type_attr = IFLA_IPTUN_ENCAP_TYPE;
> +		encap_dport_attr = IFLA_IPTUN_ENCAP_DPORT;
> +		local_attr = IFLA_IPTUN_LOCAL;
> +		remote_attr = IFLA_IPTUN_REMOTE;
> +		collect_md_attr = IFLA_IPTUN_COLLECT_METADATA;
> +	}
> +	idx = read_ifindex(argv[1]);
> +	if (!idx) {
> +		fprintf(stderr, "no such device: %s\n", argv[1]);
> +		return 2;
> +	}
> +	type = (uint16_t)strtoul(argv[3], NULL, 0);
> +	dport = htons((uint16_t)strtoul(argv[4], NULL, 0));
> +	have_local = strcmp(argv[5], "-") != 0;
> +	have_remote = strcmp(argv[6], "-") != 0;
> +	collect_md = argc > 7 && !strcmp(argv[7], "collect_md");
> +
> +	if (have_local) {
> +		if (is_v6) {
> +			if (inet_pton(AF_INET6, argv[5], &laddr6) != 1) {
> +				fprintf(stderr, "bad local address: %s\n",
> +					argv[5]);
> +				return 2;
> +			}
> +		} else if (inet_pton(AF_INET, argv[5], &laddr4) != 1) {
> +			fprintf(stderr, "bad local address: %s\n", argv[5]);
> +			return 2;
> +		}
> +	}
> +	if (have_remote) {
> +		if (is_v6) {
> +			if (inet_pton(AF_INET6, argv[6], &raddr6) != 1) {
> +				fprintf(stderr, "bad remote address: %s\n",
> +					argv[6]);
> +				return 2;
> +			}
> +		} else if (inet_pton(AF_INET, argv[6], &raddr4) != 1) {
> +			fprintf(stderr, "bad remote address: %s\n", argv[6]);
> +			return 2;
> +		}
> +	}
> +
> +	memset(req, 0, sizeof(req));
> +	nlh->nlmsg_len = NLMSG_LENGTH(sizeof(*ifi));
> +	nlh->nlmsg_type = RTM_NEWLINK;
> +	nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
> +	nlh->nlmsg_seq = 1;
> +
> +	ifi = NLMSG_DATA(nlh);
> +	ifi->ifi_family = AF_UNSPEC;
> +	ifi->ifi_index = idx;
> +
> +	addattr_l(nlh, sizeof(req), IFLA_IFNAME, argv[1], strlen(argv[1]) + 1);
> +	li = addattr_nest(nlh, sizeof(req), IFLA_LINKINFO);
> +	addattr_l(nlh, sizeof(req), IFLA_INFO_KIND, kind, strlen(kind) + 1);
> +	data = addattr_nest(nlh, sizeof(req), IFLA_INFO_DATA);
> +	addattr_l(nlh, sizeof(req), encap_type_attr, &type, sizeof(type));
> +	addattr_l(nlh, sizeof(req), encap_dport_attr, &dport, sizeof(dport));
> +	if (have_local) {
> +		if (is_v6)
> +			addattr_l(nlh, sizeof(req), local_attr, &laddr6,
> +				  sizeof(laddr6));
> +		else
> +			addattr_l(nlh, sizeof(req), local_attr, &laddr4,
> +				  sizeof(laddr4));
> +	}
> +	if (have_remote) {
> +		if (is_v6)
> +			addattr_l(nlh, sizeof(req), remote_attr, &raddr6,
> +				  sizeof(raddr6));
> +		else
> +			addattr_l(nlh, sizeof(req), remote_attr, &raddr4,
> +				  sizeof(raddr4));
> +	}
> +	if (!strcmp(kind, "erspan")) {
> +		__be16 gre_flags = GRE_SEQ | GRE_KEY;
> +		__be32 gre_key = htonl(102);
> +
> +		addattr_l(nlh, sizeof(req), IFLA_GRE_IFLAGS, &gre_flags,
> +			  sizeof(gre_flags));
> +		addattr_l(nlh, sizeof(req), IFLA_GRE_OFLAGS, &gre_flags,
> +			  sizeof(gre_flags));
> +		addattr_l(nlh, sizeof(req), IFLA_GRE_IKEY, &gre_key,
> +			  sizeof(gre_key));
> +		addattr_l(nlh, sizeof(req), IFLA_GRE_OKEY, &gre_key,
> +			  sizeof(gre_key));
> +	}
> +	if (collect_md)
> +		addattr_l(nlh, sizeof(req), collect_md_attr, NULL, 0);
> +	addattr_nest_end(nlh, data);
> +	addattr_nest_end(nlh, li);
> +
> +	fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
> +	if (fd < 0) {
> +		perror("socket");
> +		return 2;
> +	}
> +	if (bind(fd, (struct sockaddr *)&sa, sizeof(sa)) < 0) {
> +		perror("bind");
> +		return 2;
> +	}
> +
> +	memset(&iov, 0, sizeof(iov));
> +	iov.iov_base = nlh;
> +	iov.iov_len = nlh->nlmsg_len;
> +	memset(&msg, 0, sizeof(msg));
> +	msg.msg_name = &sa;
> +	msg.msg_namelen = sizeof(sa);
> +	msg.msg_iov = &iov;
> +	msg.msg_iovlen = 1;
> +
> +	if (sendmsg(fd, &msg, 0) < 0) {
> +		perror("sendmsg");
> +		return 2;
> +	}
> +	len = recv(fd, resp, sizeof(resp), 0);
> +	if (len < 0) {
> +		perror("recv");
> +		return 2;
> +	}
> +
> +	{
> +		struct nlmsghdr *r = (struct nlmsghdr *)resp;
> +		struct nlmsgerr *e = NLMSG_DATA(r);
> +
> +		if (r->nlmsg_type == NLMSG_ERROR) {
> +			fprintf(stderr, "netlink error: %d (%s)\n", e->error,
> +				e->error ? strerror(-e->error) : "ack");
> +			return e->error ? 1 : 0;
> +		}
> +	}
> +
> +	fprintf(stderr, "unexpected reply type %d\n",
> +		((struct nlmsghdr *)resp)->nlmsg_type);
> +	return 1;
> +}

[Severity: Low]
Should the length returned by recv() be checked before the reply is
parsed?

main() only handles len < 0. It then reads r->nlmsg_type and, for
NLMSG_ERROR, e->error, without checking that len covers a struct
nlmsghdr or the struct nlmsgerr behind it. resp[] is not initialized
either, unlike req[], which is cleared with memset().

If recv() returned 0 or a short message, the helper would interpret
stale stack bytes as the reply. The printed error, the strerror()
argument and the exit status would then all be meaningless, and
run_case() decides pass or fail from exactly that output.

The kernel normally sends a complete NLMSG_ERROR for this request, so
this is unlikely to be hit in practice. Still, a check that len is at
least NLMSG_LENGTH(sizeof(*e)) before e->error is used, plus NLMSG_OK()
for the header, would turn a bad reply into a clear failure.

[ ... ]

> @@ -0,0 +1,204 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# A failed tunnel encap changelink must not modify the live tunnel.
> +#
> +# Covered failure paths:
> +#  1. ip6_tnl_encap_setup() must not clear the encapsulation when the
> +#     requested encap type is invalid (not registered).
> +#  2. ip6_tnl_changelink(), ipip_changelink(), ipip6_changelink(),
> +#     ipgre_changelink(), erspan_changelink() and ip6gre_changelink()
> +#     must validate the new parameters before applying the encapsulation.
> +#
> +# In every case the failed request must leave the encapsulation and MTU of
> +# the live tunnel unchanged.
> +
> +source lib.sh
> +
> +RET=0
> +ns=""
> +ran=0
> +
> +cleanup()
> +{
> +	cleanup_ns "$ns"
> +}
> +
> +trap cleanup EXIT
> +
> +# FOU encapsulation is provided by the fou and fou6 modules.
> +for m in fou fou6 ip_gre ipip ip6_gre sit ip6_tnl; do
> +	command -v modprobe >/dev/null 2>&1 && modprobe -q "$m" 2>/dev/null
> +done
> +
> +if ! setup_ns ns; then
> +	exit $ksft_skip
> +fi
> +NSEXE="ip netns exec $ns"
> +
> +encap_state()
> +{
> +	$NSEXE ip -d link show dev t0 2>/dev/null |
> +		sed -n 's/.*\(encap [a-z]* encap-sport [^ ]* encap-dport [^ ]*\).*/\1/p'
> +}
> +
> +tunnel_mtu()
> +{
> +	$NSEXE ip -o link show dev t0 2>/dev/null |
> +		sed -n 's/.* mtu \([0-9]*\).*/\1/p'
> +}
> +
> +# setup_tunnels <kind>
> +#
> +# Create t0 with FOU encapsulation and t1 without it.  t1 uses different
> +# addresses so that a changelink of t0 with t1's parameters conflicts.
> +setup_tunnels()
> +{
> +	local kind=$1 l r al ar
> +	local extra=()
> +
> +	case $kind in
> +	ip6tnl)
> +		l=2001:db8::1
> +		r=2001:db8::2
> +		al=2001:db8::3
> +		ar=2001:db8::4
> +		extra=(mode ip6ip6)
> +		;;
> +	ip6gre|ip6gretap)
> +		l=2001:db8::1
> +		r=2001:db8::2
> +		al=2001:db8::3
> +		ar=2001:db8::4
> +		;;
> +	gre|gretap)
> +		l=192.0.2.1
> +		r=192.0.2.2
> +		al=192.0.2.3
> +		ar=192.0.2.4
> +		;;
> +	erspan)
> +		l=192.0.2.1
> +		r=192.0.2.2
> +		al=192.0.2.3
> +		ar=192.0.2.4
> +		extra=(seq key 102 erspan_ver 1 erspan 488)
> +		;;
> +	ipip|sit)
> +		l=192.0.2.1
> +		r=192.0.2.2
> +		al=192.0.2.3
> +		ar=192.0.2.4
> +		;;
> +	*)
> +		return 1
> +		;;
> +	esac
> +
> +	$NSEXE ip link del t0 2>/dev/null
> +	$NSEXE ip link del t1 2>/dev/null
> +	$NSEXE ip link add dev t0 type "$kind" "${extra[@]}" \
> +		local "$l" remote "$r" \
> +		encap fou encap-sport 4444 encap-dport 5555 || return 1
> +	$NSEXE ip link add dev t1 type "$kind" "${extra[@]}" \
> +		local "$al" remote "$ar" || return 1
> +	return 0
> +}
> +
> +# run_case <kind> <name> <expected error> <helper args...>
> +run_case()
> +{
> +	local kind=$1 name=$2 expect=$3 before after mtu_before mtu_after out rc
> +
> +	shift 3
> +	if ! setup_tunnels "$kind"; then
> +		echo "SKIP: $kind: $name (tunnel or FOU encapsulation unavailable)"
> +		return
> +	fi
> +	ran=$((ran + 1))
> +
> +	before=$(encap_state)
> +	mtu_before=$(tunnel_mtu)
> +	out=$($NSEXE "$net_dir/tunnel_encap" t0 "$kind" "$@" 2>&1)
> +	rc=$?
> +	after=$(encap_state)
> +	mtu_after=$(tunnel_mtu)
> +
> +	if [ $rc -eq 0 ] || ! echo "$out" | grep -q -- "$expect"; then
> +		echo "FAIL: $kind: $name: unexpected result rc=$rc: $out"
> +		RET=1
> +		return
> +	fi
> +	if [ "$before" != "$after" ]; then
> +		echo "FAIL: $kind: $name: encapsulation changed: " \
> +		     "'${before:-none}' -> '${after:-none}'"
> +		RET=1
> +		return
> +	fi
> +	if [ -n "$mtu_before" ] && [ "$mtu_before" != "$mtu_after" ]; then
> +		echo "FAIL: $kind: $name: MTU changed: $mtu_before -> $mtu_after"
> +		RET=1
> +		return
> +	fi
> +	echo "PASS: $kind: $name"
> +}
> +
> +# ip6tnl: ip6_tnl_encap_setup() must reject an unsupported encap type
> +# without clearing the current encapsulation.
> +run_case ip6tnl "invalid encap type" "-22" 99 5555 2001:db8::1 2001:db8::2
> +
> +# ip6tnl: collect_md cannot be enabled through changelink.  Use a valid
> +# encap type and a different dport so that applying it before the
> +# validation fails is detected.
> +run_case ip6tnl "collect_md rejection" "-22" 1 6666 2001:db8::1 2001:db8::2 \
> +	 collect_md
> +
> +# ip6tnl: parameters matching another tunnel are rejected with -EEXIST.
> +run_case ip6tnl "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4
> +
> +# ipip: dropping the remote address of a point-to-point tunnel is rejected
> +# before the encapsulation is applied.
> +run_case ipip "point-to-point mismatch" "-22" 1 6666 192.0.2.1 -
> +
> +# ipip: collect_md cannot be enabled through changelink.
> +run_case ipip "collect_md rejection" "-22" 1 6666 192.0.2.1 192.0.2.2 \
> +	 collect_md
> +
> +# ipip: parameters matching another tunnel are rejected with -EEXIST.
> +run_case ipip "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
> +
> +# sit: dropping the remote address of a point-to-point tunnel is rejected
> +# before the encapsulation is applied.
> +run_case sit "point-to-point mismatch" "-22" 1 6666 192.0.2.1 -
> +
> +# sit: parameters matching another tunnel are rejected with -EEXIST.
> +run_case sit "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
> +
> +# gre: dropping the remote address of a point-to-point tunnel is rejected
> +# before the encapsulation is applied.
> +run_case gre "point-to-point mismatch" "-22" 1 6666 192.0.2.1 -
> +
> +# gre: parameters matching another tunnel are rejected with -EEXIST.
> +run_case gre "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
> +
> +# gretap: parameters matching another tunnel are rejected with -EEXIST.
> +run_case gretap "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
> +
> +# erspan: parameters matching another tunnel are rejected with -EEXIST
> +# before the encapsulation is applied.
> +run_case erspan "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
> +
> +# ip6gre: parameters matching another tunnel are rejected with -EEXIST
> +# before the encapsulation is applied.
> +run_case ip6gre "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4
> +
> +# ip6gretap: same as above for the L2 variant.
> +run_case ip6gretap "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4
> +
> +if [ $ran -eq 0 ]; then
> +	echo "SKIP: no tunnel encapsulation support available"
> +	exit $ksft_skip
> +fi
> +
> +[ $RET -eq 0 ] && echo "PASS: failed encap changelink left the tunnel unchanged"
> +exit $RET

[Severity: Low]
Should ip6_tnl be ip6_tunnel here?

There is no module called ip6_tnl. net/ipv6/Makefile builds
ip6_tunnel.o for CONFIG_IPV6_TUNNEL, and net/ipv6/ip6_tunnel.c only adds
the rtnl link alias for "ip6tnl" and the netdev alias for "ip6tnl0". The
modprobe for this entry therefore always fails, and the -q option and
the stderr redirect hide the error.

In most setups "ip link add ... type ip6tnl" will still autoload the
module through the rtnl link alias, so the mistake goes unnoticed. Where
autoloading is disabled or restricted and CONFIG_IPV6_TUNNEL=m, the
ip6tnl cases would be skipped even though the module is available.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222021017.2722096-1-yuehaibing%40huawei.com
