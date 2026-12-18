Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609025;
	b=lN3WVAt1HBTBMWgK+iH9BODVqJbwK4Mst37JiJaw20KRuiAO7Dmau1X2BIBu2XJLizBk
	 mRpSES5YBj7ZzDBkqXMzk6zTcxNCJr149ZqUGLkzjrUi7le7WgSGHBCFW3eQ1L+dSCNr9
	 2k3RNUBNI1BCrV/Ul3xP334vvFeDBcZ3wlr9A4iTw5yxvMU+A2KVbmaI8S4CD0hbJ3wdP
	 G22Ux4aNhxKNsPzfBImAYt4CglGHDtoRooPvi8/8JiI3k5iACc6xX9sLp0ONrcYFGh94V
	 DdrdFdver9JxAg5cGwu/08v8J4iAoyRf7WPpD+pCkV5zaRj6XElH5Vt0VN++eTY0U4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:
	 X-Google-Original-Date:Message-ID:In-Reply-To:References:MIME-Version:
	 From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rfDJFZmYwGLCzPBlBqIpHFL37M4VBdCUx70HQys+GnU=;
	b=JWGhplW2zu3vehhAKE8NsWsVTLVkTbHwUvQ5OPqqUCmn9tsYGMFA6/GsGJAc+aeMQm4s
	 33yA329fzSGCA1eZPmm1djUD9UNAEyXqLorrKrf+KBJQG4/3zvu0DDhi+R7cRki3ddD53
	 8dlkmw8LwgeGw4zzkuzWOsikUJ4cOj0a1/46AbvXMfPOv8Omi4M3SWOPWkQdxcc1ktLlL
	 A/Ey8W4v+0C66gf/udSxJL4L9RdWV2dQEC6vD5bQFJ3Opzd0FzLsgpZtmHaP7Lus631rT
	 iXJSE9KYPrfsFMG06nckjl5f9m27xcaohGGSLxRWLcxmV3F/MZ9pbICs/l37lZeUNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXcJs0Ef;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA01606A68B
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA01606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXcJs0Ef
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso963290eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609024; x=1798213824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rfDJFZmYwGLCzPBlBqIpHFL37M4VBdCUx70HQys+GnU=;
        b=QXcJs0EfvOlWMBYv9T64v1suj3mbHrqueHOEXYDpgyANFNErTlloSAao4inDEdHsk5
         um9jmBCTpm+1ut1+E3L2M/7EBe/NsFvK4RDfP7QP+aN7f24JO2DHRRED8UGsm0fdklrJ
         AoJapB+IIFeB9CiABGlUURVbR68gWZQa3D0tE8dzIwjzNy4fcQq2u1k5KMhFJmXkeUcG
         /YvwRywmxHaU2vxyiBcYhc7ihLVteW9Lvbh6iPE4QXf9VJaUJbnGKd6dq/azySH+F9vD
         ijsEoL3z4CcWiX8SIfoUnqDHHJA7AHGsdEEaFCdN30tlIvBnE08p297UGdzgLDFVkYoL
         QcLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609024; x=1798213824;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfDJFZmYwGLCzPBlBqIpHFL37M4VBdCUx70HQys+GnU=;
        b=A9HJ4o9qorD2wLSow4Ildbpu6ny+TS6xBI7th1dB6lddqd0LQQ/n/7oA4ka9xoqkS9
         S9+zdnJgmT4ckHg5tSy8V4Ef1+FW18l4OncMuPY5zfdOuxoW10OO+nyrEcTtB9VZ9TeN
         3ivJAKAEYa8jZ4EG4tFbqPcDPFhz7qGg715/u5ktM3fp5tFQdGuheVkP6uNPjLZjNf5/
         KyPwtleyHQTU0k7lUhT5+FKKXZJi3PXXvCfZikquNB6OG6/zUo/SWLb3AuvWe0lBvE71
         ZasXUdu7vH1eou3TeNrHLrsP0bGoPK5klL02nwsKRxf9hfLkZVe3nuTlC7orolclpXO7
         PHZA==
X-Gm-Message-State: AB4q+uGLC0Ir8kbHUukpPt+YVpEwM55FX07F/40h/91jtxwiR4/+QqgN
	4jgPaIHSDK6C7Is8bp2NwGnfKHWbBhKViAySGvws/8OWymjNLb3k/2Z/Nz87N/1n75lmfagG
X-Gm-Gg: AZFdTZdr4XlnJ+qCMIigHnH/gFh56Vd554IN2CBUMniKuGDzrNwHe7iO2vfiCYREQMX
	rVlXODizR1bMbaj2/8QKBrILxeyuT+Kb1Qmy8C2SyKSmJ6vnKijxVH5He8qgvwzC+y5tBOi5t9B
	qwMceQpGqWrJTOMDMi8mgDH0Dx6Fya8wyjHWxop+IKBwB5WpmNnXsNhY5FwVq4/2hVi2xKvbPPd
	1nQSDCj3fZ8+9hVTVrc7vTPmUQoFtMJrlsXMyENg4OBEMTGTc/5l+N8eio3SwiTPsZXmSwEnx5d
	oyunSoUqTlK6q1N+1LsMIlOPsDCeCQzXSOoa1mbQq39FssubAiSLqX2uN4N4dmntCI50ESCN/Mo
	C+yDd+phZ3yHaoK4bOOETAfXFwZiQeEQCQBhwpwqcvOM+dsedyUzku9J/p/gPtam8/3a4EljG+f
	DqlaD1EPSOXrGZdQ7vyYkC2FLbD+Uvj7KxfIMqyrEub1j8iLeHldQyd4A10gaotyDwW8LD7aas4
	PrYe/USN9PPodNbGNMTJTn6YG9l+oZtvoToLCpDcnj3iymqJKFDopAB0vsr5kmdPI2RCgYRdMsi
	o9exlgplAr/JO07249eSNfOfzXfQ7U4vd8q6s/5ghYwnytsWmI/vYdwbxsPiN99x6CUa
X-Received: by 2002:a05:7300:a286:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a7266475dmr7592198eec.29.1797609023836;
        Fri, 18 Dec 2026 07:50:23 -0800 (PST)
Received: from DESKTOP-6D59KGG ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm28954289eec.2.2026.12.18.07.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:23 -0800 (PST)
Date: Fri, 18 Dec 2026 07:50:23 -0800 (PST)
X-Google-Original-Date: 18 Dec 2026 23:50:23 +0800
Message-ID: <1797609006134.2d25b849f1ae.3.n0ps1edzz@gmail.com>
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
Subject: [PATCH net v5 3/4] ipv6: route: protect confirm_neigh device access
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

ip6_confirm_neigh() loads dst->dev without RCU protection. The lo=
ad does=0D=0Anot pin the device. Raw and UDP send paths can reach=
 the callback through=0D=0AMSG_CONFIRM | MSG_PROBE without holdin=
g RCU or a device reference.=0D=0A=0D=0Adst_dev_put() and rt6_unc=
ached_list_flush_dev() replace dst->dev and=0D=0Arelease its devi=
ce reference. A reader that loaded the old pointer just=0D=0Abefo=
re replacement can therefore use a freed device while testing=0D=0A=
dev->flags or confirming the neighbour.=0D=0A=0D=0AHold RCU from =
the dst_dev_rcu() load through every use of the device.=0D=0A=0D=0A=
This reader was found by a source audit. The original v2 KASAN ru=
n required=0D=0Aa test-only process-context delay after the unpro=
tected load:=0D=0A=0D=0A  struct net_device *dev =3D dst_dev(dst)=
;=0D=0A  if (in_task())=0D=0A          msleep(500);=0D=0A=0D=0AIt=
 reported:=0D=0A=0D=0A  BUG: KASAN: slab-use-after-free in ip6_co=
nfirm_neigh+0x802/0x8c0=0D=0A  Read of size 4 by task confirm_rac=
e/121=0D=0A  Call Trace:=0D=0A   ip6_confirm_neigh+0x802/0x8c0=0D=0A=
   rawv6_sendmsg+0x116b/0x3780=0D=0A  Freed by task 117:=0D=0A   =
device_release+0xc8/0x240=0D=0A   kobject_put+0x101/0x1e0=0D=0A  =
 netdev_run_todo+0x611/0xe70=0D=0A=0D=0AFor the later before/afte=
r comparison, the same test-only mdelay(2000) was=0D=0Aplaced imm=
ediately after the device load in both trees, inside the fixed=0D=0A=
tree's RCU section. The baseline reproduced the use-after-free; t=
he fixed=0D=0Atree did not. The delay is not included in this pat=
ch.=0D=0A=0D=0AFixes: 9514528d92d4 ("ipv6: call dst_dev_put() pro=
perly")=0D=0ACc: stable@vger.kernel.org=0D=0ALink: https://lore.k=
ernel.org/netdev/20261123133000.1.n0ps1edzz@gmail.com/=0D=0ASigne=
d-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>=0D=0A---=0D=0A net/ip=
v6/route.c | 12 ++++++++----=0D=0A 1 file changed, 8 insertions(+=
), 4 deletions(-)=0D=0A=0D=0Adiff --git a/net/ipv6/route.c b/net/=
ipv6/route.c=0D=0Aindex 824f73ef4..8e1d155d7 100644=0D=0A--- a/ne=
t/ipv6/route.c=0D=0A+++ b/net/ipv6/route.c=0D=0A@@ -257,16 +257,2=
0 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct d=
st_entry *dst,=0D=0A static void ip6_confirm_neigh(const struct d=
st_entry *dst, const void *daddr)=0D=0A {=0D=0A 	const struct rt6=
_info *rt =3D dst_rt6_info(dst);=0D=0A-	struct net_device *dev =3D=
 dst_dev(dst);=0D=0A+	struct net_device *dev;=0D=0A =0D=0A+	rcu_r=
ead_lock();=0D=0A+	dev =3D dst_dev_rcu(dst);=0D=0A 	daddr =3D cho=
ose_neigh_daddr(rt6_nexthop(rt, &in6addr_any), NULL, daddr);=0D=0A=
 	if (!daddr)=0D=0A-		return;=0D=0A+		goto out;=0D=0A 	if (dev->f=
lags & (IFF_NOARP | IFF_LOOPBACK))=0D=0A-		return;=0D=0A+		goto o=
ut;=0D=0A 	if (ipv6_addr_is_multicast((const struct in6_addr *)da=
ddr))=0D=0A-		return;=0D=0A+		goto out;=0D=0A 	__ipv6_confirm_nei=
gh(dev, daddr);=0D=0A+out:=0D=0A+	rcu_read_unlock();=0D=0A }=0D=0A=
 =0D=0A static struct dst_ops ip6_dst_ops_template =3D {=0D=0A

