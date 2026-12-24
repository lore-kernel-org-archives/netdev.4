Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798141383;
	b=fi8c0AEPaBKLNXz25INCba72vDLqCue453Tcqy9ceuZGbN2XvDeDYRyUb/0QqGe80bUj
	 Kxaa3u/woETQHP8MtaBMqV+KbYNntF9WPkguM7ESdWEy+j/ljdMz8aex0aGVhFMltZOgQ
	 gehMJjrJPBSXlzGhXfwUmDorgPkP/Xnonacf6eKpSHOsb9WDe7E5C44jnmxZ9XQSrlh8Q
	 G+1d6lIbZ8+UikQtDuwZRgtTIEeV4PIfiDmNnDt1tVpIY4BLDz1mCpIIFn+fsef6D4ECC
	 JnmY8f/RVwGdVoGJ6B7bxKeWl+AnR1V4AHbbR+bP5KeJuuJ9+7GtyRIdrjwqLaOOv1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
	b=vEUlTCHnAdxYufGlQMWfmje7tJ0drOUE/mNwCCQQ4G6I7fSeaT9H8maHYa5+wlN1HPhj
	 iDm2PZTpLDpG/5dM6rm2APSifA7RhgCBKha+mbCH3qW8xDVjlelJdQggFu/0mpK31lKqG
	 OPc04GS1yFmXzDJ2ObFu6gr/zn1HpPJYjM6DzEiqD4bGDyN+IkamilxarN4JxyLq4ESuw
	 CWTeEdWUkU+3wl+wn4nRarqY6HHGVechKY/8sXeR7srCXssPHiSAlUx5m8uzcpE2ke8+e
	 Tv/FoW240GV8vJEUFPSWTafTQmyu2HQSZEvpUOOaP1maf57nub7K8fp+1FpyUw7eOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nRErkFkd;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAAC606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nRErkFkd
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso1479554eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798141381; x=1798746181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
        b=nRErkFkdeft6iV5P9E+kNAU7FrKSZ6hu22hSwEL53FnMv730YXfumuGkl0o4nEkn0N
         ev60rg+8wBYtmbCh8fivw3sKZkbE+foYpTluiZZHBFhfW1BJNa+toovH9HTboT3/mKSS
         sugSu7HJM0OjZ5AUyqBUqtYmfNIkWNzHZRdddFV0Sie/d1k8Ylq6tn+9joI9tJy+67Jx
         aOCMyhqIGMv/JAlnxLEDA7RJyN1Zj3WLjvq32Evw/VujptpEcA4Jng5BWHFuUpJUIkDQ
         4dkSRux9xXrWoh1vMxOCNsTS0wFaFMJbjpoSncMMp19gsHyejRW2tK8zofu3qzHwDEzV
         /0mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798141381; x=1798746181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
        b=MOxGTpVU4qnq6puQRRRRy8mW9rH8mXNscilVkOfdebH0fgkFxO/blkS1OctY1eROIh
         xlRKn6jdYecpSiSPczObGzIrwseXleLYgOnXeXKpyb7wWo+Xl3s0ASJkxUikF6S+1dTp
         K8Q8v9BBSPTAuFAhDslwejVgdpa08dmFBTEU+Rw+LO/xXXrjkmF5tNhKjMJIaV1rEAlg
         PFfVF2JjtX+zZbGL/m3i+Qt54gbj7Fkpt3By4xm4Lo/iWDt8aCT/aR27gPrumqzFQD4K
         REDUP4u0tgh8Ys7Q21C0na+3PrBf8j9HnByPwECLdIuCbs8RMabABw+RuKTdJdDE3Les
         FHpA==
X-Gm-Message-State: AB4q+uFsjhVPGVqZZy2za6vL9DuM1NJ8sLPabdIwMhTpj6XDzRMMmXmJ
	kdOwrB/46w5GLcJExDFHvisX6nW4rU4H1UxI2dveeno4G/HHBB4mTM7X/Vnmob8ufQ==
X-Gm-Gg: AZFdTZct3217xMHbGxknDbf9AyTVrTD7hrdykKF65ElaDvK8BoAI+qDrOLG/NnLXxl5
	YKTAalN/SQcDmjVpwGt7nav84+Y6xixEMsM/PzYy9AwjjfJMTR/qNhXceqr/1j9YVmQTWXZS32N
	roqVbDvOr5KFmvS3MPFef/mVOiZ6rhGy5xENq2fYSd+EGwJLsuISofMdxMzp7sHLD/QWTi5XUHy
	E+5A/XtbeoIAlJ+LLbFHmcXx3LnlcgfF4uKjhmbuWNzr44t0fdMXmpmR6xG00VMXpytUd9QLqI5
	mCv9xMNrGyM3kn/wTfHVcLcg7+XICrWi81mmePqCwCRbjr/FZvfYi9KzDPBsc1xjoi4cGLNCAzf
	a+YabNKVjtFHzRbtfobnpxO3OGL9Jq/KSG8Q94foDvDARidKP+PnvMbsKR3gccjhu0XXKRwcnHA
	LpOVlwzi1klo6p2C8I9nT5dFSMZTDrMQAvyzGs1ycvSK43OrSlkb6Sd963lbrgvn2vKBUSDvuCM
	itakSjGQqdiqdfy2yiaMAbNtihZg5mAuOg6v2Uiz9Qpr3e4Ca/YF8Y16d4wxr5AApUyIJI0nDum
	3AA7eWZZQOBkV+mg2wCoqyykD63U871UtutWMpI8lS2TzRBn6n9yszOBOn2umEpcG+MKvdtptHc
	ip0WXuWVVS+s=
X-Received: by 2002:a05:7300:5383:b0:38a:cbdb:36a2 with SMTP id 5a478bee46e88-38b277cf0c5mr14000502eec.24.1798141381286;
        Thu, 24 Dec 2026 11:43:01 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm13115931eec.5.2026.12.24.11.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:43:01 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+300a988eece0cda0@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: do not let xfrm4_transport_finish() return -EINVAL
Date: Thu, 24 Dec 2026 12:42:59 -0700
Message-ID: <20261224194259.3815118-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

On !CONFIG_NETFILTER builds xfrm4_transport_finish() returns
-iph->protocol to ask its caller to resubmit the decapsulated skb as that
protocol.  The IPsec protocol multiplexers in net/ipv4/xfrm4_protocol.c
read a handler return of -EINVAL as "this handler did not take the
packet", and EINVAL is 22, so an inner protocol of 22 makes the resubmit
directive indistinguishable from a decline.  The loop then passes an skb
that xfrm_input() has already consumed to the next handler, which reads a
stale XFRM_SPI_SKB_CB() and dereferences an attacker-controlled offset in
xfrm_input_state_lookup().

xfrm_input() always consumes the skb, so it must never return a value that
means "declined".  Skip the shortcut for that one protocol number; the
packet is still delivered, via the xfrm4_rcv_encap_finish() path below.

  BUG: unable to handle page fault for address: ffffed102419c754
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 1000 PID: 199 Comm: exploit Not tainted 7.4.0+ #32
  RIP: 0010:xfrm_input_state_lookup (./include/net/xfrm.h:2008 net/xfrm/xfrm_state.c:1258)
  Call Trace:
   <IRQ>
   xfrm_input (net/xfrm/xfrm_input.c:595)
   xfrm4_rcv_encap (net/ipv4/xfrm4_protocol.c:84)
   xfrm4_udp_encap_rcv (net/ipv4/xfrm4_input.c:168)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2461)
   udp_queue_rcv_skb (net/ipv4/udp.c:2501)
   udp_unicast_rcv_skb (net/ipv4/udp.c:2650)
   udp_rcv (net/ipv4/udp.c:2727)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207)
   ip_local_deliver (net/ipv4/ip_input.c:268)
   ip_rcv (net/ipv4/ip_input.c:623)
   __netif_receive_skb_one_core (net/core/dev.c:6504)
   ...
   process_backlog
   __napi_poll
   net_rx_action
   handle_softirqs
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: 3328715e6c1f ("xfrm4: Add IPsec protocol multiplexer")
Reported-by: co+300a988eece0cda0@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the crash on a stock latest upstream kernel.

 net/ipv4/xfrm4_input.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/xfrm4_input.c b/net/ipv4/xfrm4_input.c
index f6f2a8ef3f88..eea188b74e18 100644
--- a/net/ipv4/xfrm4_input.c
+++ b/net/ipv4/xfrm4_input.c
@@ -55,7 +55,7 @@ int xfrm4_transport_finish(struct sk_buff *skb, int async)
 	iph->protocol = XFRM_MODE_SKB_CB(skb)->protocol;
 
 #ifndef CONFIG_NETFILTER
-	if (!async)
+	if (!async && -iph->protocol != -EINVAL)
 		return -iph->protocol;
 #endif
 
-- 
2.43.0

