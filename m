Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594763;
	b=Q+oEFqQLqaIzovqQXJ/tggVgLAH8yPU1uYrmPzfyMiYZ+rdcbV/5gsKect6hEoFqDwZQ
	 Oc+QpF3N5n9Yn8tw94sesyvW8nuY+eSPv2trFwLm2ZnjNtWTWfgSUjlp8bZFF/Bx1VaYw
	 oiuvYQVto+z2I+seA7gJEYG1yYX9xF/sRWNp7qgNG6DThF8sqfPNLdloRRgjE/jXuxTrb
	 iC01trcUjl/WpkbdX/0gkSxLkxlce4G5P9GHjOvs/2GFN9AAd4vBeBwfvXhq6gTy+DNTI
	 lTTyJcojPTZbg3v10AUYcOSrIeu8oOnR2ea5cWuYnd86EqdUIBMm4d3j4BsmisWKZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594763;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NmJlfJyGFOf2T8CvCWbJooYClMoP6tP7w8xMDTvOMaI=;
	b=I7QxitpcZoJKopUC5pZ6Tj3j2s+BFyq40S7pig7bwbLkOzihmAIu2OmDdRwEt6mOy04a
	 hFFxFPhMc6nTTQGij6aLA/fDWo5RlVAZ5cl1Xbi5cF5q1dZC+FuVGFPqzTYR64rXlBkZ8
	 nX65SYld8idtzPqv9xb9mlbFw+1v/HiMxN3Zrf+Idg8G/Ya3qbP6J7KM0UFwtKpXAAv91
	 yCKIbIZIfb2cK5Vi+ha44DfqlXBITzlJu43jNkPfwLdPWjg8idsdL9hFDchxOjaO0h/HV
	 LQ5qVC3johy2YWgVGqi1XN0rK5FxK5MCL6tI6szXIx9uaiW0his9gtuwpdmDhp1XI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oPD4xTBM;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425A6606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oPD4xTBM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797594758; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=NmJlfJyGFOf2T8CvCWbJooYClMoP6tP7w8xMDTvOMaI=;
	b=oPD4xTBM19exYGtLT0ZE/IxcnxhRM+UAD4bJWyEaI1EkHVM+NmVSyK6wNdrVaAELNhxtotkILKjJ5LwmcFNekUJCLo9rko+rOX72B0uliUF+utaT96rhqDuMAtz2c59CEwNMfFuU5BNY0cEavUeVab8F6uCbqdYF4dPDb4bXX1Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHeUKUc_1797594757;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XHeUKUc_1797594757 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 19:52:38 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Dust Li <dust.li@linux.alibaba.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] vxlan: fix NULL vn6_sock dereference in igmp join/leave
Date: Fri, 18 Dec 2026 19:52:25 +0800
Message-ID: <20261218115225.320275-1-dust.li@linux.alibaba.com>
X-Mailer: git-send-email 2.53.0.apsara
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

When the kernel is booted with ipv6.disable=1, AF_INET6 socket creation
fails with -EAFNOSUPPORT. Since commit d074bf960044 ("vxlan: correctly
handle ipv6.disable module parameter"), vxlan_sock_add() tolerates this
error for collect-metadata devices and falls back to an IPv4-only
socket, leaving vxlan->vn6_sock NULL.

Such a device can still be configured with an IPv6 multicast group, and
vni-filtering devices can have IPv6 remotes per VNI. Bringing the device
up then dereferences the NULL vn6_sock in vxlan_igmp_join():

  # ip link add veth0 type veth peer name veth1
  # ip link set veth0 up
  # ip link add vxlan0 type vxlan external local 2002:fee1::1 \
	group ff07::1 dev veth0 dstport 4789
  # ip link set vxlan0 up

  BUG: kernel NULL pointer dereference, address: 0000000000000010
  RIP: 0010:vxlan_igmp_join+0x41/0xe0
  Call Trace:
   <TASK>
   vxlan_multicast_join+0x72/0x200
   vxlan_open+0x9d/0x100
   __dev_open+0x117/0x220
   __dev_change_flags+0x182/0x1d0
   netif_change_flags+0x20/0x60
   do_setlink.constprop.0+0x314/0x1280
   rtnl_newlink+0x89c/0xc90
   ...

vxlan_igmp_leave() has the same problem. The transmit path already
handles a NULL vn6_sock gracefully; make the multicast join/leave paths
do the same: fail the join with -EAFNOSUPPORT so that bringing the
device up (or adding a VNI with an IPv6 remote to a running device)
fails cleanly, and treat leave as a no-op since no group could have
been joined without an IPv6 socket.

This is triggered by the test_vxlan_vnifiltering.sh selftest when run on
a kernel booted with ipv6.disable=1.

Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
Signed-off-by: Dust Li <dust.li@linux.alibaba.com>
---
 drivers/net/vxlan/vxlan_multicast.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
index a5ef6f66f00d..79f8431a1aeb 100644
--- a/drivers/net/vxlan/vxlan_multicast.c
+++ b/drivers/net/vxlan/vxlan_multicast.c
@@ -38,6 +38,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 	} else {
 		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
 
+		if (!sock6)
+			return -EAFNOSUPPORT;
+
 		sk = sock6->sk;
 		lock_sock(sk);
 		ret = ipv6_sock_mc_join(sk, ifindex, &ip->sin6.sin6_addr);
@@ -72,6 +75,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 	} else {
 		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
 
+		if (!sock6)
+			return 0;
+
 		sk = sock6->sk;
 		lock_sock(sk);
 		ret = ipv6_sock_mc_drop(sk, ifindex, &ip->sin6.sin6_addr);
-- 
2.53.0.apsara

