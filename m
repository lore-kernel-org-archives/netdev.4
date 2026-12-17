Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529631;
	b=zvmQ6nBtepD04duAqXhDktF01TM+LaXrMZqnYJ3BbyD/5P7Xaejk0Nh4gzqRQs9tNMjB
	 rfD6Or0yAbLXT157vJRnwZHF4DrAbgDzCkTiwieh19G8FtHvlAX0XHfd5aLL7vT4kYnd+
	 l4mgANyUn/AZb/1blBl50qafiZHtmqluq4i2xB+ZW5gAvdf4Qt3WYm6l+qHFIUv39L1Jt
	 iDbZi7VB8MpdmDvyF8WT3djah33TP67Sxa2xq9woNJjs0hcgfST4tUHt+isviKwTJIm9G
	 Kt/zbQnvxMbE3wd2w/+g3XB4urMFhKCRDlxfR0M/nSpij7Fe7Q9xEcuu8hr/GFItDZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xM2hMN2VGDL/+RO4AFRD2KsLB1iF5+JqINIYSJ88Ras=;
	b=Yo4K/kouQEP2H5F6g+xJzKVbvyj/Pj2KgwtlH4oq7dOi40H9Gnzqm0WNogNTibTdXNnm
	 Q2+cUaMs74vCKHyGib8BEEMqDAnsNtL85tRCA0HxOskl54HxHmsIRKBA2/+YayuBellz6
	 RlYnyBCOuilopf00WisJxm4sgan4yeDcE9dToUPd8nwyaHMlYC19lC3EbNi2ooPdd1rqK
	 W6SymnHo3+erbL6IJ6LWqdT0z53VlNUn2GzXM7ftsYpsQ4bxvTGVJ7EDhVpqhuA/qB0Nb
	 Zhf2LqlTam8NpKhvL0QsIXnr0VgTTEIyIJGHOAeuIEdXTdQeLQWDyM4JNsSNzRpi5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTChbH2u;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64659606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64659606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTChbH2u
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so6751955ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529630; x=1798134430; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xM2hMN2VGDL/+RO4AFRD2KsLB1iF5+JqINIYSJ88Ras=;
        b=rTChbH2uWRhJthhjCB0brVPGVpCaUmW5dYJfbJyI4j9eJQnbCU53Fz+bEuCM7jENgq
         Fwd5nJc7zXrxaDKC4PDpBKcIHs62xv3FZpDWALmoFyQn0grni9eU/kqWR12B0jJK/tl9
         9ogHKuO5Dgg3HaWZNFJ9NmZL6ho5VvbpfKRX30vgB9rIDxR5HlNJjyhUbphCGL6r2Lod
         AcUIElcxOPU8l7Ew6/bwdnVC1dGc3Wrfwoj4mtRZSZvJ9sMT4qN7CJj2g/ux2B0S+IVX
         XoD6jW70oEOqgK8gcsvp59G4IrD8uZ7Ja2Ez/32Lbc8NHvUnXvvg/xyeiGA7jafLDR7h
         cHVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529630; x=1798134430;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xM2hMN2VGDL/+RO4AFRD2KsLB1iF5+JqINIYSJ88Ras=;
        b=njhR5Lx3sxYBxnqNvRHw4V6KDnGGNqOu7WdGl6vzFQW5Uo0rn5EXSX914Dk7toiaNu
         zkjT4T3QPn6v1bnxsr79JEzGraK9aWf9FSMzoRTN++ohpx24bMZfc1/EERiROR85kbo1
         2O7UfwjfRrw8Ybdbl2mC1tczAB6AEq9mEtbHg9VmEMkGKc82CqrJt8AG5WzOaODlWzNI
         8vl3wE+lbISE62q0UVneJLqcJB+ZtqODlSvvZzGJw8guArfixf2k/JA12WkE66rd6tVv
         +vyR7PeiJr3voHf/GzH3tkSwh4Ct90AJ97Jdx+PWnE61P8W8tutgO2451O2KrThs5opU
         PKIQ==
X-Gm-Message-State: AB4q+uG0GO+uWcvcrzkcU/nLF34u0dra0INtKCCtfZi9A+KGvS5VcuoX
	sRUADHSBkLkFdGBC2+6TcqpMZQdj1X7wh0NpIdO+eyf23vWYNu/SnHWe6kZTmFDcIu8=
X-Gm-Gg: AZFdTZeDymFspB/nhrrM1XuNv1Psr4BYbsCA1eSmLs3cScaz7lLZ/Bcxw0Zoq9/QWVB
	RCe8SI6V6litANtfHlMtduBdwnRTeZg36M8R+tiQXSkPcH26yi5K8XyfzffTK0Hz7Xwm0MxCYtO
	kzzkmBnenprr5kfUPcRBbrpyYpg/WOxJ46wdlJI/0rBWnNS+b5qdHztPtGR/FOt5Gb9KXmQEc8q
	z3TYpG8pHRCeM6djADBP1PuUkCIYyMmVkGi4DwRw2iFFfHvm59QYTkrx863Topzz+cQV++DAsP+
	2L7LjOwvrGeuLAUNxFhHkBGrOmtitKMttTNHOIruy6UZQstiPbz9TNMLjf05CzszN5Suh57cJww
	h2ZYQBw+CrvXgXmmMWAcM5V5VHLL9f6EY4CVBxoPNXOgbEgHbnaqhYo7hkSh6/UuseWzAbJ0/di
	iNz9syhEpeq6JdP+nHQXmQbGON1b75jxOSC8ptXEL9aVselp2x//EL7bIA5kAKRV8Fzwo3n3DnG
	UEmHQEOPO63iPrYddA7KfHwLxLqAuutEyoua33OZG4WhTWsNpifB4JaSYv8kQWcOit32HdMzDo3
	dA3DPudZtSIQJju4PN0oQJFw+I9t5R6C0k5DkGITY/JVlD6WGfyhbQKXIQ==
X-Received: by 2002:a17:903:2351:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f548caa84bmr25026035ad.14.1797529630456;
        Thu, 17 Dec 2026 09:47:10 -0800 (PST)
Received: from [169.254.153.211] ([131.143.181.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm80507435ad.69.2026.12.17.09.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:47:10 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, weiwan@google.com, kafai@fb.com, kuniyu@google.com,
 hangbin.liu@linux.dev
Date: Thu, 17 Dec 2026 14:09:17 +0000
Subject: [PATCH net v4 3/4] ipv6: route: protect confirm_neigh device access
Message-ID: <20261217174653.2155100-4-n0ps1edzz@gmail.com>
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

ip6_confirm_neigh() loads dst->dev without RCU protection.  Route
teardown can replace it, drop its reference, and free the device before
the callback tests dev->flags or confirms the neighbour.

Load the device with dst_dev_rcu() and hold RCU across every use.

A source audit found the unprotected load.  The baseline was instrumented
with this test-only diff:

  --- a/net/ipv6/route.c
  +++ b/net/ipv6/route.c
  @@ -28,6 +28,7 @@
   #include <linux/times.h>
   #include <linux/socket.h>
  +#include <linux/delay.h>
   #include <linux/sockios.h>
  @@ -259,6 +260,9 @@ static void ip6_confirm_neigh(...)
   	const struct rt6_info *rt =3D dst_rt6_info(dst);
   	struct net_device *dev =3D dst_dev(dst);

  +	pr_info("NET_DST_KASAN_WINDOW ipv6\n");
  +	mdelay(2000);
  +
   	daddr =3D choose_neigh_daddr(...);

The fixed tree used the same include and placed the same delay directly
after the protected load:

  	rcu_read_lock();
  	dev =3D dst_dev_rcu(dst);
  +	pr_info("NET_DST_KASAN_WINDOW ipv6\n");
  +	mdelay(2000);

While IPv6 UDP MSG_CONFIRM | MSG_PROBE raced with device deletion, the
instrumented baseline reported:

  BUG: KASAN: slab-use-after-free in ip6_confirm_neigh+0x1ac/0x69d
  Read of size 4 by task net-confirm-pro/104
  Call Trace:
   ip6_confirm_neigh+0x1ac/0x69d
   udpv6_sendmsg+0x1634/0x2710
   __sys_sendto+0x2b5/0x3a0
   __x64_sys_sendto+0xdf/0x1f0

  Allocated by task 99:
   __kvmalloc_node_noprof+0x19a/0x570
   alloc_netdev_mqs+0x78/0x11a0
   rtnl_create_link+0xb07/0xf20
   rtnl_newlink+0x127b/0x2230

  Freed by task 108:
   kfree+0x162/0x410
   device_release+0xca/0x250
   kobject_put+0x152/0x2f0
   netdev_run_todo+0x678/0x1000
   rtnl_dellink+0x352/0xab0

The fixed tree did not report the use-after-free with the same
instrumentation.  The instrumentation is not included in this patch.

Fixes: 9514528d92d4 ("ipv6: call dst_dev_put() properly")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/netdev/20261123133000.1.n0ps1edzz@gmail.com/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv6/route.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73ef452..8e1d155d78b 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -257,16 +257,20 @@ static struct neighbour *ip6_dst_neigh_lookup(const str=
uct dst_entry *dst,
 static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
 {
 	const struct rt6_info *rt =3D dst_rt6_info(dst);
-	struct net_device *dev =3D dst_dev(dst);
+	struct net_device *dev;
=20
+	rcu_read_lock();
+	dev =3D dst_dev_rcu(dst);
 	daddr =3D choose_neigh_daddr(rt6_nexthop(rt, &in6addr_any), NULL, daddr);
 	if (!daddr)
-		return;
+		goto out;
 	if (dev->flags & (IFF_NOARP | IFF_LOOPBACK))
-		return;
+		goto out;
 	if (ipv6_addr_is_multicast((const struct in6_addr *)daddr))
-		return;
+		goto out;
 	__ipv6_confirm_neigh(dev, daddr);
+out:
+	rcu_read_unlock();
 }
=20
 static struct dst_ops ip6_dst_ops_template =3D {
--=20
2.56.1

