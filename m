Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865093;
	b=n/lKk+SPDG/IsvFBVKFQhVCbUMpjMNnQwWD5xkqUPKep5iO4vSJCnHUbOnQx0inQKiV1
	 P5u5dEjfH8OO/iG8xTCjQValUwerZDb5OFAczeqqRJbSMs2/rY7v6TuJItoU6BIO+K1yA
	 ItzyDn4uI4PA+0kT1Ltuqilf1ie5G+6KymgANYE2CmLl9sQyhgWwrd320X2yKUcUreuhb
	 L6qjn/uHPyodFw1y7jz30SAQSCtELAwVQqjl68gRGuS0tbRDJkqR3fvVIalKDvvuoTmQe
	 FCwFqbIHdT2NgA7SVs7WfZVFqvQ0/hAWS0bar0Wcqw452fqQ11z1JH6fGE04/fZH/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aFsma3KWkuw2VJNx7Zh1hteUKLnoYTYt5Y/6MY4XUxo=;
	b=kCbPMoR0B8pSCwqR3y/SrccGzFqyvMbhgeACv7y9jY9WuTWE9SP98iYT7wyuh7BokWlO
	 CSX9VVxSxWSy4AV6TZ7kASPaMrcYx5U3BVCMKfQ6oFUbfh03niuVzyCCu7Itwy5vZ/ZzQ
	 wb30ccNBnoYdWrB5d0cPXSeJ2rYp7EBeVOwzLKONw3wcPsFBhPrBLoh4Qhyb+rxLTE1Bq
	 h6rOvG/xNBG+eRdZ3gcO4/eZW1khMEsYGFiJ1Qc78rjrETL6aVI3llZvteO0GAXAJAmWU
	 JnxRV+ZVDer0mxMi7xYkfgruK35Vcf8bfbIoY6UXKpabfs3cdXSkr3WO2a60vYJFYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3UPMLxv;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404BF606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404BF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3UPMLxv
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so124759a91.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865092; x=1798469892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFsma3KWkuw2VJNx7Zh1hteUKLnoYTYt5Y/6MY4XUxo=;
        b=h3UPMLxvLFu3bxyEMKG1zNTUQWpLUA6aGSrhwQYoqjd8vJeZjX5EkxaOE7kXdFTDdM
         5+9aFmNeqPMA3IBrCBEDs9QoLIblfotmZlE/EVmGagb+tg8a8V++JbxhIMhtJQWynidP
         F/M4PpBirgIOfw/X6rfLv1F02AeOfFAS8vb2OhzAb4LH4xJ2rPZ6LQM/FCLtF1XbMuVL
         szQMDHHk74WtLBPfFQk79EqqEy7WFhL78njr2Tn52UM/uOeXGXLjplLi93wCTjeUVlMn
         vAHectigyEe3VZYNBRe7yHXfbvHesyrxN/Bk8QG+1dJOjnYD8MPCugOv2xBP/S42Qdtk
         R3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865092; x=1798469892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFsma3KWkuw2VJNx7Zh1hteUKLnoYTYt5Y/6MY4XUxo=;
        b=J6zBi5Zk3QH4ZySXqS/LEQJWhXG7rfMKSh6A/By1FhOLRCFoEIr49xEDulY1UIEtT6
         Uoh5B3msbV5zzn8nNFQ1q5yEu2p9MYp3An1dsmeLRS1HkA5TcjElAkjc6zG7UyMTIiIn
         +Z5CBc0Xv0Z1KfF9rbWSskNaF37piCkya8ZXaD1HaNnMzYtiLo8whG0N5SXQxnCjuM7n
         akI1uvgJPNpDJRIYwCS0a2vBY5q62gt7RlU/PDF7R+39OeRMAFfGHeWShRKRMEQBBfw5
         sJrwX5z4GOFYum2WvakLziGi+gJdd2L0koSY4mJn647lNVM4YOPY2WfbHIbi6UG4z6Hg
         JuPQ==
X-Forwarded-Encrypted: i=1; AL+hErE6oIifcm7BjIJDMRyxOWtj4dUdYSLnH4+bogNUsrDU2BpHmEuodZ3YfWWmxff6s+A7UMaX8v8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4q4HZ8w+a0AObncXgfdNMJU27CbK+vymk9/yZS+Dd1jEgAlAD
	xhdbFb532cytHylc6rz4uTEboffRd9ylGFHhabmDGdMR5Ua2QKjD+zSM
X-Gm-Gg: AZFdTZcL8CwqTWHMbSOYt/brnORjsD9BLGJOCywPRVqJDKOh9MKqcu2B6sk/h1e/zbc
	KLT48DnXXUTg34B7Jr9GtxsapgBUrvRawsn7Az53t4P6jq+PnsWtlrNb5XIIbM803uQCZq2QGfB
	kuEwpi2k4MXzQu/cwmsdeEK8fAVgp9nxhpJ/PVMCclJ9pPrY28Ih/sXocNJmFixUaHdtiqXELlD
	eAd5legAX4OqgIKQecM2eLWT2eg/ZzkkJ5V5rHcRatkp3FLdV1dopYejzC5IYYEzpdbl4aId3Ok
	AkqyRQwFiVuymln8RRULGEZ8tFsQzwCOQ0p2imvSZS3vJF+GWBMbmVRNb/1p7/QNig/rl2H+WtJ
	c/ie1PeOoVZ0Vrobfs19NX0lGkq+e1LkksrgwiP67XGlqkVorT6FsmwOq1Efn48AXoiK0GFPf9j
	3ZJTnHQ+jQV68l6YcgnHkyt6NeBdEbSbTRXgISgCvxPA/ASfm7oqLMAKOmVfSqDrIwkVfL818TK
	0CNdOkmccO9LbpFYM029qon3WQB/OoumEfVVEm84AFb99bhQ2rvtfFCYMcQCfay6CBNzSb8gezR
	zb6ZPTHRoggEvkRjElJjoJAouLnM1RQme472luzQCgtFiWKeWxpg0jWhkqUHOyZm49GXL/RQjEt
	TcesNRihbYeoVJI+b/bE/y5u65VJJ5WnmP9jGlx1wUJpsriDrjSJzSOAehMXS+v6HOFyr0VZljP
	4f
X-Received: by 2002:a17:90b:4d83:b0:3ac:9669:8461 with SMTP id 98e67ed59e1d1-3bbada251cemr173301a91.15.1797865092445;
        Mon, 21 Dec 2026 06:58:12 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm48628905ad.9.2026.12.21.06.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:58:12 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] lapb: orphan skbs in lapb_data_request to prevent UAF
Date: Mon, 21 Dec 2026 23:57:51 +0900
Message-ID: <20261221145751.504-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221145751.504-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
 <20261221145751.504-1-sid753855@gmail.com>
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

When X.25 sends data through LAPB, lapb_kick() places the original
skb (with sock_wfree destructor) in the ack_queue while transmitting
a copy.  If the sending socket is closed before the LAPB acknowledgment
arrives, lapb_frames_acked() frees the queued skb, triggering
sock_wfree() -> sock_def_write_space() on an already-freed socket,
causing a slab-use-after-free in sock_inode_cache.

Orphan the skb before queueing it in LAPB so that the protocol-agnostic
LAPB layer does not hold socket references through skb destructors.

This was found with AI assistance and reproduced on v7.4.0-rc6+ with
KASAN enabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/lapb/lapb_iface.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
index 98dc392da44..30ae1b365f0 100644
--- a/net/lapb/lapb_iface.c
+++ b/net/lapb/lapb_iface.c
@@ -419,6 +419,13 @@ int lapb_data_request(struct net_device *dev, struct sk_buff *skb)
 	if (lapb->state != LAPB_STATE_3 && lapb->state != LAPB_STATE_4)
 		goto out_put;
 
+	/*
+	 * Orphan the skb so that its destructor (e.g., sock_wfree) is not
+	 * called when LAPB frees acknowledged frames in lapb_frames_acked().
+	 * Without this, the socket may be freed before the LAPB ack arrives,
+	 * leading to a use-after-free in sock_def_write_space().
+	 */
+	skb_orphan(skb);
 	skb_queue_tail(&lapb->write_queue, skb);
 	lapb_kick(lapb);
 	rc = LAPB_OK;
-- 
2.53.0

