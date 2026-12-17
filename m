Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529635;
	b=q4Q5979fmNWPee6GHSZYp1gq6h489y5m68oOETm5rCA6iKtv8KniZYIwWJklwoFO5gUa
	 zk7bCZcmYplhwptxunIlhowL5iCUDKACyfgNoTpW7hm6L0PMkSuCmEi0H/flNAVVQKPkq
	 1wOsuKmgCAS4UjlXaEotbMcVXy9Xks8L8ZKE6L1W6J2b7fbfsSVm3a2XRWbsnQFLDldxW
	 vlLoEAdSlwwlr6rv7c471D4rqPzZ3jm/dBxaBOSw+X5+BmbKyOyTqVFqeaHfLDGNiPopM
	 vbDcqdrri0c8xsrIvyVlkJMhs5g4lY/GAAkYVQHIDtBM/pVxuERFCl4Y1O/hBCNrb0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Rc1kkjdFc+6CeMa7h+cLg+jdUkeXR/O9ZQE2gNfbkD4=;
	b=s+n/RhP1ON2aOSBilkHj6oKEkR3wvklr/7QpyDsc/6L3fl1b4lvSofAOtQWlJBOxNZw0
	 RPVYZPFNqrrT1mvpxk5Ofrn6pdVOV7ylSLpl9tFAqNOKRzl/DSjSMDVxnDEDeDx+gkTFu
	 DAB9r6luk0jKxp56tzfAgvLXHxy3CGyOZnEIx7fGHC+jsVnGSME6LGFozx1X3YbPCYlDx
	 /hfrrrnbxw7tGZm+4M+dhiGtRF+VlnLHqo4wNQWmA1UcyOEPGxkwFxqorpgysMg/guRAN
	 MAfhF0Q7GpHagTQ5GE1AMB+X9xmzJgmTWXNXBHgDBh3KgsvNh7Zk1nhseK+ccxl5kyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XR6gM9sX;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077A2606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077A2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XR6gM9sX
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso3375865ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529634; x=1798134434; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rc1kkjdFc+6CeMa7h+cLg+jdUkeXR/O9ZQE2gNfbkD4=;
        b=XR6gM9sXGpo6eSFhAyMXuGBm+dxMI0gtfBZdRiyl+Lnfvl3PAFmHgXzIK/BCknpL+i
         yy/f2ekL0ROX7qinu7PoGPXwOTZUtUW5jk5Gb/vRUNq/65dR13TS7+MmnAWT/Y0dla94
         SHAWJVsKtdwBX4X5Kq0Nw1ndbu2gGzVPngKEwnGqz+O5rotLIYAImj+hLuMjwq+lDoFM
         iJw42A2WaB39LGCREydpg2ODOINZkvfNbv8qEbDHAQn+MFNikphBMNDxxGXR/Mslqdrb
         fQL5bH+NQvEWLqdt5XfGgh3HfHDB6SJCxbPgQ8liM2rqoDQZs3Cw0DXD54Y217MJ82PI
         wkDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529634; x=1798134434;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rc1kkjdFc+6CeMa7h+cLg+jdUkeXR/O9ZQE2gNfbkD4=;
        b=UqT8OPHPPuvQr7sBSonYbekuURPUZv+vUKVK+QkMuE7ygp+MFAMz4mVK7BkOTmMd3f
         kp3dKVXVn7/Xk3CiucIiagvStTdW/AIzrIaq+AqjKQDGXTT2coSovvz3+zUrAbctKrnD
         ov984H6Aa7ip8w7pkEMkugf78PYhSD2E42uf+xDkdkBRTe+fmyOvrk9c5abbPmSV2mDg
         THAy9z+PMQKt8GBFLQ9poJtRuW1Zp92H7xAbxICP9o/cFxgOwO3KmjYrrjRCXtkX3jUO
         2Mk4vLK0sMQ+Ai8I3wRguFj0I6UJREdT/B+nf3mMjyZiJKTGlDuA0Fum8ydYq9eguDyy
         6yhQ==
X-Gm-Message-State: AB4q+uGSQrrWiGmFD9xbS5vpMMuEeeaKM8Rm5FqXRMfQQSVJQ1+mbpq4
	hq4ofRwrRz1x/W65kCVtuAxgBYOv/fTUve/N5YlPtGTx94kNTbqse2z6/xE/WDc6mJ8=
X-Gm-Gg: AZFdTZencBA+SUlPDPrXkwyubF6MeD3jEy+kh6EFFe3XEJ66C5vPxILiijGLvNuT8UP
	CiLFtFBYUL161UFTD+8DYNLxgzFXPNccZSXdIddvjmMUniHYYj541N8hbGsWR+xVXtk2lrHKpMP
	wqxqYLnalmyf8KWV9V1vagw3sRV8XkeA6ypBSjz4w85Fk5neK7xcJWYZf1hTgVrH66N5GBboQ3l
	RgGZhdR+kWhpOolkwSjNkJ3tBr4lweOJ6Kx6oJ4eeGeKK+zAKktHZeYWi9myTtw61YnI7fzcKkX
	n2Niv4BtbCoxMtVqlOYn2fvHFPE8lSmRrkoq3gvenCJ3a8c/RCN5zUn+TdqOt5KYOi2xQ44QZCF
	nXJO1Sq143HXVzUdVWKlU+EDUTV4KelaG3IatYc/wTOjMbYR/K/s5VFO7is1wVthEnHTzejLc0M
	y6NGZy5Cl5fZjMJ6rPjwDRp9akSD3j8lFa31ApK1si5XmRfg2HUJKz9YGus96i4rlAos/jn5BBw
	nVA3SrVpZBhVCrNjkjU4KJgByRTOtulRpsyDY0h/lgBuDreMGCD3vUh+CxxiIShv6BTBqJFQ8yp
	rlq91kqMwSbBGi+tYESexH5fLQVjTxbMK00xxb5+Spa+NANNC/0w/+X/zeFVIotzNqf0JZ9x+kX
	I8fk=
X-Received: by 2002:a17:903:26cb:b0:2f1:af0a:5b94 with SMTP id d9443c01a7336-2f548feee6bmr25899215ad.22.1797529634220;
        Thu, 17 Dec 2026 09:47:14 -0800 (PST)
Received: from [169.254.153.211] ([131.143.181.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm80507435ad.69.2026.12.17.09.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:47:14 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, weiwan@google.com, kafai@fb.com, kuniyu@google.com,
 hangbin.liu@linux.dev
Date: Thu, 17 Dec 2026 14:09:33 +0000
Subject:
 [PATCH net v4 4/4] ipv6: route: protect neighbour lookup device access
Message-ID: <20261217174653.2155100-5-n0ps1edzz@gmail.com>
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

ip6_dst_neigh_lookup() can load and use dst->dev without RCU protection.
Route teardown can replace the pointer, drop its reference, and free the
device during the lookup.

Load the device with dst_dev_rcu() and hold RCU across the lookup.

Sashiko identified the callback during review and Ido Schimmel requested
a patch.  Source inspection confirmed a non-RCU caller,
irdma_addr_resolve_neigh_ipv6().

The tree with patches 1-3 was instrumented with this test-only diff:

  --- a/net/ipv6/route.c
  +++ b/net/ipv6/route.c
  @@ -28,6 +28,7 @@
   #include <linux/times.h>
   #include <linux/socket.h>
  +#include <linux/delay.h>
   #include <linux/sockios.h>
  @@ -249,9 +250,15 @@ static struct neighbour *ip6_dst_neigh_lookup(...)
   {
   	const struct rt6_info *rt =3D dst_rt6_info(dst);
  +	struct net_device *dev =3D dst_dev(dst);
  +
  +	pr_info("NET_NEIGH_KASAN_WINDOW ipv6\n");
  +	mdelay(2000);

   	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
  -				      dst_dev(dst), skb, daddr);
  +				      dev, skb, daddr);
   }

The fixed tree used the same include and placed the same delay directly
after the protected load:

  	rcu_read_lock();
  	dev =3D dst_dev_rcu(dst);
  +	pr_info("NET_NEIGH_KASAN_WINDOW ipv6\n");
  +	mdelay(2000);

Concurrent veth deletion with patches 1-3 reported:

  BUG: KASAN: slab-use-after-free in __ip6_dst_neigh_lookup+0xab3/0xac0
  Read of size 8 by task insmod/102
  Call Trace:
   __ip6_dst_neigh_lookup+0xab3/0xac0
   net_neigh_probe_init+0x173/0xff0 [net_neigh_probe]
   do_one_initcall+0x94/0x390
   do_init_module+0x27c/0x7a0

  Allocated by task 98:
   __kvmalloc_node_noprof+0x19a/0x570
   alloc_netdev_mqs+0x78/0x11a0
   rtnl_create_link+0xb07/0xf20
   rtnl_newlink+0x127b/0x2230

  Freed by task 108:
   kfree+0x162/0x410
   device_release+0xca/0x250
   kobject_put+0x152/0x2f0
   netdev_run_todo+0x7c4/0x11a0
   rtnl_dellink+0x352/0xab0

After this patch, the same instrumentation did not report the
use-after-free.  The instrumentation is not included in this patch.

Fixes: 9514528d92d4 ("ipv6: call dst_dev_put() properly")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Link: https://lore.kernel.org/netdev/179550368695.3135.12579094604954175182@k=
ernel.org/
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Link: https://lore.kernel.org/netdev/20261125190113.GA421469@shredder/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv6/route.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 8e1d155d78b..a691b00d1b4 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -249,9 +249,16 @@ static struct neighbour *ip6_dst_neigh_lookup(const stru=
ct dst_entry *dst,
 					      const void *daddr)
 {
 	const struct rt6_info *rt =3D dst_rt6_info(dst);
+	struct net_device *dev;
+	struct neighbour *n;
+
+	rcu_read_lock();
+	dev =3D dst_dev_rcu(dst);
+	n =3D __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
+				   dev, skb, daddr);
+	rcu_read_unlock();
=20
-	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
-				      dst_dev(dst), skb, daddr);
+	return n;
 }
=20
 static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
--=20
2.56.1

