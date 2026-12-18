Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587554;
	b=HsPSq3Cb/7LNnCYyHX50j70tT1FeNs/AXoIGHY0dE71bbXzJPGXWMKNPC1TdptdzEe6F
	 9Y3ySmA65naa11TnsbXnJmTcIz1OfqAo6wgqD9Fr0zePcjl18L0LbnEUxjhfCuAXhEfor
	 z9ISEA7wmdzn1u/b3LQRoL01Dr3XusDu1YV/GQOyHtQqlx0voUl+zhQjVaiNunVZAhy1O
	 G3D0VyaquxD4zEb96tqrcGj0FfyQj9oOCVMj1oC3+MhJ2pRmJkIS54IT1BX0+gn/LUn/9
	 McKBw/TxgSUe112xjHq104/+B24FaDrrXT/TEpn0UzlrNOOmfLEs0gYLZSCpwT29mvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IsvBG5yT50Wrpgu8T4DxAVPwACShEHzScJ2CRN05swg=;
	b=SjLX4F4gRFE+pxaAGmVcyvEBFiO/PqxTsOF3xIZM9IjHdX5IwVR/Xc3Wpy+2AKwh0kbN
	 iAzUqadJIBuxWNkdKSs/AtwPd+FPtWrclgpwH7muLQ/Qd678v6lEq0zXZua7gDo9GuF2q
	 U1WCl19ILInKGMKYWu028MVnwToo0SLKrcQKi2alwa5LqNSGt2vdF1dxzh9LXH3CmGGiZ
	 r6EAJSNuXFrHdCRecn0rYKvHHnGCVzvBqLI21AduTdz28z49SX5UH7j7LbkSdU9uca3iB
	 1ONYYvi/eU/8STEHFA6edo8K5MDpxaoGRj0yrqDM7LvDHobiLk+KwI7+yJ/FRsUud4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZD9LTvGG;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93E4606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZD9LTvGG
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559930c761so249119066b.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797587552; x=1798192352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsvBG5yT50Wrpgu8T4DxAVPwACShEHzScJ2CRN05swg=;
        b=ZD9LTvGGpWF/CjoAlTZ2SB1QobHFDTGpMekHgLpHNUw2VcRVt9dYC523YE26PX9qx0
         bzJ3QMHByUPcWShkZ1V6wlYTE5dSZvgCzGayW7QOCG/ePkNJxjFka7vFF6RAxrAi7lcH
         7jNfjIlfRCUXUOUNprNups0isPE9u062Yy2JMtLkQ9XTlSvdpUmpgID34Kbv6wUmIpiR
         Ptrmq25xc8rKcxjAJrOGn0MBzTZaadOxGK2//zf+RVaMDU5lrd4V3pn56QJ5uqxTwm6h
         6Hnr0ARkbhjDfKnFWxqGiGiOk99eGkv3TeZyWhtdn8fKLvlCZwlz8B5QDUWIoOsBs8Lu
         KQ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587552; x=1798192352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsvBG5yT50Wrpgu8T4DxAVPwACShEHzScJ2CRN05swg=;
        b=TvccVKnD0g4YYHxYYh4zDFWC+kv3ChUm/YJolEQNAi8TSfkZdY9ydDchLGuO/kim8U
         G+I5tIP0oC2f7t7x2MDSjNSoGneCJuORbYMMdY+TWqsrhCKGg7Zuj7U5c+hnLwRhDVD+
         oNBmxwKoAIUVENewwMHgFgdMMRKDaDgRu6+SPLjjkkSUB2zJlc05JImOWHd7TvKDXG9Y
         1jt/1lX5zAVZzVjq3P85STCdQIYtlwxPz5CX9Bfkum6hDA7/0uVpdb2C8xok9CDmf0bq
         FcCiMpeEHTRN+BY5A8+a/ERvISVmu2BJOPj+i994Qq5zYkVfEDgdK/5aPLlVW0o+6ERd
         OLxg==
X-Gm-Message-State: AB4q+uHsU8W2XNhGGsfp7QEIshPzixMaJH4QGM/w/SfDH0FWFbWHpz8c
	cyx59EAHhXNxsreJ+e0eIYPJxcYHxiuzuOEUP39/8UMHrC8jlK1ekXLjSsd5RCUrWTffeaxcFJf
	6CRw6bQRF
X-Gm-Gg: AZFdTZfIOwNj0crm7llaEPapgz8ZIwgoLdiQO1ALM0+bgtvSRRDeNNRd6mXzIa7Q7Rc
	KbxAfxlJTN+B0iAttLewMJaonL4LMwmDoXFoO2zevPQQiKoLEW78DT9J5By3MI4R2hbSb97b02e
	D0ARKy8pIgqgZI/R3e37j0AKYnBJruGa7ksVlbYeGDiTrgAGwinKV6nluRMdncUmvrVdJi6qRx6
	r+jaMGUkQsFCtwHvM1hXyD7y/KSQLFmfB1o/C1oOUOEgcYK792UcddYiTfkOF1dDKPunz3ZAqm4
	V7oYXTCUOMtRgVBpQdZOgfEO0ljWBHJdRdVCmD9kSVfXeKg8cluZVwd20n1n0Ek3ngwxQBKvVRo
	I6u0ol9ei7OCC4JWJkJlSTWZ3DEqAMPuDoXceafg1wjEglr+i6n15e9HHTj2VhytN6HbXopvBuP
	5v6pLK+1TBSX6bAoE5pKSrp5S+Z3XtTiTlY7Sp8VNuwxf2l0aIyEfqZJ25g2RZJsquRgddRAr0L
	V5OhcFiDSJddfAs3A7vf7GxIPzACCHulUjvhIiuOq1PXjWd/O0Tg8OKFHUX+Rmk8vgsHUqQQDB0
	YV9/jAGfeHnAtUUnn4LoGYGIJccVHqKqEAEJuWZfrw2C/vl9e3+V9LiNXvoZzKHj8uWa2c6hKM/
	pHit55lU92aUQxetqlbJVxnuKAIiv5Xj24v3GBgSY3H0/wb9VT7Ic7ghPQzYO6Dqo/Wa/HX00LF
	qqf+/i4QMlUc5/MuCVNgSZghPwHoHEupRxeV13veNn+O8aXXmouUKTHcDNPYqRmT2N5wOiSPZ1X
	ocH6oVavRxzRx6Gm7mltxYzIU+qnj7f1tKKeYKOGmfOAZ0sl3hOGUX+hZV5fqCwB3XE8wC5hNQO
	yZreXWyn20SC4hLvmq3gRrNHF/3AR2cnNh0FOrpoY3NS4vvEZXvAsYivnc/BeffT
X-Received: by 2002:a17:907:a287:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c56a3582f07mr321787166b.16.1797587552075;
        Fri, 18 Dec 2026 01:52:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm253226466b.6.2026.12.18.01.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:52:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	kuniyu@google.com,
	sdf.kernel@gmail.com
Subject: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the MTU after segmentation
Date: Fri, 18 Dec 2026 10:52:32 +0100
Message-ID: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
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

ipmr_prepare_xmit() drops a packet with DF set when skb->len exceeds the
route MTU, without checking whether it is a GSO packet. A UDP multicast
stream received with fraglist GRO or UDP GRO forwarding enabled is
aggregated into GSO packets, and every aggregate is dropped with
FragFails, while ip_forward() lets the same packets pass by checking
skb_gso_validate_network_len(). Do the same for multicast routing. ip6mr
has no such check and leaves GSO packets to ip6_output().

Leave tunnel vifs (VIFF_TUNNEL) as they are: ip_encap() pushes the outer
IPv4 header without setting up GSO state for it, so a GSO packet would not
be segmented correctly after encapsulation. DF GSO packets larger than
the MTU keep being dropped on them, as before.

On an IPQ8074 router with fraglist GRO on, a 10 Mbit/s stream of
1316-byte DF datagrams routed by igmpproxy loses 14.5 to 15.5% (n=3)
and 0% with this change.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v8:
- Target net-next and drop the Fixes: tag (Ido Schimmel).
- Drop v7 patch 1 ("ipmr: set up GSO state for tunnel vifs") and do not
  apply the GSO exception to tunnel vifs, which keep today's behaviour
  (Ido Schimmel). The hosted Sashiko finding on v7 patch 1 (segmenting a
  cloned skb before skb_cow()) goes with it.
- Drop the Reviewed-by tags of Simon Horman and Eric Dumazet: the check
  changed.
- Rebase onto net-next, which now has "net: gso: segment length of
  encapsulated GSO packets" (merge 0c1ccbf272cd).
- Review: https://lore.kernel.org/netdev/20261201200302.GA2365323@shredder/
- v7: https://lore.kernel.org/netdev/cover.1795882892.git.julius@bairaktaris.de/

For encapsulated GSO packets, such as a VXLAN multicast stream
aggregated by GRO, this relies on skb_gso_validate_network_len()
returning the real segment length, which that series made true; without
it, the check passes such aggregates whose segments exceed the MTU.

Tested in QEMU (KVM) on net-next (d3b2e59b37b1), 3 runs each: an MFC
entry to a plain and a tunnel vif, 4000 1316-byte datagrams per arm from
UDP_SEGMENT, fraglist GRO and UDP GRO forwarding, DF set and clear,
software and device segmentation. net-next delivers none of the 6 DF
arms on the plain vif; with this patch all 12 arms deliver all 4000
there, and the tunnel vif receives the same as on net-next in every
arm. VXLAN aggregates of TCP and UDP flows, forwarded unicast and
through an MFC entry over a 1400-byte route: net-next passes 24 of 34
cases and drops the 10 multicast cases whose segments fit; all 34 pass
with this patch. The forwarding/ipmr selftest passes the same 20 of 22
cases as on net-next.

I used Claude (Anthropic) to help write these patches.

 net/ipv4/ipmr.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 9acbf922c4b51..4a4419a472b71 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1940,6 +1940,7 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 	struct rtable *rt;
 	struct flowi4 fl4;
 	int    encap = 0;
+	unsigned int mtu;
 
 	vif_dev = vif_dev_read(vif);
 	if (!vif_dev)
@@ -1972,7 +1973,10 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 			return -1;
 	}
 
-	if (skb->len+encap > dst4_mtu(&rt->dst) && (ntohs(iph->frag_off) & IP_DF)) {
+	mtu = dst4_mtu(&rt->dst);
+	if (skb->len + encap > mtu && (ntohs(iph->frag_off) & IP_DF) &&
+	    (encap || !skb_is_gso(skb) ||
+	     !skb_gso_validate_network_len(skb, mtu))) {
 		/* Do not fragment multicasts. Alas, IPv4 does not
 		 * allow to send ICMP, so that packets will disappear
 		 * to blackhole.

base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

