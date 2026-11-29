Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970021;
	b=yhn/yD7jQdMWHYizVjvbYZdGF8INbqOOB634GCYOZ9hEiMqVEn4anF5WHHwf4bsBSC+a
	 +GTb0XKHLrYOo6uSerjO0Rva2MZB926vIkfNY1jP5X9VoVdUwJjwc3La5CI0VIBvy3QX6
	 XwkiG7UEbk2YDioSk+riXXeIE+irDNxrhTctQ/sSdLg+Q4DOAJdXtqStydk2zgJbWW++y
	 rpSR6tk5xQrZRMTXowwct3R6fWzhsye+3RPC5Ru2YSbDg300MQR5+TJufQncj9Cwk3iOS
	 NHKqnUauq4+xhEIRioWXnl5aAvXF4ex1htWYDY+EJhvr8T6ANTaiCUIdH2FDW/7llrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0bsvB8HBXtjN7UPEruTz5Rpp24cpvKu0gHOdKjwKZ5A=;
	b=MRoG5vrNiiXkU6zgr3O08fpyz3vKsFCUfNT+lr9HmbwQdkrQiZ3rHM6cfchf9Wte7LBO
	 xFy8he4ynZO8lKUEUWojwTmJUef5A2V2YA3Y1b+pboJv4B6ymo8owcK80DKSvOES+CMSD
	 Hjsy7PRj0MHtB7cfi4URzuVziS3iKKnKZ55C17ZDOW60hF8bhr1hGCM3cJS+orABProN9
	 lXNBuA7zSY8+9GPhIyPHk5s1KlX1hTpiqxQrcbv37ql8rytU+m4wpjG15XOL4qgP6UUUk
	 Z96u+6/YDGvbA5HVhphgcL/5uMhB/JqIRh7aBFwepelwnSVpNLKOlxKRCgTp1TSMjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kBPlAcXi;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A425606A329
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A425606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kBPlAcXi
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2c5f10ddso201064611cf.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795970020; x=1796574820; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bsvB8HBXtjN7UPEruTz5Rpp24cpvKu0gHOdKjwKZ5A=;
        b=kBPlAcXi4iPYn0H4JdDzfrjidBV+G2ci7LGAvsIgBvxASyorYxe+eilu0/jujjQdLR
         qjRNwdfkrHomerQpX6/YtU48E3vOM69fkdtdIf+6v/Cjj5jWJnXf0Jqdqtc/0YfQEqWB
         9g6Zp7t++H+VOnBb2r8fnvBuPph3z09d3c+9inkJWEMnHh6IikWKuRK3LG/hrgKoewG7
         DP8sB7Us6SG4gcmc2rmlWaAAb47piL49nMftAh8eU4J/NHioB2QofbQlteO307mfUbiJ
         lzHA0UXVG0236pM5B8OEhEE+R4AAfVWCgHpox81EjXMX7TQkfWFBY0MDklDGprUxvAer
         IqRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970020; x=1796574820;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bsvB8HBXtjN7UPEruTz5Rpp24cpvKu0gHOdKjwKZ5A=;
        b=ksGI9ffUzjTQxgXCAX51uq1SPTGgY9QwNF/L2/jqcPZIk9gM9Llw3hWbV5NInSpadQ
         fKLJXk4lquFJPPH1ddZYNyu+qj0VHbZpKBuaapKj2z1Ny3l7w7ACanL6qlg7znqMkNgP
         SR4hYZnT381iuH7nQA+AXmCtwJZ11Q+IQlE2l3HUVCIOYwuxUZOjIupQqGXcXOoRbWub
         xvX3De2vAIYEeBYKg4fJNQV3RBp/JVlbBOuFxE9pZriXpZtRwfa6DgOvmu4uChQ/EhMC
         JcL0se8nlOEwU21bbb/I/3j610i7HRfHdyT7gLuKA/I90sNBYOeNbzjX8NALeTnK7cdT
         +QxQ==
X-Gm-Message-State: APuU4Z8oAo0Sd5jAigC0YJKai1VHDjJJLJ7q1PqUYVHeLyxUPjRulgNa
	+TkMWYGlAC/ChZnw4u6F5hRuNCvGnUH72Cb3SWiUvvKrx7WJKO3aq8D1X/NKJfqGibJwBLvFMks
	UrZ7ncCuUXnIoxgqiNX3M3Or3E0CFR77nJ3b2z3RXRpCH/08sabXvVcCo5OYa4/RFvU7MvrDTG0
	Gyo4ypmiKbND9Cn0Aevvj6KNge6eWte1HLeY8RN8z0jQ==
X-Received: from qtbkf25.prod.google.com ([2002:a05:622a:2a99:b0:536:53da:101d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:888a:b0:55d:2e32:fea0
 with SMTP id d75a77b69052e-55d76ad4b05mr604629111cf.67.1795970019526; Sun, 29
 Nov 2026 08:33:39 -0800 (PST)
Date: Sun, 29 Nov 2026 11:30:40 -0500
In-Reply-To: <20261129163327.893403-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129163327.893403-1-willemb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129163327.893403-6-willemb@google.com>
Subject: [PATCH net-next v2 5/5] net: remove unused net_device::min_header_len
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, elder@kernel.org, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

dev->min_header_len was introduced in commit 217e6fa24ce2 ("net:
introduce device min_header_len") for dev_validate_header() when
header_ops->validate and the CAP_SYS_RAWIO bypass could accept frames
shorter than hard_header_len.

Now that dev_validate_header() and the remaining workarounds in
af_packet have been removed, dev->min_header_len has no readers left.
Remove the field from struct net_device along with its remaining
assignments in ether_setup() and loopback setup.

Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 Documentation/networking/net_cachelines/net_device.rst | 1 -
 drivers/net/loopback.c                                 | 1 -
 include/linux/netdevice.h                              | 2 --
 net/ethernet/eth.c                                     | 1 -
 4 files changed, 5 deletions(-)

diff --git a/Documentation/networking/net_cachelines/net_device.rst b/Documentation/networking/net_cachelines/net_device.rst
index 7620d3fcb8dc..f73ea0069432 100644
--- a/Documentation/networking/net_cachelines/net_device.rst
+++ b/Documentation/networking/net_cachelines/net_device.rst
@@ -46,7 +46,6 @@ netdev_features_t                   gso_partial_features        read_mostly
 unsigned_int                        min_mtu
 unsigned_int                        max_mtu
 unsigned_short                      type
-unsigned_char                       min_header_len
 unsigned_char                       name_assign_type
 int                                 group
 struct net_device_stats             stats
diff --git a/drivers/net/loopback.c b/drivers/net/loopback.c
index 1e6d1b7d71ba..6fdf00c223b9 100644
--- a/drivers/net/loopback.c
+++ b/drivers/net/loopback.c
@@ -173,7 +173,6 @@ static void gen_lo_setup(struct net_device *dev,
 {
 	dev->mtu		= mtu;
 	dev->hard_header_len	= ETH_HLEN;	/* 14	*/
-	dev->min_header_len	= ETH_HLEN;	/* 14	*/
 	dev->addr_len		= ETH_ALEN;	/* 6	*/
 	dev->type		= ARPHRD_LOOPBACK;	/* 0x0001*/
 	dev->flags		= IFF_LOOPBACK;
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 930899a7a577..2a1b3f48bed5 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1929,7 +1929,6 @@ enum netdev_reg_state {
  *	@max_mtu:	Interface Maximum MTU value
  *	@type:		Interface hardware type
  *	@hard_header_len: Maximum hardware header length.
- *	@min_header_len:  Minimum hardware header length
  *
  *	@needed_headroom: Extra headroom the hardware may need, but not in all
  *			  cases can this be guaranteed
@@ -2292,7 +2291,6 @@ struct net_device {
 	unsigned int		min_mtu;
 	unsigned int		max_mtu;
 	unsigned short		type;
-	unsigned char		min_header_len;
 	unsigned char		name_assign_type;
 
 	int			group;
diff --git a/net/ethernet/eth.c b/net/ethernet/eth.c
index 39aab0f8035a..db39527d4704 100644
--- a/net/ethernet/eth.c
+++ b/net/ethernet/eth.c
@@ -330,7 +330,6 @@ void ether_setup(struct net_device *dev)
 	dev->header_ops		= &eth_header_ops;
 	dev->type		= ARPHRD_ETHER;
 	dev->hard_header_len 	= ETH_HLEN;
-	dev->min_header_len	= ETH_HLEN;
 	dev->mtu		= ETH_DATA_LEN;
 	dev->min_mtu		= ETH_MIN_MTU;
 	dev->max_mtu		= ETH_DATA_LEN;
-- 
2.56.1.839.g22a8290db9-goog

