Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843718;
	b=mdW07fYjEu99C62Zpqbb01KdywLxmXoYc8JPofUEyaEwxwcCpIKT4QTApXGlBdBAAKNc
	 BeauVcB5H3SL++OKz3jhH6ufH0i3g3Dj2wNJHx1w+e3E0bAaR/7vuldostA8RHSjpVvDe
	 YLK2fXEGu33T7G1vPdOLy2fvuNJIW/Cl24Zgt9yUQIblTU8fZqjo3RxzW4qe+HUjGCFvl
	 y8LCYFLdlhqf7aFC6XJtq/ZvltkxlA4P47ND99uzxl/MXykdvEKb3L/yJBoPBGkOBnVp6
	 nqgMr6AknUjhil5nKMb5Mfsag9tOY1jjujPj3oHw9DbfqQRL6vVH+bd40Q52N0wcF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
	b=DilK1TV2aL0w/9rKzUS6GbqJldjgeISnwhgxYJv+wxaLs2+Fue+og2AzOreuSvGw16xu
	 xiTsDwFPesEiR4i7/Nst2GapJlRnGOUHGIv/bWMI49rGODZ/oPChPBfjKFkwvTpiqEEcJ
	 1/9/Yl5lmcs27p4fr5ABrz2Lu9wbbZk2XxxVvysnJ8js3KNs7KHqSddzfOZ3KO+DcJYkl
	 BNefl/9fL/MOVcLHDj8NFXlHwN+VrdVmAmPzDKsMsbgWIQ6L01gvosCg0cTFJ7XFlwShN
	 bIKYDQb3h3Vtol8IgcI6FZ6vQxP6j1dSZ967+h1BiK6LPlUuAnAlRICceQsj/HRhBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAtCkI5v;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BFD606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BFD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAtCkI5v
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1703130b3a.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843718; x=1798448518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
        b=jAtCkI5vP6N1ccIeMWy/m1iiND+r/CRXpBve7HVQsIc/yM3c4H14LskNYriP33sHSw
         8KpxMuszPIptMWeDK3emwc1yvpaBpkfJZklZWbT6dU3nzt93FLFmgXVdONLqcFyvNF1B
         uYzgq0jx/Pc9O/BvfV1ophjAtUE5hYG9M+JjsyZFiBm1aKnT+feCXp0mhHRTPMOvMj6v
         0vj76l9kkqnezJ+PKs9B4UGbVhVpLBOWYySqO3TBuUEVtMj8sXQPSxuVzKews9ojoaKU
         VwBg3gh+aQLSWR7WzfAHqIKNJ/IsubovVYrgbBlErTNwozF6z2n2h61hmV/369caLHYD
         Rwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843718; x=1798448518;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
        b=CAoVKjAxjy6FZXQwibfPVfwq+X/luLY98iF/nmT3Bgh9MdbiJkCfrxmMCxp6UywagB
         EjWYHEvQ0DzEGfG8AJvV5o4kIKNv80vJusATz6TJjPn/YmF456C+SyxEXGJ8rT2fP0eU
         8pWfW7bWwOY3B9ikE+1iaD4THuckhOWK42ZhmIBEOlztpuatKP/lfkRYjdPC6TBqWdGV
         OHfH+FikNV19uIUOPRyU54gv0y9RJzgm4ZDw/5KeSm7cQB5mMnRiqWvVKpxG3eFVEciw
         H/yGwhhkdm6QMkd/+rFmKkDP6mEhp01OaMLsaDrkRStbi/JY2j025YlcXsosHzWIJSDU
         bouQ==
X-Gm-Message-State: AB4q+uFLUGtz5A+QjH/mMU42cPdDF8FliPPyhZcbsvyXCOnDe3etgyTB
	vGVhpOjj1C3sQV1kK/+wHESCS9+uHS21SlD1kMszbhPIAvUOlAgUE5oLv3OJOYF9rPE=
X-Gm-Gg: AZFdTZeV0kaWyK9si726FWVPoYuSeQlid6TZFDMw8sLOrRwdHlvD6ZuKP1aP0ZilnRs
	GY+OVoYcqMBLWSzSkuJDnzgvUcsY5MUmKWbW2j8AyUwf9azI+ziPOSF0TAwDwkkeiBm+GsHq/P8
	cAuBatk+s4xayutR2G5OGjkGCK+9po7WWjHRBRihRiMpJqEnQ7d6ILyTsQAcxrgsESqiB4JPUA3
	PShwk0Obez1auWJarVaU9/q7suQidOePkBiM06+ulS99JnQbmfmpmSLCbeuA+Fj251ucl2uS/21
	uUVAvzRNQlQ9MxAfYtTwnvAospxjp0dxH4raANBg9WHwEoqGYtgvcaq71LzBCM68cJOj+A+WQ8e
	mD0JhbloSBD9b8zJPoRNFW38GlVykkSkTU1gWU78eaFKH2dqQR9+fOs/or51i9HeV5C9KTevpfq
	0B61XE2H23wBUTNnm7s+AZbLp7jnrPjq1JpJ6qRdsS1MhOzG31+fk+61+fm71T5IfIiQ4VTSgLG
	Uf3/A2ds0qITnD91kxOWx5l8LBxiWCVRqQNmVqkeIX5w0LipwSYlqv8IUxd0LjINU3VQO9BlSme
	NhsaU/3WTw3oz8WQLH/JQpwS51RlDLtXf6xnue3sqHqfwS6U35U=
X-Received: by 2002:a05:6a00:2188:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8f2460df2b4mr4271114b3a.35.1797843717497;
        Mon, 21 Dec 2026 01:01:57 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm4959459b3a.18.2026.12.21.01.01.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:57 -0800 (PST)
Message-ID: <f2e3ecd4-9b66-40e1-8461-183371539804@gmail.com>
Date: Mon, 21 Dec 2026 18:01:50 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 4/4] vxlan: vnifilter: reject IPv6 multicast groups
 without IPv6 support
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Adding or updating a VNI with an IPv6 multicast group on an up external
vnifilter device without IPv6 support currently fails only inside
vxlan_igmp_join(), after vxlan_vni_add() and vxlan_vni_update_group()
have already installed the VNI node, updated the default FDB entry and
vninode->remote_ip, dropped any previous group, and emitted
RTM_NEWTUNNEL.

Reject IPv6 multicast groups upfront on RTM_NEWTUNNEL in
vxlan_process_vni_filter() with -EAFNOSUPPORT when IPv6 is disabled or
an up device has no vn6_sock, matching vxlan_config_validate().

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_vnifilter.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
index 7414947a641d..98d3e8a2ab69 100644
--- a/drivers/net/vxlan/vxlan_vnifilter.c
+++ b/drivers/net/vxlan/vxlan_vnifilter.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/etherdevice.h>
 #include <linux/rhashtable.h>
+#include <linux/ipv6.h>
 #include <net/rtnetlink.h>
 #include <net/net_namespace.h>
 #include <net/sock.h>
@@ -988,11 +989,23 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
 	}

 	cfg = rtnl_dereference(vxlan->cfg);
-	if (vxlan_addr_multicast(&group) && !cfg->remote_ifindex) {
-		NL_SET_ERR_MSG(extack,
-			       "Local interface required for multicast remote group");
-
-		return -EINVAL;
+	if (vxlan_addr_multicast(&group)) {
+		if (!cfg->remote_ifindex) {
+			NL_SET_ERR_MSG(extack,
+				       "Local interface required for multicast remote group");
+			return -EINVAL;
+		}
+#if IS_ENABLED(CONFIG_IPV6)
+		if (cmd == RTM_NEWTUNNEL && group.sa.sa_family == AF_INET6 &&
+		    (!ipv6_mod_enabled() ||
+		     ((vxlan->dev->flags & IFF_UP) &&
+		      !rtnl_dereference(vxlan->vn6_sock)))) {
+			NL_SET_ERR_MSG_ATTR(extack,
+					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
+					    "IPv6 multicast group requires IPv6 support");
+			return -EAFNOSUPPORT;
+		}
+#endif
 	}

 	err = vxlan_vni_add_del(vxlan, vni_start, vni_end, &group, cmd,
