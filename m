Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039029;
	b=WF69cYNE2BeHkzHb0n5aJcolMQkY5fLvbuqqi2mHLUW1PT6sfBa8kcpyuxnZECincVIl
	 oVC1YoBIUfdb7C9B8AF7XbZ4uyQGrwZfwaGWiGJsglrKN4r5bV6JEAitiaCqIZ+HHuzPo
	 KD0PlTgi0Y2fw3TP0qRxrVeXL6NKWOvsqYQOVkzdS8kE+d32btZ7lzj6+W1Kgh6j89Wgp
	 0i/m95j+/YDBsbG9vzqLG3/U5xskB/08xAPNZp2i74Ow804ZGzsvHcU6/St8tHo7P5n+u
	 9JFT0DaQPscaaGKTj5llw6/CxJkbh/WmOfcu2w+Bkz1kGWB9LGZLzC7T48O8gNjK9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039029;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=B8VW4LlZNXvb9qUsBiTsru0F9Z89ibWGDVjFmpb1Gm8=;
	b=PWubHto96qsS/esiXTr8ECr7cVnDI68o6QD5V7MayHw49/gZfmGqXi4tNo+0/AoJM4dw
	 RqwVKosJbopwTFGuaFhoyaQS4+MOgxZg69bf7vmKRZ9p7C/7SSlglblpUIUfEPbd7uwta
	 CPqwefyf7DXgztB7AkQVWCzxgpEHgoAboClYWbtyXFn9Q/apdWOx1jfAGMvfkW6CD218A
	 Db9tJZGRE5587sF0aCecyp1I55GSCIa4/xBA3hrsUc5pYg4atSgVKCj3otUmonTnF1t46
	 TY1SGe5xd34PhNF30dMKKL0Liasc1pZV0WvOYyeyppiAhdQImk++E43UCaiFEDkYIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=z1mYx33u;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47CD606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=z1mYx33u
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=B8VW4LlZNXvb9qUsBiTsru0F9Z89ibWGDVjFmpb1Gm8=;
	b=z1mYx33upjw6q+VBoEfqx9JJ016GBQD6ZqTKpn+URaLZpDq+5BDLeiu3Z8N0lHAVBWCIQbt0x
	sxB1QNKQQHPbFhutbf1f+jeHriE/fAJVnwuJ255lWI3ih+CsXyaBaA5+mHWe+LeIZbIkoesXanE
	HpCyCUgf0k2Hsd3qpUlqzMA=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jmTNl1B4fz12LFQ;
	Sat, 12 Dec 2026 09:28:39 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 2F88640561;
	Sat, 12 Dec 2026 09:30:19 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 12 Dec 2026 09:30:18 +0800
Message-ID: <0e5deba5-0340-4cbb-bebd-0f2ab4715547@huawei.com>
Date: Sat, 12 Dec 2026 09:30:17 +0800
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
Subject: Re: [PATCH net-next] ip6_tunnel: validate encap before updating
 tunnel state
To: <netdev-bot+sinfo@kernel.org>
CC: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <tom@herbertland.com>,
	<netdev@vger.kernel.org>
References: <20261211092354.657467-1-yuehaibing@huawei.com>
 <179697973994.3307.13437164035413853433@kernel.org>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <179697973994.3307.13437164035413853433@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/11 17:02, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This was found during code review of the IPv6 encap setup path
while comparing it with the IPv4 implementation; it was not from
production or a syzbot report.

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 

On an unpatched kernel the failed changelink
returns -EINVAL, but ip6_tnl_encap_setup() has already cleared the live
tunnel's encapsulation. FOU-encapsulated traffic is then 100% dropped in
a VM test. There is no WARN, oops, or stack trace; the state corruption
is silent. With the patch the same request still fails with -EINVAL, but
the encapsulation is left unchanged.

The reproducer below sends an unsupported encap type through rtnetlink；

#include <arpa/inet.h>
#include <linux/if_link.h>
#include <linux/if_tunnel.h>
#include <linux/netlink.h>
#include <linux/rtnetlink.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

static int addattr_l(struct nlmsghdr *n, int maxlen, int type,
		     const void *data, int alen)
{
	int len = RTA_LENGTH(alen);
	struct rtattr *rta;

	if (NLMSG_ALIGN(n->nlmsg_len) + RTA_ALIGN(len) > (unsigned int)maxlen)
		return -1;
	rta = (struct rtattr *)((char *)n + NLMSG_ALIGN(n->nlmsg_len));
	rta->rta_type = type;
	rta->rta_len = len;
	if (alen)
		memcpy(RTA_DATA(rta), data, alen);
	n->nlmsg_len = NLMSG_ALIGN(n->nlmsg_len) + RTA_ALIGN(len);
	return 0;
}

static struct rtattr *addattr_nest(struct nlmsghdr *n, int maxlen, int type)
{
	struct rtattr *nest = (struct rtattr *)((char *)n +
						NLMSG_ALIGN(n->nlmsg_len));

	addattr_l(n, maxlen, type, NULL, 0);
	return nest;
}

static void addattr_nest_end(struct nlmsghdr *n, struct rtattr *nest)
{
	nest->rta_len = (char *)n + NLMSG_ALIGN(n->nlmsg_len) - (char *)nest;
}

static unsigned int read_ifindex(const char *name)
{
	char path[256], buf[32];
	unsigned int idx = 0;
	FILE *f;

	snprintf(path, sizeof(path), "/sys/class/net/%s/ifindex", name);
	f = fopen(path, "r");
	if (!f)
		return 0;
	if (fgets(buf, sizeof(buf), f))
		idx = strtoul(buf, NULL, 10);
	fclose(f);
	return idx;
}

int main(int argc, char **argv)
{
	char req[4096], resp[4096];
	struct sockaddr_nl sa = { .nl_family = AF_NETLINK };
	struct nlmsghdr *nlh = (struct nlmsghdr *)req;
	struct ifinfomsg *ifi;
	struct rtattr *li, *data;
	struct in6_addr laddr, raddr;
	__be16 dport = htons(6666);
	unsigned int idx;
	uint16_t type;
	ssize_t len;
	int fd;

	if (argc != 3) {
		fprintf(stderr, "usage: %s <dev> <encap_type>\n", argv[0]);
		return 2;
	}
	idx = read_ifindex(argv[1]);
	if (!idx) {
		fprintf(stderr, "no such device: %s\n", argv[1]);
		return 2;
	}
	type = (uint16_t)strtoul(argv[2], NULL, 0);
	if (inet_pton(AF_INET6, "2001:db8::1", &laddr) != 1 ||
	    inet_pton(AF_INET6, "2001:db8::2", &raddr) != 1)
		return 2;

	memset(req, 0, sizeof(req));
	nlh->nlmsg_len = NLMSG_LENGTH(sizeof(*ifi));
	nlh->nlmsg_type = RTM_NEWLINK;
	nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
	nlh->nlmsg_seq = 1;

	ifi = NLMSG_DATA(nlh);
	ifi->ifi_family = AF_UNSPEC;
	ifi->ifi_index = idx;

	addattr_l(nlh, sizeof(req), IFLA_IFNAME, argv[1], strlen(argv[1]) + 1);
	li = addattr_nest(nlh, sizeof(req), IFLA_LINKINFO);
	addattr_l(nlh, sizeof(req), IFLA_INFO_KIND, "ip6tnl",
		  sizeof("ip6tnl"));
	data = addattr_nest(nlh, sizeof(req), IFLA_INFO_DATA);
	addattr_l(nlh, sizeof(req), IFLA_IPTUN_ENCAP_TYPE, &type, sizeof(type));
	addattr_l(nlh, sizeof(req), IFLA_IPTUN_ENCAP_DPORT, &dport,
		  sizeof(dport));
	addattr_l(nlh, sizeof(req), IFLA_IPTUN_LOCAL, &laddr, sizeof(laddr));
	addattr_l(nlh, sizeof(req), IFLA_IPTUN_REMOTE, &raddr, sizeof(raddr));
	addattr_nest_end(nlh, data);
	addattr_nest_end(nlh, li);

	fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
	if (fd < 0) {
		perror("socket");
		return 2;
	}
	if (bind(fd, (struct sockaddr *)&sa, sizeof(sa)) < 0) {
		perror("bind");
		return 2;
	}
	if (sendto(fd, nlh, nlh->nlmsg_len, 0,
		   (struct sockaddr *)&sa, sizeof(sa)) < 0) {
		perror("sendto");
		return 2;
	}
	len = recv(fd, resp, sizeof(resp), 0);
	if (len < 0) {
		perror("recv");
		return 2;
	}

	{
		struct nlmsghdr *r = (struct nlmsghdr *)resp;
		struct nlmsgerr *e = NLMSG_DATA(r);

		if (r->nlmsg_type == NLMSG_ERROR) {
			fprintf(stderr, "netlink error: %d (%s)\n", e->error,
				e->error ? strerror(-e->error) : "ack");
			return e->error ? 1 : 0;
		}
	}

	fprintf(stderr, "unexpected reply type %d\n",
		((struct nlmsghdr *)resp)->nlmsg_type);
	return 1;
}


Setup:

#!/bin/bash
set -u

cleanup()
{
	ip netns del A 2>/dev/null
	ip netns del B 2>/dev/null
}
trap cleanup EXIT

ip netns add A
ip netns add B
ip link add veth0 netns A type veth peer name veth1 netns B
ip -n A link set veth0 up
ip -n B link set veth1 up
ip -n A addr add 2001:db8::1/64 dev veth0 nodad
ip -n B addr add 2001:db8::2/64 dev veth1 nodad

ip -n A link add t0 type ip6tnl mode ip6ip6 \
	local 2001:db8::1 remote 2001:db8::2 \
	encap fou encap-sport 4444 encap-dport 5555
ip -n B link add t0 type ip6tnl mode ip6ip6 \
	local 2001:db8::2 remote 2001:db8::1 \
	encap fou encap-sport 4444 encap-dport 5555
ip -n A addr add 2001:db8:1::1/64 dev t0 nodad
ip -n B addr add 2001:db8:1::2/64 dev t0 nodad
ip -n A link set t0 up
ip -n B link set t0 up

# FOU receive sockets
ip -n A -6 fou add port 5555 ipproto 41
ip -n B -6 fou add port 5555 ipproto 41

# This path only passes UDP/FOU; native ip6ip6 is dropped.
ip netns exec B ip6tables-legacy -A INPUT -p ipv6 -j DROP 2>/dev/null ||
	ip netns exec B ip6tables -A INPUT -p 41 -j DROP
ip netns exec B ip6tables-legacy -L INPUT -n

echo "=== BEFORE ==="
ip netns exec A ping -6 -c 3 -W 1 2001:db8:1::2

echo "=== BAD CHANGELINK ==="
ip netns exec A /tmp/ip6tnl_bad_encap t0 99
echo "rc=$?"

echo "=== AFTER ==="
ip netns exec A ping -6 -c 3 -W 1 2001:db8:1::2


Without this fix

  Chain INPUT (policy ACCEPT)
  target     prot opt source               destination
  DROP       41   --  ::/0                 ::/0

  === BEFORE ===
  64 bytes from 2001:db8:1::2: icmp_seq=1 ttl=64 time=0.442 ms
  64 bytes from 2001:db8:1::2: icmp_seq=2 ttl=64 time=0.099 ms
  64 bytes from 2001:db8:1::2: icmp_seq=3 ttl=64 time=0.105 ms
  3 packets transmitted, 3 received, 0% packet loss

  === BAD CHANGELINK ===
  netlink error: -22 (Invalid argument)
  rc=1

  === AFTER ===
  3 packets transmitted, 0 received, 100% packet loss

With this fix
  Chain INPUT (policy ACCEPT)
  target     prot opt source               destination
  DROP       41   --  ::/0                 ::/0

  === BEFORE ===
  64 bytes from 2001:db8:1::2: icmp_seq=1 ttl=64 time=0.188 ms
  64 bytes from 2001:db8:1::2: icmp_seq=2 ttl=64 time=0.104 ms
  64 bytes from 2001:db8:1::2: icmp_seq=3 ttl=64 time=0.095 ms
  3 packets transmitted, 3 received, 0% packet loss

  === BAD CHANGELINK ===
  netlink error: -22 (Invalid argument)
  rc=1

  === AFTER ===
  64 bytes from 2001:db8:1::2: icmp_seq=1 ttl=64 time=0.137 ms
  64 bytes from 2001:db8:1::2: icmp_seq=2 ttl=64 time=0.110 ms
  64 bytes from 2001:db8:1::2: icmp_seq=3 ttl=64 time=0.098 ms
  3 packets transmitted, 3 received, 0% packet loss

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
