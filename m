Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609021;
	b=bXCI5EM29mUHdI9MTuC6OD9tSAwj8pO83ydX7UPmh8A0olbjXdaPUqfKS1TQFSx66wLF
	 w6TlLPKbAygCr0RSnOaC8YGW4WMhGZcJdCa/d/NiFOFsGXOvCiLMnNXOTppfDxnL/DpVC
	 x1inq10Z+slsqmRWcRtE/4Dx4oBTr1+J4MFHYipgBwxpk1tV+KHdqBnjAYT6l66Yxl8wt
	 VVpPSDsppz5NfMoFqbrGOL3PtByh2LYKrJB4LkEAd/bZQ0yT5PzmnniedctvK0pexCvvY
	 lXE2klezyDf/krYYCzLk8UTquTwoU5dIifQrrt8nASjcKrSRlr45w4Lz77DR3CFE2gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:
	 X-Google-Original-Date:Message-ID:In-Reply-To:References:MIME-Version:
	 From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding;
	bh=cTsAYqqHT3HrXx9tkNcFEOBur+7Ah5EnQdAPmnliHMk=;
	b=sPOqBkvrPr3aEK7ig3dIgcPFUAe7rO/fi8Plft/lgTXnFdroTjeInJU13k2gMOmmoECg
	 nq5VlbeUtle41SO/dTmoV8j5MUpNmeXhavf3D+LggssbUeW33dqGoX8QQu67pxBkiEjo4
	 LkKmUCN3KyDZNVA3AG0sXtWVTx9sH/EyswxGm2QBvrs/VcnFFoiz0BeNllGzJMEFpSQIZ
	 NdQoF39pme0BlJTqWbI2k1Th4yuI5T3Uz9A2CrnYufZRkz1o2/2FZUb2RQ61uCgCy7vAU
	 cjatRIFYYI4kvYfOsY1Df43jG9pKkgnXqfCJ3ei4XtoSNQz3+JtkuxiMEEQDfrLf/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGLdPdRc;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDD0606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDD0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGLdPdRc
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so697021eec.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609020; x=1798213820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cTsAYqqHT3HrXx9tkNcFEOBur+7Ah5EnQdAPmnliHMk=;
        b=KGLdPdRcMKVXt64T5ZcPomnT24JJGuyaEnNNo96fxnPy4PlofzhRu/zTFx/Krxd0dI
         Tpel/8oCwaRQnx2g6UhXcxVzEqdn+/RW32uqYi08F3FOvCibHWT89eDd7fb37k3WAt4w
         BjWleFbkUI4fSiOpoOyAtPJUQDVWU8AuAb/u0nc3g3rlKdVGmkTdawSyWHXCeJkdctXW
         3wd2ey5gSFZRIlam7zrc2NTdcy7pS7n70aQhlfyY3sGreelwqcVXWZIKCQGQnKXEr0wR
         RuMWDoAqKIy/2LZdbYZt/haBAUVpM7uIQfZOhdPxeoSeUTOMimxKKqgLQutDLlMo4jlO
         L75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609020; x=1798213820;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTsAYqqHT3HrXx9tkNcFEOBur+7Ah5EnQdAPmnliHMk=;
        b=FeFEDNWQDvzL6FiqMfo0+5SgPq3u6rEyJk1tho4KPXt5YG/xz70eNsNS165bSAJ98N
         DP6sXHC/Mvctlx3LZUZ9LSFvC3XHzDLac0U2mitzY8OH/poPG7i6sJEKX+UJrVKvXxA6
         8HloGC+X1UPXQ/LeIjRFSi9Saq0jywyZ/hC22wRzBo2bETzLp+3URs4mTtUkBpAGMX4v
         CMQ5Ar/Wfd+Ek574ZpbM6+b6GRSEHysGKcPp3YC293BIuEiC1UwMzosTJVjTZqBrGJmP
         z+IL60fYasVkA8z3bo6F0AuGqCulYv/DuTDGQhJSLbIKavXY8BWv6j3QRfaGYWO0yRxl
         hgaQ==
X-Gm-Message-State: AB4q+uFqYNSCGaIpQqo+1p3K65z2muu8K4nKzHuRJrO0TiM64yfKXfni
	5fwB7J1O9TbF8Oqs3bz7KI5DhsWRaiOEDSZm5zmU9qT27JBn94ondQHh6x3JZRxBrv6NKC2C
X-Gm-Gg: AZFdTZcz7kDIcbLHLihnPtobcxHqqV7tHn3aCWMoHEIE4YjxSNjRL0ffVlH8hjn+7mf
	wGgGmM+FNtr7KyykfR3aeSymDNhfdvu5//+Tv7ijWA8cuXWOHLqxJBJx60jzJwto5/TjVhYrFEC
	e0nL3wVs6iCC6j2ZStdy5veFB+yYNBOKWwwxxYPAEePhKeWulNSpF5w3lVj/dpTj4TMEZGWEiKx
	k+O9/ueetF02zcDzvDUaqOqbWM8aFYTUOjkvziyayQa3r5aVYvaqwKshyw1Olv//YIvn20tf+YJ
	bk5udsQk2GFqPcw92QizoyxAzqvSmK31PVGIQkHXKD66KzHWq3oYU3u+18xFUeaexoPtmw/GqF2
	i1rAa/5fMJhKr3SAaQHnFtcXee/bdNpixtadK/bbZ0RS5cKo6/RmyaYMJFQDerAl15DBwWpU51M
	KOnaVMjEZtph42XWSVkISZ4gbm3Eh6Y0uMg6jLw7xq4/vbzUbRquNXDEDEb1BQkVen2VxfzJF7Q
	s+LF95eiw1mZA1WEvjCagvQqES98CpQtEG9lU42kbxjb9fSLayZqk/vdnOV/CHfPChhnBFaJ4Qf
	XsTD+ZCVM2JxPtcBF15ELI7qZWFbX/CeBOJ/hNMWCnDNix3O38JK2q4/vT2X2pkhzGM=
X-Received: by 2002:a05:7300:6407:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a72668aafmr6902485eec.32.1797609020180;
        Fri, 18 Dec 2026 07:50:20 -0800 (PST)
Received: from DESKTOP-6D59KGG ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm28954289eec.2.2026.12.18.07.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:19 -0800 (PST)
Date: Fri, 18 Dec 2026 07:50:19 -0800 (PST)
X-Google-Original-Date: 18 Dec 2026 23:50:19 +0800
Message-ID: <1797609006134.2d25b849f1ae.2.n0ps1edzz@gmail.com>
In-Reply-To: <1797609006134.2d25b849f1ae.0.n0ps1edzz@gmail.com>
References: <1797609006134.2d25b849f1ae.0.n0ps1edzz@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Zhou Qiuyue" <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org,
 hangbin.liu@linux.dev, idosch@nvidia.com, kuba@kernel.org,
 kuniyu@google.com, kafai@fb.com, pabeni@redhat.com, horms@kernel.org,
 weiwan@google.com, willemb@google.com
Subject: [PATCH net v5 2/4] ipv4: route: protect confirm_neigh device access
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

ipv4_confirm_neigh() loads dst->dev before the RCU section in=0D=0A=
__ipv4_confirm_neigh(). The load is only a READ_ONCE() and does n=
ot pin the=0D=0Adevice. UDP, raw and ping send paths can reach th=
e callback through=0D=0AMSG_CONFIRM | MSG_PROBE without holding R=
CU or a device reference.=0D=0A=0D=0Adst_dev_put() and rt_flush_d=
ev() replace dst->dev and release its device=0D=0Areference. A re=
ader that loaded the old pointer just before replacement can=0D=0A=
therefore use a freed device in the neighbour lookup.=0D=0A=0D=0A=
Hold RCU from the dst_dev_rcu() load through every use of the dev=
ice.=0D=0A=0D=0AThis reader was found by a source audit. The orig=
inal v2 KASAN run required=0D=0Aa test-only process-context delay=
 after the unprotected load:=0D=0A=0D=0A  struct net_device *dev =
=3D dst_dev(dst);=0D=0A  if (in_task())=0D=0A          msleep(200=
0);=0D=0A=0D=0AIt reported:=0D=0A=0D=0A  BUG: KASAN: slab-use-aft=
er-free in ipv4_confirm_neigh+0x89d/0x9c0=0D=0A  Read of size 8 b=
y task confirm_race4/125=0D=0A  Call Trace:=0D=0A   ipv4_confirm_=
neigh+0x89d/0x9c0=0D=0A   udp_sendmsg+0x11b9/0x1dd0=0D=0A  Freed =
by task 117:=0D=0A   device_release+0xc8/0x240=0D=0A   kobject_pu=
t+0x101/0x1e0=0D=0A   netdev_run_todo+0x611/0xe70=0D=0A=0D=0AFor =
the later before/after comparison, the same test-only mdelay(2000=
) was=0D=0Aplaced immediately after the device load in both trees=
, inside the fixed=0D=0Atree's RCU section. The baseline reproduc=
ed the use-after-free; the fixed=0D=0Atree did not. The delay is =
not included in this patch.=0D=0A=0D=0AFixes: 95c47f9cf5e0 ("ipv4=
: call dst_dev_put() properly")=0D=0ACc: stable@vger.kernel.org=0D=0A=
Link: https://lore.kernel.org/netdev/20261123133000.2.n0ps1edzz@g=
mail.com/=0D=0ASigned-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>=0D=0A=
---=0D=0A net/ipv4/route.c | 12 +++++++++---=0D=0A 1 file changed=
, 9 insertions(+), 3 deletions(-)=0D=0A=0D=0Adiff --git a/net/ipv=
4/route.c b/net/ipv4/route.c=0D=0Aindex e59096cc0..0f798c5a7 1006=
44=0D=0A--- a/net/ipv4/route.c=0D=0A+++ b/net/ipv4/route.c=0D=0A@=
@ -441,19 +441,25 @@ static struct neighbour *ipv4_dst_neigh_look=
up(const struct dst_entry *dst,=0D=0A static void ipv4_confirm_ne=
igh(const struct dst_entry *dst, const void *daddr)=0D=0A {=0D=0A=
 	const struct rtable *rt =3D container_of(dst, struct rtable, ds=
t);=0D=0A-	struct net_device *dev =3D dst_dev(dst);=0D=0A+	struct=
 net_device *dev;=0D=0A 	const __be32 *pkey =3D daddr;=0D=0A =0D=0A=
+	rcu_read_lock();=0D=0A+	dev =3D dst_dev_rcu(dst);=0D=0A+=0D=0A =
	if (rt->rt_gw_family =3D=3D AF_INET) {=0D=0A 		pkey =3D (const _=
_be32 *)&rt->rt_gw4;=0D=0A 	} else if (IS_ENABLED(CONFIG_IPV6) &&=
 rt->rt_gw_family =3D=3D AF_INET6) {=0D=0A-		return __ipv6_confir=
m_neigh(dev, &rt->rt_gw6);=0D=0A+		__ipv6_confirm_neigh(dev, &rt-=
>rt_gw6);=0D=0A+		goto out;=0D=0A 	} else if (!daddr ||=0D=0A 		 =
(rt->rt_flags &=0D=0A 		  (RTCF_MULTICAST | RTCF_BROADCAST | RTCF=
_LOCAL))) {=0D=0A-		return;=0D=0A+		goto out;=0D=0A 	}=0D=0A 	__i=
pv4_confirm_neigh(dev, *(__force u32 *)pkey);=0D=0A+out:=0D=0A+	r=
cu_read_unlock();=0D=0A }=0D=0A =0D=0A /* Hash tables of size 204=
8..262144 depending on RAM size.=0D=0A

