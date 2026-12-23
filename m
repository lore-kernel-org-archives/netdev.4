Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028045;
	b=Et7UXOXwVD1dt1FVdSXKOnt6MmwEZ6VgAXD/EEfpGVOqy8IP8oRI0OXiXUm7aXmKG612
	 ywImwPzzaox42FFAkzYRkvTLUbW2Ek6S1P9rjgxyaMQwpYNpv6S0+QOMgCLy1yxL0Ml2T
	 WsX4ravr5nyWtgDx8DG4HYeAamkw+WQLIUEDEyyyw5dHs0XsIU/7dybIPHvhQYCrSgXiB
	 LRwGAGieUAWNn4xv1GHfDHn/vhnDma7d9xbfSaHrRlPbw8m0jrjjg02VQf+Vb8Vu0Ri/a
	 1eAm0i/YvMzjOpsx3iKyAXfz4bnvVIIRPkXK2aCkWPzMcCVIPcWAKnRJIr1FsLxdgCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GDI9l/AYPx3w/BKZlNDg9w5mBV6BacM27nobuExdpPI=;
	b=mT5Qra3iHet9F/z4g8gTWQKeHKgwgWOome0TsZR4IfYDhyqd3WKXfDYHPBM+pjjAsKnH
	 miM84PFj+/VJDSvH3Boe9ZfSwjJF+m4BGy0/t/lEpzPkfRmyfi3+R2Sq2uvLk0s30p8cI
	 98oEFYJQqWn4cqodBhitc9d/n4t/B3JU0w80yOWLLJgkivWo3hT5ZMf0W8vc14GDO3CzH
	 +dEi8tMYVmIeefD53etb2AUO1Ub0/p5Pras3G69MQoAhKkPfcjuccdQIpi50Vko5p9eJw
	 uOU8WgErvw4Y3Fk3XAimxDFhpMaxdnWZqWwRA+s3YXOcEScl+sGY/SJXXWZwq+Mwqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=eQXy5G2x;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD1F606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=eQXy5G2x
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so1063eec.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798028044; x=1798632844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDI9l/AYPx3w/BKZlNDg9w5mBV6BacM27nobuExdpPI=;
        b=eQXy5G2xj5VPJPUodVen5q0b36yHaTpHWW67f7DfOAU7sonv7i4+3f0lNyn/Sfw/ki
         /Sg5nYIhzsBVV3p2xlqYVbDAT/UiijKWapi1bhYQDWKrt/F1e+CIfISpzQ5HfFqZ1owy
         c/QRowPTnnPXSxx3VM59s2l58a54ZTplYWuMBYrdXkWH6JFSldbO2o0B+vsNmDdRV8rb
         9WLc3ENE9JsLawC81qZNqc8S/CdCI62CajXOJ+4G1hivXQ17BvuNyXKESZ+bGY4PITWn
         vo7sQvDZxDzD6gx78d3wSiNTkn3Z35FEnT7BaPx2lkkOutqnthPQ+t9vVP5eSeHu1Xey
         yu3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028044; x=1798632844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDI9l/AYPx3w/BKZlNDg9w5mBV6BacM27nobuExdpPI=;
        b=i0PYDuH7TrN96MD5Ax/3GF48iNX/ROSu8fTVNt2nB7f6bHw27gAlmr0JRfCMFlX+NX
         QJXhivHFTkeb7+XzeUmUSYP5j/qkQB5F5YOBIweJWUya3A6RKRHUU/GPgKDQ/8eZgden
         8xM5J7jN+PtFPTK7KkVFRBQyAE50jA77pWZ7UtAsxHeiA83r/lsAD5WjG/vElOIihDDB
         L0fZRK5syC067QvfzUhSb2DaD1FxkVtW1TpRL+Fwg79CcSuy/5qPvqx/fsELcOKaZGMU
         BH1GRfH01u/UYY7OuXDeSPjXE8bs2wTc5NW+4ZH/8mgNN2Gg7Prab/YyFnIgTQYF93/h
         Gsvw==
X-Gm-Message-State: AB4q+uGP1PqsxcfkQ/r4IBbFSKiK9lK70rni297+ML+G+YqiN3teTj3N
	4PzQWz6qEn8pB74wDmsCrKa8/B663jpAdjU3/rFw/RIUyjOnaWcgIZYtD10KzA7LPf7+2ZAuemP
	DQZnCQw==
X-Gm-Gg: AZFdTZeO+/CrdB7qRkD10NMfN5F92NktLW3v7nyon8LOkq6wmeJSxUCnDXblt/cLE2i
	EpZBISZ/NqBHOz2nMhhwIG8gIg2pMmkCwsq3vqPeSrtBpgvHnJrmhqS6/ThVdAN96mkPh/hZZpW
	IPjlsCkR9Ar6Z9rTjxz9ZDbpEysjMhkLWXlCqiOQi0OxJ525Lx4H0EyUdwUrvSGZdBnHeoiA+se
	YAIeEjSMJRZ9G8OIlzdwQ/XuwkY03ysSfu9uhHZoB+cyh1c7cmt+tRrQ7sNWYEi94LruO7KCKUb
	AnCx4hahD6hp+ZUNIPwLE2lsEI2oivY68eoajDTU/8A23vnBZnFHvECKZ/SBGhxKcat6+Ea4u5c
	kG0RHfhsYt2M5pPrPR5kssQ4pZ67LCFpaykxSZeme47HgjpWOC+xOziilJcgbg0RCIdvrUjWhQZ
	ODtPyA9zLXapz0WMvFicASbwgM99htKqXFPpwZ3spKnLCpDNLHv71W5MU1l8pJFwqrW9egoGBYT
	XMpwss+ktGSYQuaWQCa8uu8V4Y6a4SW3IEnoNKQCeCQQngKAcN2ubL2sjhhwajZ7C76uR+LEaZy
	Z0IhXRxYvZE6QWdtyDihzEMFWJkPTgFbu5bci2ip2bKVbqFCKMvhiHsWxJHN42TYTw9yGSXYkLI
	+sCqa
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr7626225eec.16.1798028044301;
        Wed, 23 Dec 2026 04:14:04 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([155.94.157.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm6419950eec.16.2026.12.23.04.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:14:03 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org,
	dsahern@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	idosch@nvidia.com,
	code@timstallard.me.uk,
	vega@nebusec.ai,
	zzyy19904204639@163.com,
	weir@nebusec.ai
Subject: [PATCH net 0/1] ipv6: icmp: set selectors before preferred source lookup
Date: Wed, 23 Dec 2026 20:13:56 +0800
Message-ID: <cover.1797827831.git.zzyy19904204639@163.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Darong Lu <zzyy19904204639@163.com>

Hi Linux kernel maintainers,

We found an issue in net/ipv6/icmp.c. A non-root user can trigger it in user
and network namespaces.

The issue is tracked at:
https://bugtracker.nebusec.ai/f/11886

The upstream discussion is at:
https://lore.kernel.org/all/20260716021049.2124921-1-edumazet@google.com/

Details and a reproducer follow.

---- details below ----

Bug details:

icmp6_send() initializes fl6 with only the ICMPv6 protocol and destination
before calling icmpv6_rt_has_prefsrc(). That helper calls ip6_route_output()
to check whether the preliminary route has a preferred source.

At that point, the reply mark, output interface, UID, flow label, ICMP type,
and ICMP code are not in fl6. The multipath hash is also not pinned to the
incoming skb. For a packet received on a VRF slave, the early lookup therefore
does not enter the VRF routing table and can select a different ECMP sibling
from the later lookup. If that lookup has no preferred source, icmp6_send()
selects a source address from the input device and stores it in fl6.saddr.

The later lookup runs with the complete routing flow. It can select a route
with a different preferred source, but it does not replace the explicit
fl6.saddr. The ICMPv6 error is therefore sent with a source address from the
ingress routing domain instead of the preferred source for the selected route.

The change initializes all routing selectors before the preferred-source
probe and computes the multipath hash from the incoming skb before source
fallback. A flow flag marks the precomputed hash valid even when it is zero,
so fib6_select_path() does not recompute it from saddr=:: during the probe.
The final lookup then uses the same skb hash, including the zero-hash ECMP
bucket. Other callers keep the existing zero-hash recalculation behavior.
Security classification stays at its existing stage, as does socket control
data initialization just before the final route lookup.

Reachability and privilege:

The reproducer runs as a non-root user with CAP_NET_ADMIN in a new user and
network namespace. It creates a VRF, veth pairs, and child
network namespaces, then sends an IPv6 packet with hop limit one so the
VRF router generates an ICMPv6 Time Exceeded reply.

Reproducer:

The trigger uses a hop-limit-one IPv6 packet in the described VRF and network
namespace setup. The executable reproducer is omitted; the collected runtime
log follows.

----BEGIN runtime log----

No KASAN report or kernel panic occurred. The issue affects route selection;
the captured runtime log follows.

Warning: Permanently added '[localhost]:10634' (ED25519) to the list of known hosts.
+ ns1_pid=
+ ns2_pid=
+ trap cleanup EXIT INT TERM
+ sysctl -w net.ipv6.conf.all.forwarding=1
+ ns1_pid=12207
+ unshare -n sh -c sleep 120
+ ns2_pid=12208
+ sleep 1
+ unshare -n sh -c sleep 120
+ ip link add vrf-blue type vrf table 100
+ ip link set vrf-blue up
+ ip link add dum1 type dummy
+ ip link set dum1 master vrf-blue
+ ip link set dum1 up
+ ip -6 addr add 2001:db8:9::1/128 dev dum1
+ ip link add veth0 type veth peer name veth1
+ ip link set veth0 master vrf-blue
+ ip link set veth0 up
+ ip -6 addr add 2001:db8:1::2/64 dev veth0
+ ip link set veth1 netns 12207
+ nsenter -t 12207 -n ip link set lo up
+ nsenter -t 12207 -n ip link set veth1 up
+ nsenter -t 12207 -n ip -6 addr add 2001:db8:1::1/64 dev veth1
+ nsenter -t 12207 -n ip -6 route add default via 2001:db8:1::2 dev veth1
+ ip link add veth2 type veth peer name veth3
+ ip link set veth2 master vrf-blue
+ ip link set veth2 up
+ ip -6 addr add 2001:db8:2::2/64 dev veth2
+ ip link set veth3 netns 12208
+ nsenter -t 12208 -n ip link set lo up
+ nsenter -t 12208 -n ip link set veth3 up
+ nsenter -t 12208 -n ip -6 addr add 2001:db8:2::1/64 dev veth3
+ nsenter -t 12208 -n ip -6 route add default via 2001:db8:2::2 dev veth3
+ ip -6 route add table 100 2001:db8:1::1/128 dev veth0 src 2001:db8:9::1
+ echo === main route probe ===
=== main route probe ===
+ ip -6 route get 2001:db8:1::1
RTNETLINK answers: Network is unreachable
+ true
=== vrf route with preferred source ===
+ echo === vrf route with preferred source ===
+ ip -6 route get vrf vrf-blue 2001:db8:1::1
2001:db8:1::1 from :: dev veth0 table 100 src 2001:db8:9::1 metric 1024 pref medium
+ echo === warm neighbor cache ===
=== warm neighbor cache ===
+ nsenter -t 12207 -n ping -6 -c 1 -W 1 2001:db8:1::2
+ true
+ tcpdump_log=/tmp/icmpv6-vrf-confusion.log
+ rm -f /tmp/icmpv6-vrf-confusion.log
+ tcpdump_pid=12345
+ sleep 1
+ timeout 5 nsenter -t 12207 -n tcpdump -Z root -ni veth1 -c 1 -vv icmp6 and ip6[40] == 3
+ echo === trigger: hop-limit exceeded reply ===
+ === trigger: hop-limit exceeded reply ===
nsenter -t 12207 -n ping -6 -c 2 -W 1 -t 1 2001:db8:2::1
PING 2001:db8:2::1 (2001:db8:2::1) 56 data bytes
From 2001:db8:1::2 icmp_seq=1 Time exceeded: Hop limit
From 2001:db8:1::2 icmp_seq=2 Time exceeded: Hop limit

--- 2001:db8:2::1 ping statistics ---
2 packets transmitted, 0 received, +2 errors, 100% packet loss, time 1002ms

+ true
+ wait 12345
+ echo=== captured ICMPv6 Time Exceeded packet ===
 === captured ICMPv6 Time Exceeded packet ===
+ cat /tmp/icmpv6-vrf-confusion.log
tcpdump: listening on veth1, link-type EN10MB (Ethernet), snapshot length 262144 bytes
09:27:18.716592 IP6 (flowlabel 0x61f5d, hlim 64, next-header ICMPv6 (58) payload length: 112) 2001:db8:1::2 > 2001:db8:1::1: [icmp6 sum ok] ICMP6, time exceeded in-transit for 2001:db8:2::1
1 packet captured
1 packet received by filter
0 packets dropped by kernel
+ cat
Expected route-selected source inside the VRF: 2001:db8:9::1
Observed ICMPv6 error source above:         2001:db8:1::2
+ cleanup
+ [ -n 12207 ]
+ kill 12207
+ [ -n 12208 ]
+ kill 12208
+ [ -n 12207 ]
+ wait 12207
+ true
+ [ -n 12208 ]
+ wait 12208
+ true

-----END runtime log-----

Best regards,
Darong Lu

Darong Lu (1):
  ipv6: icmp: set selectors before preferred source lookup

 include/net/flow.h |  1 +
 net/ipv6/icmp.c    | 33 ++++++++++++++++++---------------
 net/ipv6/route.c   |  8 +++++---
 3 files changed, 24 insertions(+), 18 deletions(-)

-- 
2.53.0
