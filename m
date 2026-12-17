Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529627;
	b=QZ/BY1Qa6/Mfi1lHAFBXZe7+ZAreX7LFAcDcfElO3CJJuo2xD9TSnlQpOYDp5PzYAYIZ
	 SyEu2NKOX3iKxTkBExcxoqr5cp7G8r1NZT3qm7ijPdDAHjPJM7mXxAspXIRyIoy770/D5
	 JRl+TgmFp+87FHHc9DJsUMu34CR316S1lTi9EgtGrawMy6LFk1FuL8YdbcONs+P5fF5hb
	 SZlQlgAY+cL90F4hbDUOXAIA+O8ABLVDGoBecH2PfpOrNqI+rnI/tBiEW548AS9JEninE
	 Y0+D490PHa2z/5yN/CmYewXBCYK7CnhKahoOekJbYhMPnyEoiXZtit0tCa4D0Vr3ktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jxV5nt9+Lj/VXmpVs8nTnf6s9gDwKEfsO3xXH0/7ZGM=;
	b=G6S4mYJ9Qr18tlkcY5LsyxC0QuvFtLCgANI52Csi2xpQn7vIMBXUVx+kOQR0acCNxi03
	 gj/PFI2mJe1lUsmdxTen+C1l1ZMUyQSYMLHyiWuxH0oDJGs0TZajEf1CUFFJGTBqFxT8j
	 1hPExL2xaQHB+Cljk72MdWSwSNcvydtfbCEJCFfxefswh4l8BSVjFqxnx4Bhd7MVCGlx5
	 45ggzvnrzzBTU/N8Z8e8PsAo5qy8ux7x/SOkAEEEsOH46O6xpQ0YdLJtxbahKN1Juw9SN
	 DKipbH9S9NGRRJwTNd8AlnFfVv3QidF1d/fhHqdenOM8CubNsp4bweKKhGKzic/VBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USyUaMMG;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85789606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85789606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USyUaMMG
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so3887055ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529627; x=1798134427; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxV5nt9+Lj/VXmpVs8nTnf6s9gDwKEfsO3xXH0/7ZGM=;
        b=USyUaMMGEvPI40ii2m9GLrjQp3Prrpo1zuQf+/kicpy0X+WLT5t1UyKTJAXuEoh65/
         v3Ba3s8Y8ASF7cg9A04nnQ/2QmyMiI1P0jbTPnx0a3eVq2B5TdrhHSn4yvqZQS/lvOJx
         yEE6U8hqLASPPSwjhcNitXFdYHa2FTSvvojK41UiHMnlASfLFRxYBoUF/Py6WiMN7cjE
         y9ejuv8vhUaIJnx6KGwyAQUsfNniil4fiaywIX6fj+QD9LZQ44wNO+P9KibiUHK9W1eZ
         F7rAfdS/GsblWTsrFdDLo+4crz+4EOxkWDn8o/nSVuVyo5jpK0MqyIaYJxo93kfZPmoA
         ZwxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529627; x=1798134427;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxV5nt9+Lj/VXmpVs8nTnf6s9gDwKEfsO3xXH0/7ZGM=;
        b=qCMKTAhQycoRQDZs5PVF+c6jwD8VZEwBrfJZPQOqQB23rvdtuRLweCTuWMGduvQOuI
         N5lObWC72LKLqyEcAdOBNEE1br/hzHTNJ/ycYuFPhRWT8Ei8VLfTuSs1EKCL1nKQDXbc
         5b+DhAmpGxM25P2ErOf8ejsBd+KVkdhupP3/YQTXe4uiwokJdfJU+t9EYsmIBllWZYPR
         l+qtUZ2tv8xyWLEn6hhdLoeXxaiZYkCWEbXQtS2GLgvvjZSt4412z37t99C+AWx70U22
         SKRSD3qH8oFjd7w63GszfyFe26ANPtsLmIUdaV2TxzeKjkTsBS20wpt56ngW3tO1E3z2
         0P5A==
X-Gm-Message-State: AB4q+uE4FupLa9QPwAFRUd3TjEtC5bqkd241F67szWXjSNHq5kZDvWza
	+IqsulcTYd6V7aMoEgcgQ2SUw9hkes/NDuKzzBNHD88/yepPhTBZ75muk1w3zJTIeVw=
X-Gm-Gg: AZFdTZfXp1OMeh+Xz6fgvkiGLoAFHh/GF36fiTvqQ95B47zHeKZy9jFQVgDzfcL8KJk
	2PpjA2pxuid2r6PrU/BU3wMDhUpgEktzV3ENSuwVYl36Wc3dUPMOpPp5bdzB9IX6XvVJtr8auxq
	+m+vkPp6dhLtlJubcoXkJbHfj7+E3TkU/pWimexT33oq+mHgJutyS6eHC/A27junfv5EKP28Y1h
	CTqsbIOCvP0Bf4vgk6s7zPnlXaG4rQzFnQt0wa1uErGIV8DOB1K3U4yA+s+ei9l72Gqg+1d8dDP
	82Pum+nt8OVWeW8osvX9fR378dN2/5rAr6obipIU1WDS1pmPgYES6PxYC1VLp6/EId7Ff1ICb2J
	8IgkIhqp0lYrwEwHMOwNkKzWt09z8KsolZ/erS5jKEtPNwqhUyXTU2pFbS217NVdUSvp/MyEumc
	DZTGn5y+CKOXpM1cHsYNAsLBRKOhoZdyR/cjjMqzA5QRe0gP/LFefopPuBiHHRoc+QtcCF/dJGs
	B+dIt2vPLVmhmG61Xrq42QgTy8xpZ2s0HN+FCH1sPStUQxGyYKsoTyxahhrtn1HKYM7yTVnsxt/
	P0CbESzrR40V+TTWHnSWbeXjJykzByJFx8FKdqXjc+suHsNzHHE9WnUAxg==
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr24849405ad.44.1797529626697;
        Thu, 17 Dec 2026 09:47:06 -0800 (PST)
Received: from [169.254.153.211] ([131.143.181.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm80507435ad.69.2026.12.17.09.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:47:06 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, weiwan@google.com, kafai@fb.com, kuniyu@google.com,
 hangbin.liu@linux.dev
Date: Thu, 17 Dec 2026 14:09:16 +0000
Subject: [PATCH net v4 2/4] ipv4: route: protect confirm_neigh device access
Message-ID: <20261217174653.2155100-3-n0ps1edzz@gmail.com>
In-Reply-To: <20261217174653.2155100-1-n0ps1edzz@gmail.com>
References: <20261217174653.2155100-1-n0ps1edzz@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

ipv4_confirm_neigh() loads dst->dev without RCU protection.  Route
teardown can replace it, drop its reference, and free the device before
the neighbour lookup dereferences it.

Load the device with dst_dev_rcu() and hold RCU through confirmation.

A source audit found the unprotected load.  The baseline was instrumented
with this test-only diff:

  --- a/net/ipv4/route.c
  +++ b/net/ipv4/route.c
  @@ -67,6 +67,7 @@
   #include <linux/socket.h>
   #include <linux/errno.h>
  +#include <linux/delay.h>
   #include <linux/in.h>
  @@ -444,6 +445,9 @@ static void ipv4_confirm_neigh(...)
   	struct net_device *dev =3D dst_dev(dst);
   	const __be32 *pkey =3D daddr;

  +	pr_info("NET_DST_KASAN_WINDOW ipv4\n");
  +	mdelay(2000);
  +
   	if (rt->rt_gw_family =3D=3D AF_INET) {

The fixed tree used the same include and placed the same delay directly
after the protected load:

  	rcu_read_lock();
  	dev =3D dst_dev_rcu(dst);
  +	pr_info("NET_DST_KASAN_WINDOW ipv4\n");
  +	mdelay(2000);

While UDP MSG_CONFIRM | MSG_PROBE raced with device deletion, the
instrumented baseline reported:

  BUG: KASAN: slab-use-after-free in ipv4_confirm_neigh+0x5ef/0x82b
  Read of size 8 by task net-confirm-pro/105
  Call Trace:
   ipv4_confirm_neigh+0x5ef/0x82b
   udp_sendmsg+0x10e2/0x1e50
   __sys_sendto+0x332/0x3a0
   __x64_sys_sendto+0xdf/0x1f0

  Allocated by task 100:
   __kvmalloc_node_noprof+0x19a/0x570
   alloc_netdev_mqs+0x78/0x11a0
   rtnl_create_link+0xb07/0xf20
   rtnl_newlink+0x127b/0x2230

  Freed by task 109:
   kfree+0x162/0x410
   device_release+0xca/0x250
   kobject_put+0x152/0x2f0
   netdev_run_todo+0x678/0x1000
   rtnl_dellink+0x352/0xab0

The fixed tree did not report the use-after-free with the same
instrumentation.  The instrumentation is not included in this patch.

Fixes: 95c47f9cf5e0 ("ipv4: call dst_dev_put() properly")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/netdev/20261123133000.2.n0ps1edzz@gmail.com/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv4/route.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index cd69242afab..5ceea01f27b 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -441,19 +441,25 @@ static struct neighbour *ipv4_dst_neigh_lookup(const st=
ruct dst_entry *dst,
 static void ipv4_confirm_neigh(const struct dst_entry *dst, const void *dadd=
r)
 {
 	const struct rtable *rt =3D container_of(dst, struct rtable, dst);
-	struct net_device *dev =3D dst_dev(dst);
+	struct net_device *dev;
 	const __be32 *pkey =3D daddr;
=20
+	rcu_read_lock();
+	dev =3D dst_dev_rcu(dst);
+
 	if (rt->rt_gw_family =3D=3D AF_INET) {
 		pkey =3D (const __be32 *)&rt->rt_gw4;
 	} else if (IS_ENABLED(CONFIG_IPV6) && rt->rt_gw_family =3D=3D AF_INET6) {
-		return __ipv6_confirm_neigh(dev, &rt->rt_gw6);
+		__ipv6_confirm_neigh(dev, &rt->rt_gw6);
+		goto out;
 	} else if (!daddr ||
 		 (rt->rt_flags &
 		  (RTCF_MULTICAST | RTCF_BROADCAST | RTCF_LOCAL))) {
-		return;
+		goto out;
 	}
 	__ipv4_confirm_neigh(dev, *(__force u32 *)pkey);
+out:
+	rcu_read_unlock();
 }
=20
 /* Hash tables of size 2048..262144 depending on RAM size.
--=20
2.56.1

