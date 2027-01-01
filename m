Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834872;
	b=arvOuwcPCZBZrUMsujewnz9C31deTfaoPDjs2N+gXpmbOGFPGpmouXFrysL2F+ukCTIR
	 aM+yDL2w1sAom60zSuALe21x6Mrpjwur41Rq2Akkckmtz0Dvc/zgxqMqL5gMJcTal0BJm
	 TYbBJQ4I3b0XZ2svX8qhoQupdAdiCxs41Pliu/70tAeFKtG4t1t68GSy+e/+21DLUVFER
	 ShZtGP3+mcyRbREOZAHZ3vvsJcc1ZxdFK3kXayB9w3gj46H2UecNjnmbt6sZP+rq//C10
	 i6bP326wp3NjnfBBHwBh6oxZ2m71Mf6SpWz0KY3ulBjPn2rTAomtieGbAZINhj7ohMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=EJsDPq5Z73vECVZGNENJiJw4F3Rn2EqMjkgQOxuRY0g=;
	b=gy4nOcYnVmKrK8b9GVWL21BRD1pQQ5GVrS84h2FDbggAgHNCcAepmAibCp74Ysz0D0kg
	 FT3u5JvKMQ1uxxxZnvR/bcZCE5aSNN2Q61FCGIvCLYDiymIeuETNRM8/R+DYUh5AsyWjh
	 5BufTp+MvCBEELFgyNXAUVpBrOgzaCIbpPE6oucWaPw6HYn3Ci8OL9mr4uu45VnebvO4Z
	 dlY7vz5crEeVCTYvb9iA+9CiJl8XyWh+NNIt6habPcAgnXz6OQ0QPqPBuoIQoKA3s3X2z
	 ZFb5IscgFjf3YTWkNlq0khGTmOqEe3Ho6uyaCiPv2fO9L/O8QZoWTsKr+hqrzEzmEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvRO7L3I;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41F3606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 20:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41F3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvRO7L3I
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9266fa1334fso57380856d6.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 12:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798834870; x=1799439670; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EJsDPq5Z73vECVZGNENJiJw4F3Rn2EqMjkgQOxuRY0g=;
        b=nvRO7L3IPHMTVTDrLTmjGa+wPyq7PO8kXBwm9MRl4zsAhVB9x4Q3fJRSIqY/yT+Btq
         ehugotQlntO6Rsw0C69IHCPQgMe6M9wO6C0aC2JDLzPj4bp4JqJr1TaXCmCyvXYgj9Ne
         xs/khMz296Y8qB8OVBdI5FxYL3k0X3UiYGqqYU/FK1AShtQuwNQlXfjE9BWUqgE0nDrR
         sOihqX++pqJ53AWK95uZd+XrF9KFvzBBCojn7zUSqhHDop7IEqhYCH5jRMknQpGMhAiV
         ybxwsqLjIx2EpND1Qm6N7axqHcodY7soHV/vhoXHPhHk2R2nQRAESoVxk/VIEAAbj7MI
         mMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798834870; x=1799439670;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EJsDPq5Z73vECVZGNENJiJw4F3Rn2EqMjkgQOxuRY0g=;
        b=AoW37s9SANMaDEI70tH4Wh/vueI+9vXfKnX+6Lw5yX6mLbdbkUJrmHVH1coMjboa+B
         cghYawCY5UfQzpkGNJbHmjl8da8/JJiS8owK0JxnujE2e+WQY72JBLmvObVdyz1PvrEl
         /5AYcYsBFIsItLns5V/9sebwNKn3rP4l0/n72pg++HaR8ufNCbFe59F57BbmkVgeeQve
         xTZ2jl8odY8Q1iYyFP3B8rk6H4CNcCQNP26EL/lqpvLe/GBCInwrAZzFKiMNN3zFRzGz
         iRCI4elV0uS9tZB5nezXT9T7IutaZPKwjX+74KVINZrLUwtR9M+aK/v9RLAduhdUm8Pm
         JS5w==
X-Gm-Message-State: AB4q+uFUnvflM8yfW0+TcQTUunyO+BVomDC2pXnaFs8UNVhALLtIeMkp
	fClNmPLoBvULa/bCRfSuMS8oppEZmxWZx+xGWaYz1QzXsNovlo+pC1Yi
X-Gm-Gg: AZFdTZcY7500sLi4nf1IPmSHHStUBaNVmCrThzTzfHic0hSzWDoG2YgOzHZ3bgg2g3M
	/ZUD6XTtCAXUX/XhxEn4Xt8/gLyEXerYA63+b3NHrdxUs0DjaHFIkHFpmd6ydwrMVpQdORZVnb9
	Di2t4PNLpWVo3yHraMSBCySCSumx7H0APMOq6ELvK+Hqd9HVvYVB/y0JAiL8mRcS1aSWtlN1xq8
	jZs/aUNRFDSzNQzKqSmGopfcXigWIQUrksUp4Gt9PZK61Q2qiCrWWMR3h+XcuD4M2lBUnG6yxz9
	GHGyz2gb9h1JFzAuPjJxZErbFNRi5UrCS1ctfaG2auzbtVYeoPb1JW7yXTu3UdN2uRFpic1vCS3
	jZZ1XKhqobeCx1HEOyvM0BjV3fqfb4TomztP7HV8yQAyQfmy2v1J1hVB/9Wufzc9MZsrezVdN3H
	yyUKeu0ZT4d6vJBcDyB/siPhxj5pRW6BFgnup6peeg7EKJ51uR5XPM+Mzjm/jI2ED4ll/eLAXoL
	LcLgzdZOdwk8mHrVNPiJD4SnuPAPNPVLVTxkGo9Z6MpOuiPl0A+OrZLmxIVIKVacAFZtmePGaZK
	LPLzpeueiAr58QUv6WUwiv8SG3rCpWkvqTHxHtbssKSX5YDgp2cG3w==
X-Received: by 2002:a05:620a:a890:20b0:949:8b84:289c with SMTP id af79cd13be357-9562d937ca2mr4178765585a.81.1798834870547;
        Fri, 01 Jan 2027 12:21:10 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm3015746285a.29.2027.01.01.12.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:21:10 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Fri, 01 Jan 2027 15:21:04 -0500
Subject: [PATCH net] geneve: use the pulled option length for the tunnel
 metadata
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NQQ6CMBREr0L+2kaKRNGrENO0ZYAa/ZC2EhLC3
 W3V5ZuZvNkowDsEuhUbeSwuuIkTyENBdtQ8QLguMVVldZbVSYoBjAXKr2qao3qC1cQW6t+X4mq
 bWveNri+doWSZPXq3fh9aYkS6/8LwNg/YmN15ZnSAMF6zHXOUhseXDhGe9v0DQ3yc6qUAAAA=
X-Change-ID: 20261231-geneve_rx_opt_len_once_20261230-9c84af8a47db
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Thomas Graf <tgraf@suug.ch>, Jesse Gross <jesse@nicira.com>, 
 Pravin B Shelar <pshelar@nicira.com>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

geneve_udp_encap_recv() pulls the geneve header by opt_len, and in
metadata mode geneve_rx() reads gnvh->opt_len again to size the tunnel
metadata and once more to copy the options into it. The skb head can be
shared with a clone here, so a store through the clone can change the
length between the reads. If it grows after the allocation, the copy
runs past the metadata.

Pass the pulled length to geneve_rx() and use it for the allocation and
the copy. With one length the copy stays inside the allocation whatever
writes the header.

Found with an AI coding assistant during a review of receive paths for
packet length fields that are read more than once. On an unmodified
kernel KASAN reports a slab-out-of-bounds write in
geneve_udp_encap_recv() with two different stores into a cloned head;
with the patch it does not. Options of 8 and 252 bytes still reach a
metadata-mode receiver over IPv4 and IPv6, and the net selftests that
use geneve pass on a normal and a debug kernel.

Claude Mythos 5.2 assisted with this patch.

Fixes: e305ac6cf5a1 ("geneve: Add support to collect tunnel metadata.")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with a reproducer follows to the maintainers only.
---
 drivers/net/geneve.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index a9c6a2a00367..8705fbdbf414 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -273,7 +273,8 @@ static struct geneve_dev *geneve_lookup_skb(struct geneve_sock *gs,
 
 /* geneve receive/decap routine */
 static void geneve_rx(struct geneve_dev *geneve, struct geneve_sock *gs,
-		      struct sk_buff *skb, const struct genevehdr *gnvh)
+		      struct sk_buff *skb, const struct genevehdr *gnvh,
+		      int opts_len)
 {
 	struct metadata_dst *tun_dst = NULL;
 	unsigned int len;
@@ -289,7 +290,7 @@ static void geneve_rx(struct geneve_dev *geneve, struct geneve_sock *gs,
 
 		tun_dst = udp_tun_rx_dst(skb, geneve_get_sk_family(gs), flags,
 					 vni_to_tunnel_id(gnvh->vni),
-					 gnvh->opt_len * 4);
+					 opts_len);
 		if (!tun_dst) {
 			dev_dstats_rx_dropped(geneve->dev);
 			goto drop;
@@ -297,9 +298,11 @@ static void geneve_rx(struct geneve_dev *geneve, struct geneve_sock *gs,
 		/* Update tunnel dst according to Geneve options. */
 		ip_tunnel_flags_zero(flags);
 		__set_bit(IP_TUNNEL_GENEVE_OPT_BIT, flags);
+		/* A clone can share the head that holds gnvh, so gnvh->opt_len
+		 * may no longer be the length that was pulled and allocated.
+		 */
 		ip_tunnel_info_opts_set(&tun_dst->u.tun_info,
-					gnvh->options, gnvh->opt_len * 4,
-					flags);
+					gnvh->options, opts_len, flags);
 	} else {
 		/* Drop packets w/ critical options,
 		 * since we don't support any...
@@ -727,7 +730,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 		goto drop;
 	}
 
-	geneve_rx(geneve, gs, skb, geneveh);
+	geneve_rx(geneve, gs, skb, geneveh, opts_len);
 	return 0;
 
 drop:

---
base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
change-id: 20261231-geneve_rx_opt_len_once_20261230-9c84af8a47db

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

