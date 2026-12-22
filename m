Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903967;
	b=Xyghr/hNBUcs2rrsq47IcLvcOSZLdERZMbeGXd7FmQx56UNfcISOXnTdaCc+JrU8nqL9
	 QiD6L6x9uoAJF6ghq+Gfk1+8pg48TkTeeKnd5YwqAaPobl5epFZAjtGtUtq2QrruC0d8O
	 sI0CNvLWZjdBj4JpazC6v5TUScDChoLercvyLbAG2qOph65IeCa+UiAEkqYjw31Wz6PYN
	 OyOZTb05eedFuab/LUtjQoOrUZiK7hpXhDGuUzKBhqWeamcl+ga75tLtxaoYXcCzNFocI
	 F5nTX0Hz+EUJlRECbn7gcjvrmwqJ0Am8qnaaqMfE7XW8C5rB+Qbuss1S/XkC/VnTSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903967;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KZX9L0jo1UdhW3N28FJgBquTvHen++3GA0xZ0XX9yU0=;
	b=U4grmk7jeqVyC+NGLGY0X6pMRj6GtzxuW2spWbYqwXjIa5g8ZAQa5iceG0hTLeLcMGxB
	 T7aCwxxVJkPpvy8aX07HqOCdhqbq3cu52P4S7ewGuMfcUQcydGbgpXmrr9pm42Dea+Kgz
	 18Ei9nBctN15PLzatrTU40wvReKToZSo3GYTk0UyJglvdkWu79awiYqhBGhnuyNibeRnk
	 0Ab3WbuQstwwK5KCCN1cHa1+sQdjmlBqrcRTxHU+DP8bJlClcoW9PJhYrqAz9BQ4/h1XJ
	 j31rahx99fkwiw9EcXHKHO4BTyyoNyK/1FVLsfaw8hBHnEwNMckTCpqomg7nUrEnXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=U+881r1h;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AE1606A33F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AE1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=U+881r1h
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KZX9L0jo1UdhW3N28FJgBquTvHen++3GA0xZ0XX9yU0=;
	b=U+881r1h8rGiBXIMd92dRivNlZaf3S3C5g5WISQf7NfXHYp7mG0uyqnmvj2Ailt9DqQTxpAAR
	jPvJd7ypKLD7Mf0uC+04DLPazDD8nJAarQ5C0B8L6KPAIgz6ptdRble9lCYrvQBKV6b0R/qFPSf
	59vYmtXncHWQXcII2U/e9BQ=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtdGS6HDVz1T4KD;
	Tue, 22 Dec 2026 09:44:32 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id D710B40561;
	Tue, 22 Dec 2026 09:46:00 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:46:00 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <shuah@kernel.org>,
	<tom@herbertland.com>
CC: <netdev@vger.kernel.org>, <kuniyu@google.com>
Subject: [PATCH net v2 0/6] tunnels: apply encap after changelink validation
Date: Tue, 22 Dec 2026 10:10:11 +0800
Message-ID: <20261222021017.2722096-1-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

This series fixes the tunnel changelink paths so that the requested
FOU/GUE encapsulation is validated before it is applied to the live
device.

Several tunnel drivers installed the new encapsulation before validating
the remaining changelink parameters (collect_md, tunnel flags, tunnel
conflicts, unregistering device).  If a later check failed, the live
tunnel kept the new encap/encap_hlen/hlen while the MTU, headroom and
flow template still described the old encapsulation.  In addition,
ip6_tnl_encap_setup() cleared the live encap before checking whether the
requested encapsulation type was valid, and did so with a memset() that
could transiently reset the encap for lockless readers.

Patch 1 fixes ip6_tunnel: ip6_tnl_encap_setup() validates the requested
encapsulation before touching the tunnel state, drops the memset() and
uses WRITE_ONCE(), matching IPv4's ip_tunnel_encap_setup().  It also moves
the ip6_tnl_encap_setup() call in ip6_tnl_changelink() after the
collect_md and tunnel lookup checks.

Patches 2-5 apply the same ordering fix to the other tunnel drivers:
ip_tunnel/ipip, sit, ip_gre/erspan and ip6_gre/ip6erspan, so that every
failure path leaves the encapsulation unchanged.

Patch 6 adds a kselftest that exercises the invalid encap type,
collect_md, point-to-point and tunnel conflict failure paths for ip6tnl,
ipip, sit, gre, gretap, erspan, ip6gre and ip6gretap, and verifies that
the encapsulation and MTU of the live tunnel are unchanged.

The issue was found during code review of the IPv6 encap setup path
while comparing it with the IPv4 implementation; It is not theoretical:
on an unpatched kernel a failed changelink returns -EINVAL but
ip6_tnl_encap_setup() has already cleared the live tunnel's encapsulation,
and FOU-encapsulated traffic is then 100% dropped in a VM test.  There is
no WARN, oops or stack trace; the state corruption is silent.  With these
patches the same request still fails with -EINVAL, but the encapsulation
is left unchanged.

Tested with the new selftest on a kernel with FOU and the tunnel drivers
enabled.

v1: https://patchwork.kernel.org/project/netdevbpf/patch/20261211092354.657467-1-yuehaibing@huawei.com

Changes in v2:
- Rework the single ip6_tunnel patch into a 6-patch series covering
  ip6_tunnel, ip_tunnel/ipip, sit, ip_gre/erspan and ip6_gre/ip6erspan,
  plus a selftest.
- ip6_tunnel: drop the unsafe memset() in ip6_tnl_encap_setup() instead
  of moving it, and move the encap update in ip6_tnl_changelink() after
  the collect_md and tunnel lookup/conflict checks.
- ip6_gre: move the encap update in ip6gre_changelink_common() after the
  tunnel find and unregistering checks.
- ip_tunnel/ipip, sit and ip_gre/erspan: apply the same ordering fix so
  a failed changelink leaves the live tunnel unchanged.
- selftests: add a regression test for the failed changelink paths.

Yue Haibing (6):
  ip6_tunnel: apply encap after validating changelink
  ip_tunnel: apply encap after validating changelink
  sit: apply encap after validating changelink
  ip_gre: apply encap after validating changelink
  ip6_gre: apply encap after validating changelink
  selftests: net: test failed encap changelink does not alter state

 include/net/ip_tunnels.h                    |   3 +
 net/ipv4/ip_gre.c                           |  28 ++-
 net/ipv4/ip_tunnel.c                        |  27 ++-
 net/ipv4/ipip.c                             |  12 +-
 net/ipv6/ip6_gre.c                          |  19 +-
 net/ipv6/ip6_tunnel.c                       |  28 +--
 net/ipv6/sit.c                              |  24 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/tunnel_encap.c  | 254 ++++++++++++++++++++
 tools/testing/selftests/net/tunnel_encap.sh | 204 ++++++++++++++++
 11 files changed, 559 insertions(+), 43 deletions(-)
 create mode 100644 tools/testing/selftests/net/tunnel_encap.c
 create mode 100755 tools/testing/selftests/net/tunnel_encap.sh

-- 
2.43.0
