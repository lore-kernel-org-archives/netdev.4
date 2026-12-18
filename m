Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609029;
	b=AurGFjJfQxRC+JF/CcJblh8KHAxOqMOe2JCG1sTChkBbkpH6ID0hJDOq+enWw6WxNlzQ
	 JtQYL3yN43N3flgQ/mmmAlUkjG7/7VLiqEXamhtNxbNaA3Dy3rsRwPUHrhEzI2w2a6U1r
	 5EQL+vcfPNVni6B36FSxuh9SWLW+HWbM3b4ZOg/zXMRlWq7hZC0NnwLwf+wOelWNvMtqX
	 OmiVG4nefVB/asXB9RK/B2Qv6znabeNFR/ffdn6dh2yA5U92C5b7VmMMHE+c0psRS1NSo
	 Oq7YJZat6fkzWrW5kNtXdhEo5TRxiiJMa31ZWmVMcRKNLTLVRXw71M83HhSFMoaBJ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:
	 X-Google-Original-Date:Message-ID:In-Reply-To:References:MIME-Version:
	 From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding;
	bh=h/Cr/DYZTMjITtAyx1WefkiWEGsCx7dSLDV49r1moso=;
	b=vQ9UG4Y3YV3Qy4AliRb6JLMq7rlCnQeX8flo438w5dDW2Mm1k70hCwF5WT9tqLM6fUpP
	 naXVPTxQiFSLo9CUziONOHvB2T6RiVMIijta9xcwYtCba8Vw8eBSBPxYntY6gdr13blfa
	 WC/Ps6IfWdtGkCJXqiC50rj5UvRNR/qUasSbFUD08ycYCWYg3ubC2zCGkVbBJovPeUcmH
	 mKk4/TEZ3oaX1feqO5+f0wYkzCrffI5/lH6r8aea/NJcJVfjvx9I/biE+BjRw2oq/ZvgI
	 0QKqzIK3ELWZ+nks8iwQZrRtrQdxzUyFjBHymlLFbOKuxhP3k5aMLZgLL/IMMrYBACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpoUNgKw;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838BB606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpoUNgKw
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so683477c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609028; x=1798213828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h/Cr/DYZTMjITtAyx1WefkiWEGsCx7dSLDV49r1moso=;
        b=BpoUNgKw0CHZAr89yXkeql8sGjvJShIFCfaw+3ufXsYRzJ9Se0XF1NSuHEUbl/LjUl
         vrPAYzYlTW6fO3rS8HUlkhahVmVA5m/K/to9JNpAKpAqQT8EvIe1dlVPRV0WZslxgjI9
         vbA6AEQbPTyIii/EPR7PeuUiYzUCrP2eAJDA9xthMmW8gIPJw5+WCA4x4vC49QLNDokV
         nOTcLmnwUSbtUW0RCSJCHJ47w4h8POtfOZzC/adKyjZ/CPzJAk5lLdOSWiQ7M3RgNjaj
         svVJ9u0zkWeLjcl06MHCItUS+gqj6Cgcag3i0FsEga9LyyhMHkesbVkjxdUjZmen7obz
         7Azg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609028; x=1798213828;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/Cr/DYZTMjITtAyx1WefkiWEGsCx7dSLDV49r1moso=;
        b=oN0N/Pqja6lOB0S4JCY1psRta6ntxSa2dToMpn/6WKjOkPvw368cXty6BnRbqqfTn1
         CqxTB90ePdQkIkpfmT/Qh1aYqtY8QxGFfKsmETZcBJ6W9BMpXEs1OYZGNpysVOmipoEI
         MPv+yEBvIx9eCrHgBJ200WQCzNveVhadnVEFelxMetke5qKhJBfcar+A75O4kka8L1Na
         atRJPK5EXVXp+EYNsp+3Gu0v28B0Mov6Sg+GD2jAt7W/qjJCBz80gwJ0P4Mf6pLokoe/
         /2GBrYB73GLCz+tFjQ4+7N6WQLSDyoSHcAV2kAzwH0ARifovAoxfk7PuSR15xyt8HT1u
         fZJg==
X-Gm-Message-State: AB4q+uGeB3cXtCDEGJXcbfUXviPvpxgpyRW32ME8xm5V05USdmPYbnff
	zCl25dGtSNTB43GdQ5HYF/Kb70EMKYzsPRAaaZh3pUh9ebNFlk75oi+BmDK2/Y8jHfX424iG
X-Gm-Gg: AZFdTZeOM7t82pfsxyvzCvixE6sRJyz8QBFd2n12JWL8SvweAxPiFK3g6mvS1390i7x
	2CzDl7UPlonuTJEV/AMBWR44ddjNwmuBz75HJx/JmJfjC/6OKQbYisAItqTYZoGX4FnL/RFUE5e
	SIvP10miLHM2KFh+URTDgvXvQ6PJqXYVJm+9opMqsowpYuwUJ3slBla4ZXx6QA3b7Fe6vUB+N1O
	pM61xLvIS8ATL/9RA8ThjMTLtkPK0yPsKr7+xTNJD5hcQIptgKYqNO4r4pO4Isfm9nlydbUJIoL
	TBygQYrsEdgfwBiA31oU1JPU04l5wMV2L3n/zzObEo3oTftV0BDtQBQ3qJrH8WFIOLn3mV/OQrD
	tN5cyow4CNHa1axn2SPu7MhoSKimt87pkO3EBJ/m8/Htf+Ev5J0Dey+IkbMcoKa1t5rVKOh4mLZ
	X++y66hwWivBTIdOamYpcxDtQ6mIYrIP0ie1xszRvuElemupogPFRh7en1QVu7Q0mIE4A9V8Cdu
	1Yx+osu8D0q/+MrHAD5t8shU5XGJgUoJhkFUFHGmZ1OJ280aeuOiQem2RYnd2VsPrF4tQK+T0sd
	FOOWZztpnvHsQ7S0b+zHNJV4ucKePXXhEPE7DNbt5q9hjaY=
X-Received: by 2002:a05:7300:6d06:b0:386:aa60:d560 with SMTP id 5a478bee46e88-38a7259623cmr8004918eec.8.1797609027874;
        Fri, 18 Dec 2026 07:50:27 -0800 (PST)
Received: from DESKTOP-6D59KGG ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm28954289eec.2.2026.12.18.07.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:27 -0800 (PST)
Date: Fri, 18 Dec 2026 07:50:27 -0800 (PST)
X-Google-Original-Date: 18 Dec 2026 23:50:27 +0800
Message-ID: <1797609006134.2d25b849f1ae.4.n0ps1edzz@gmail.com>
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
Subject: [PATCH net v5 4/4] ipv6: route: protect neighbour lookup device
 access
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

ip6_dst_neigh_lookup() loads dst->dev without RCU protection. The=
 load does=0D=0Anot pin the device, and irdma_addr_resolve_neigh_=
ipv6() can reach the=0D=0Acallback without holding RCU or a devic=
e reference.=0D=0A=0D=0Adst_dev_put() and rt6_uncached_list_flush=
_dev() replace dst->dev and=0D=0Arelease its device reference. A =
reader that loaded the old pointer just=0D=0Abefore replacement c=
an therefore use a freed device in=0D=0A__ip6_dst_neigh_lookup().=
=0D=0A=0D=0AHold RCU from the dst_dev_rcu() load through the neig=
hbour lookup.=0D=0A=0D=0ASashiko identified the callback during r=
eview, and Ido Schimmel requested a=0D=0Apatch. A later before/af=
ter comparison placed the same test-only=0D=0Amdelay(2000) immedi=
ately after the device load in both trees, inside the=0D=0Afixed =
tree's RCU section. With patches 1-3, concurrent veth deletion=0D=0A=
reported:=0D=0A=0D=0A  BUG: KASAN: slab-use-after-free in __ip6_d=
st_neigh_lookup+0xab3/0xac0=0D=0A  Read of size 8 by task insmod/=
102=0D=0A  Call Trace:=0D=0A   __ip6_dst_neigh_lookup+0xab3/0xac0=
=0D=0A   net_neigh_probe_init+0x173/0xff0 [net_neigh_probe]=0D=0A=
   do_one_initcall+0x94/0x390=0D=0A  Freed by task 108:=0D=0A   d=
evice_release+0xca/0x250=0D=0A   kobject_put+0x152/0x2f0=0D=0A   =
netdev_run_todo+0x7c4/0x11a0=0D=0A=0D=0AAfter this patch, the sam=
e instrumentation did not report the=0D=0Ause-after-free. The del=
ay is not included in this patch.=0D=0A=0D=0AFixes: 9514528d92d4 =
("ipv6: call dst_dev_put() properly")=0D=0ACc: stable@vger.kernel=
.org=0D=0AReported-by: Sashiko <netdev-bot+sashiko@kernel.org>=0D=0A=
Link: https://lore.kernel.org/netdev/179550368695.3135.1257909460=
4954175182@kernel.org/=0D=0ASuggested-by: Ido Schimmel <idosch@nv=
idia.com>=0D=0ALink: https://lore.kernel.org/netdev/2026112519011=
3.GA421469@shredder/=0D=0ASigned-off-by: Zhou Qiuyue <n0ps1edzz@g=
mail.com>=0D=0A---=0D=0A net/ipv6/route.c | 11 +++++++++--=0D=0A =
1 file changed, 9 insertions(+), 2 deletions(-)=0D=0A=0D=0Adiff -=
-git a/net/ipv6/route.c b/net/ipv6/route.c=0D=0Aindex 8e1d155d7..=
a691b00d1 100644=0D=0A--- a/net/ipv6/route.c=0D=0A+++ b/net/ipv6/=
route.c=0D=0A@@ -249,9 +249,16 @@ static struct neighbour *ip6_ds=
t_neigh_lookup(const struct dst_entry *dst,=0D=0A 					      cons=
t void *daddr)=0D=0A {=0D=0A 	const struct rt6_info *rt =3D dst_r=
t6_info(dst);=0D=0A+	struct net_device *dev;=0D=0A+	struct neighb=
our *n;=0D=0A+=0D=0A+	rcu_read_lock();=0D=0A+	dev =3D dst_dev_rcu=
(dst);=0D=0A+	n =3D __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6ad=
dr_any),=0D=0A+				   dev, skb, daddr);=0D=0A+	rcu_read_unlock();=
=0D=0A =0D=0A-	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6=
addr_any),=0D=0A-				      dst_dev(dst), skb, daddr);=0D=0A+	retu=
rn n;=0D=0A }=0D=0A =0D=0A static void ip6_confirm_neigh(const st=
ruct dst_entry *dst, const void *daddr)=0D=0A

