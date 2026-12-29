Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563572;
	b=It+C2eKwmwrJbV9bMrQRD9Q65BJ/wxHh/Sp0tcakRUURXxjJDOGz+ZSo9Tugqz0f3nvI
	 HD5DhqWr2/Isp0bSCUBEKFg7x9xT950Jv5msLxr4f2WmVD71bZsJ9x4RrQCKK54vKB5qp
	 75rVwFeTrKwXfSDSkYGGe1MhszVcEKx/ei+DASdGiRnlmt/HD01JMtzEKEG6H3axFwSqI
	 EOrsm0U6oSGjBb4biHWGkFbMEM6JnQG7C+0+42FBVEhMcmMMmcAtgyQj5ex3Looj07WLJ
	 sp0JHb/skcXe983NajOwQ9rN/+poJ0dQBaXF10plSn3RnxSp69AsEVpSwqUgtY9ciNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gQJhuBT15mBUC/8HCv6slUEd998sXsPjvpDXpre7pEg=;
	b=M80wc5Wyx8vAQdlx4z8uNoZ9WzZKjnt2UOxGmT10vWJW88458hX3cOVU6jJTMAeTk/u+
	 87wPeI+TgIhQyZg21OjhqJoGLHobSx2hDKfM1/jiDNMLeZzsxAofDbOnJL8o30Fw5HTlo
	 K3ASxOHK1nW57OOrh/SRr0RWuOBz9zAGs3ZmQrWSJm1ogB0b5ZkzzRti2MDiD4sRGlYWR
	 ZFzLaYJNQJZIpyqj+7VIU262CxqIpHRLniPsCBL7CAh3tCqtX3eaS6QtDWCFKIygE6i/X
	 NKSlfKhNXTHEUSxNoknE+dPO4kn/5Q2ulcDkWXSV2Tvuqjv0yJI1rsRUlRkmGzRuRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=ECxWZ+pt;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D40606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D40606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=ECxWZ+pt
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3411184a91.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798563571; x=1799168371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQJhuBT15mBUC/8HCv6slUEd998sXsPjvpDXpre7pEg=;
        b=ECxWZ+pt0fanCxsr9jamHg8p3zzV3vPgwggFEt1J855EtLeQQY5OxIG+5JLqBQ0hLd
         mXrrbEPXC/Xl4gCbojW5s2RPzL7yB/QEw0Daqf25R4xdOAtIr90fYKsE2AQp+UglYF1X
         tPEAj852UP12OZ4V9XutBmrL4IL7wGxbZLHfEGsIlXQatUURAijewUJQI1jdAN5RgEZ3
         VBwyav/c33d9hmwZ9l6zt1tf5xOaN+Ojr9EENZJGUYeV5DKqFm+Y3Tuxzmm1oMf594Gy
         eHokIPVYC0iTBlF8oXWLLNQgsSZXSa5xz4LsSdTiv6HEn5FbxCFRNzOiPdJuqDhcsxWA
         xTGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563571; x=1799168371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQJhuBT15mBUC/8HCv6slUEd998sXsPjvpDXpre7pEg=;
        b=qwDcAu8S3xokvdBPLLPBLGReMJL97sheCWbOxp4M7qC1DlsZLo7Vba5u8toCl/d3rR
         zouYPuZrOiKfEMLTmMhAb6WLb0Uea2baWmmSrbVVs5csSvLQiX9kmnoAcn3P+kf5gCZr
         18L7zcgQd8HzmUZHayUUv9TKoVP7dhgmzVtozdJMS8cw5ARGwtlhc0qTBOHFXCnHVKMb
         uZIGpcX1fYhJBaKhnKv5c3yqBUXx+5J9UKk8hxHrhpdrErZAhSjzB/VMeUVbT1g7nFCk
         +RYeIWYD+YDkRCoKeMR8A7zR2KfLrwxDemFjyj2jCXRmj46kAAP56sVEauNE1+mbhw7t
         cvog==
X-Gm-Message-State: AB4q+uGcBfEivaevLp+rs8ou0Qk1RDh/9mwr39od36cXx6x4u3e4fx/V
	+xm6lu2nzbBC1A5mbdRJbCCoRpUn4TA+v10cbI05hsJhUt/NDpwCw4VsczFE6ZFBT0LyeW4NiJE
	JaneECiGF
X-Gm-Gg: AZFdTZdqFvGYoRM2Wbwj00a6QjzfpD73ZqdLWo8LIlpBsNUNcdJs2p/W0d5+/3cDx3j
	X67q+hRP7XycV/QIa0EgJz2wy/x+YPaGjbUgIzP3V4Ki2h1uoWfqVAm64VXGv6xJjhF6siGija3
	Q4602AVKTNf8mGO3DdWgTYyDY5N0Cjomhl6o5ISknk2uHX85LZRdR8gXBqVCmBQ5wx22FixpmqA
	3DBEcHmOA/fbGICHK0E9NDG3MZ5fU21XYpvlvJoGaxPxffr8iuQIXxmELtJJYEnkbtdVicauyxf
	Rm8zDRpZdbLJPoAuazrRuBlAOaK8HXvN/QmEJgg5+UsZHVGr5d34d2ZCtmJYSTNfZfqj+c+Dlii
	F9I4Re18k+60pTTyf2xEdZvS71KoJcMGLWDB1nfyGBWGTvUNg3TA9bRG3S2oGfy8IClbxpbhCkw
	GxoTQg+1hobp33JOazD4InFBCE/IL1l5i4DyjzRiuQ1DLD9cgGlWyWi0CM0eMpAir6qX76PtPlF
	d3vXfWpxEpyMO8LxBEecHo5Eq5EuCpYe/PByNyd4Yrv+QwU6mfjY8gC6RJJ5719ITRKcHeUNlld
	OPlv4yxhnn0z0s5Fx6hLE6vpntD2Qnksct9JPj3C/ldycege/LoHZ/2SGlA=
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3bbbb6b9a25mr20303461a91.42.1798563571207;
        Tue, 29 Dec 2026 08:59:31 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([202.8.105.119])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm26074698a91.2.2026.12.29.08.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:59:30 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org,
	idosch@nvidia.com,
	dsahern@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	code@timstallard.me.uk,
	vega@nebusec.ai,
	zzyy19904204639@163.com,
	weir@nebusec.ai
Subject: [PATCH net v2 1/1] ipv6: icmp: set selectors before preferred source lookup
Date: Wed, 30 Dec 2026 00:59:22 +0800
Message-ID: <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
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

From: Darong Lu <zzyy19904204639@163.com>

icmp6_send() probes for a route preferred source before it has populated
the flow with the reply mark, output interface, UID, ICMP type, and ICMP
code. The partially populated flow can result in the kernel sending the
ICMPv6 error with the wrong source address.

Populate the routing mark, output interface, ICMP selectors, UID, and
multipath hash before probing for a preferred source. If the route selected
by the probe has a preferred source on a different VRF master, ignore that
source and fall back to selecting one from the ingress device. Keep the
socket's output interface and flowlabel handling at their existing stages.

Fixes: b93cfb9cd3af ("net: icmp6: do not select saddr from iif when route has prefsrc set")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Darong Lu <zzyy19904204639@163.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---

Changes in v2:
- Move only the routing selectors and multipath hash before the preferred-source probe.
- Keep the internal socket output-interface and flowlabel handling at its original stage.
- Reject a preferred source whose route device belongs to a different VRF master.
- Drop the zero-hash validity flag and retain the existing fib6 zero-hash behavior.
- v1 Link: https://lore.kernel.org/all/3399b09dad4771fa705c6b8488e78dfe7bcfb990.1797827831.git.zzyy19904204639@163.com/

 net/ipv6/icmp.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 9fe95a4774fc..38d189e64fff 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -246,10 +246,13 @@ static bool icmpv6_rt_has_prefsrc(struct sock *sk, u8 type,
 	dst = ip6_route_output(net, sk, fl6);
 	if (!dst->error) {
 		struct rt6_info *rt = dst_rt6_info(dst);
+		int l3mdev = fl6->flowi6_l3mdev;
 		struct in6_addr prefsrc;
 
 		rt6_get_prefsrc(rt, &prefsrc);
-		res = !ipv6_addr_any(&prefsrc);
+		res = !ipv6_addr_any(&prefsrc) &&
+		      (!l3mdev ||
+		       l3mdev_master_ifindex_rcu(dst_dev_rcu(dst)) == l3mdev);
 	}
 	dst_release(dst);
 	return res;
@@ -752,6 +755,12 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 	memset(&fl6, 0, sizeof(fl6));
 	fl6.flowi6_proto = IPPROTO_ICMPV6;
 	fl6.daddr = hdr->saddr;
+	fl6.flowi6_mark = mark;
+	fl6.flowi6_oif = iif;
+	fl6.fl6_icmp_type = type;
+	fl6.fl6_icmp_code = code;
+	fl6.flowi6_uid = sock_net_uid(net, NULL);
+	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);
 	if (force_saddr)
 		saddr = force_saddr;
 	if (saddr) {
@@ -768,12 +777,6 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 			dev_put(in_netdev);
 		}
 	}
-	fl6.flowi6_mark = mark;
-	fl6.flowi6_oif = iif;
-	fl6.fl6_icmp_type = type;
-	fl6.fl6_icmp_code = code;
-	fl6.flowi6_uid = sock_net_uid(net, NULL);
-	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);
 	security_skb_classify_flow(skb, flowi6_to_flowi_common(&fl6));
 
 	np = inet6_sk(sk);
-- 
2.53.0

