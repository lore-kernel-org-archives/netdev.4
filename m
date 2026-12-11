Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016885;
	b=O6kcl1iTT8CzvgobJa949bhLGn2cK2T0wQ/EVSuWkERZ54eWjlDG4ijogCR8bBH+Gcxz
	 53aB0R9VOmmp3qH6Lpu+M/dKUD+0O/Z6VCUxF1BJZnvnpwbhxFdXnkxxoWXmzMEB4/SGM
	 yYkntqYq9+b+CiUilDr53r8PQmMNSIPHqYUZ3IOgOci5PZgACM993nKXka56lHAs7duJK
	 10YImM3YaMq14R1Pi43TGCT4SA4v4E8q7f7usEL5fkLuMCCPzZHRiHUrH7oXdexJBPv6J
	 LUmUKBSCCaNRnV8ntvXNx/D7d+ty13fDx6Gl9Gsv9R80N/QbijZqGbN+QItvzVH1XPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016885;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LCi80ksLAqGRE5W5H8HOk1WIPY47uHUWaRUraMSqFFQ=;
	b=Az53KxSbpytL/uLLTSXAU1jXBpqdKK3P3UcxcTiwvr41gGThKgGlsGODI/wSCvFE5/+9
	 DlUOJsUT5eUNvFWuVFvsLy5IvjxHL8DJ7VbgD/godPWsL5lMQQVIUJHYz1Mcq9h6TXf8Z
	 Iri4ESv0zCxVqL+6jpI6KDWeIP+hzx8BTOoqDL+zdY9QF1Ftlykl64raeXVGyxb4sGS2o
	 dkvz34lBkSwIOy0TMb5xUPAmTNm/fVU/RgpCASv/QeIrDGEtisEQHBodLwy75G2qYbvTG
	 JKbLXu/Alt5NdYrjsyiKkfH1y5472OcCEmus4N68WmNt7GMRPraz0z3qN2kgyl4KFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=R0JcVhwK;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB21606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=R0JcVhwK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797016877;
  bh=LCi80ksLAqGRE5W5H8HOk1WIPY47uHUWaRUraMSqFFQ=;
  h=From:To:Cc:Subject:Date;
  b=R0JcVhwKfB9gE/KfchuBEcLpVarKYcABdq1WgOijPgUYCXWeFuZfvctSLa7dC84Y5
  pG+qncHQ28lsIYX6KJWAe51yTQgLfnw4i6Jii7QJfEdQZeoL7VkBzjWaNyBkYDRzx5
  ap1XHmm+IWT+LFkCy4ZB1SFKwJlXBd7wDFAY7rjdeuSdqMAAP95Nd/kdNFBQdqitJy
  9sM+NUqEsrUU5+eARIkSzsVdxHB/gBAIzv3zyHgt43l87JgsM1wMSKOrbH4JR/ipMJ
  bOwonZ/Tzc8/TXZcM+L5eqz4OD2l/QnCxAAFlrh6zUaJl//oHnsz4v/ZjBhnJ17rzw
  dOUInVtgQqqfw==
From: Eric Hagberg <ehagberg@janestreet.com>
To: "David S. Miller" <davem@davemloft.net>,
 	Eric Dumazet <edumazet@kernel.org>,
 	Jakub Kicinski <kuba@kernel.org>,
 	Paolo Abeni <pabeni@redhat.com>,
 	Willem de Bruijn <willemb@google.com>,
 	David Ahern <dsahern@kernel.org>,
 	Ido Schimmel <idosch@nvidia.com>
Cc: Simon Horman <horms@kernel.org>,
 	netdev@vger.kernel.org,
 	linux-kernel@vger.kernel.org,
 	stable@vger.kernel.org,
 	James Hageman <jhageman@janestreet.com>,
 	Eric Hagberg <ehagberg@janestreet.com>
Subject: [PATCH net 0/2] igmp, mld: do not send empty MODE_IS_INCLUDE records
Date: Fri, 11 Dec 2026 14:21:01 -0500
Message-ID: <20261211192103.207547-1-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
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

Linux can answer a Group-and-Source-Specific Query with a
MODE_IS_INCLUDE record that has no sources. RFC 3376 section 5.2 and
RFC 3810 section 6.3 say that no response is sent in that case.

It happens when a socket drops the queried source while the response
is pending. The other sources of the group are not marked for the
response, so add_grec() finds nothing to report, but it still emits the
record header.

A querier that follows the RFCs ignores such a record. Some snooping
switches do not. We found the IGMP case on a network where several
hosts drop the same source of an SSM group within about a second of
each other. After the empty record the switch (Arista EOS 4.35.4M)
stopped forwarding the other sources of the group to the host until
the next General Query. The MLD code has the same logic. I found that
by reading it, and it has not been seen on a real network.

Patch 1 fixes IGMPv3 and patch 2 fixes MLDv2.

Testing:

 - Patch 1 on 6.12.117, on hosts behind that switch: 0 of 76 staggered
   leaves lost traffic on two patched hosts, against 8 of 38 on an
   unpatched host that ran next to them.

 - Both patches on 7.3.7 (UML), with a veth pair and a Python script
   that plays the querier with raw sockets. It sends Q(G, {S2}), drops
   (S2, G) on the host while the response is pending, and then sends a
   General Query. Without the patches the host answers the first query
   with IS_IN(G, {}), for IGMPv3 and for MLDv2. With them it sends
   nothing, and it answers the General Query with IS_IN(G, {S1}).

The script needs only python3 and iproute2. I can send it as a selftest
for net-next if that is useful.

Disclosure: the patches, the changelogs and the test script were
written with an AI coding assistant, which also made the 7.3.7 UML
runs. James Hageman ran the 6.12.117 test on real hardware. I have
reviewed the code and the changelogs.

Eric Hagberg (2):
  ipv4: igmp: do not send empty MODE_IS_INCLUDE records
  ipv6: mcast: do not send empty MODE_IS_INCLUDE records

 net/ipv4/igmp.c  | 3 ++-
 net/ipv6/mcast.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

-- 
2.43.7

