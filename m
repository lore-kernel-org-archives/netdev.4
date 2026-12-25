Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227185;
	b=XxudMKSeswUUSyp5A1wmkCsBsLS3v5lQfM8gWeU1s5H94zkoVGupg+NwA0uNzPBi5ezR
	 aNBXBRkjhqYAgOoYYHjJwrxcWHPiTO0xg2bklqwDgVyA8O6vTDTUy17d1oOd/uYHkoank
	 CSzJTjjYv81Eusl4VTpLoyQ2VaVvFvfE81y+ESGXTW2KMAAz86vKt0yhIwr8dvUR4GYwW
	 nKQZIYn7PfyLzqidwtNTWsTEkbiQPHB+lxpfgvxuwCaJFX5MC3CBfHxWlTCa99M5V7UDL
	 hVeXfqs518xBTGZ5fVD1H46wJqhlMpmVQvyl9v7H9fIGr6bkWouMHJf2h4ZC2IfPebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HFE9Wbjp6wMQFYcYSZPqdQByBn8Z2J4rz1y55fis4N4=;
	b=4aH2NKk+cZ2M1a5Ws6aa020kkejZu1hxmAvdk4mGsufNc3PD7a3o/EEGkUToytaAGm8v
	 sRdtu8zmjeA/syJ9TYzwSfQM2+NBNT/Rnm+IUEu6rXI+I/90pn3D7IPyujHGoEbwL+lzS
	 Ns8ZiFlpw5Eg+tIYKmZGPSljycv8JSMlLZP9SvkWRTWLt7683/ErACy4qBpBHT0X48efl
	 i90Fz0DoSonnHO+I5MUt8njp20rqtBVRaeLktglbqT/YANLSbWUnlCELiejaPGv3KiN31
	 ufwhRnrMiPl+9ze8ClCYdVFePZwGt7AT2nfJFJKFq5DWZmu1Ay9K3PR18jz018QzSaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cca20jfH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482DD606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 19:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cca20jfH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8459289eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 11:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227184; x=1798831984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HFE9Wbjp6wMQFYcYSZPqdQByBn8Z2J4rz1y55fis4N4=;
        b=Cca20jfH87GfzbakQdpoTHDPjjBIC7xGoyEM5FCd8do8w9mE7IVzqaazWssGLNQWeY
         ByrBYZL23jaBl0HDhNeXltMONFf6x5RcOSBK23IJ6ZM0wE+++zGlBLcWky8g2Pu6ixyo
         9AP/TTvf8hK/ivDe6Lsf8knESIejbRL9wR067CBQjVW5I8LiXG3cbHkef+JAx7Vg9YHU
         wIZLNDKInNIh6FJKamslyQomMlfcKsdAGATVBML3zX7CInQEXALWfujl5PxRc5522a8n
         Enq1Dn6ciRkwqJgPUhajKDimCjGlJE7uBzDVpJxN+oHpbwMhwijXfEVUgc0POCroeR0w
         yJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227184; x=1798831984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFE9Wbjp6wMQFYcYSZPqdQByBn8Z2J4rz1y55fis4N4=;
        b=w1v/Ad6KtQMmoo6kSRyyKFn/K2XqrE4+4Vs8QevoOeLNRcyNnN8muaZHQp3TvSpx9c
         nomZN++0kjdO3N5bmVBU9B868IH14fObSFE2DTVT6y9NkwQDigQzMKh10erfM0xTaSbd
         h//JOilvmW0xP3Vdf43/8G77Oizw+YOENxm4evTdsbUJSB6iVHdsJu9s1mmN6ZOWCIxJ
         5uJ0S0weu3ptgi79qSptMSTKmesDHAgGZGbWuk1fkQrcv1Kp6CNrESiiufSxQF8botg2
         zi+/p+La7IchiUJpVVm5lY+oozjqeEaIw9xjN9XYaPsBnNjGrZEW14ekl4T55D+bDGTi
         PyQQ==
X-Forwarded-Encrypted: i=1; AL+hErGTAZXv4NDd+jBSjIKu20oD4heemXCgYEpnR21tCozn0T4sVy4Qppk1vu5PF4QG9ZHplLv8ynw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxo+rgY7CsET1wN8XxQHO/dDfZG9PN7aO+cB44mtK6E8Jd63F9
	3b3DrTBM7ZDagL+lY1XQbNmkV7y6wFRkLaQvr7CUhScaRhKz58gGd24=
X-Gm-Gg: AZFdTZe6jxDmtJ3gJNA1t4OqQv1csCZMFzbaJ3dRV2H8KLs5du6zQN/C3kFS5HwSQ2W
	/AmTJ5ddjQ/rPWhxVaPyna42tJ7xbb4M/oSO3vX/dY+szo7ljn1RYeq8QpeY+PxL2RNZ3O+Q4Ts
	Ok0AdI04XVftQDaaFPNGRZ9GsShD+plztGBJRLBkgyOS8UVXMM0p2bksiKVGrKLQPK64XbcdwId
	bJn4Y7HWWrGV+F1/KwXTOAwU5WSpI1oeQzrBqGBX0z8p7ROLr0m4vxURm5vNnxszKmrXgGztZzL
	IJUStyL66Shc+rfVgUEljANLZyNdCHRjRyqbpTnsOYOgeJ8aECXW9l3VFGpQyCX1NclH+gFPd/1
	+8Zqbp4J9nhXu8MJzfTyBqTL7VVm4az0qUUums5YeyAPOot9jFrfX1p2azuv8FXUDmrG0HnFOfZ
	9JhWlojyvQ7l0SRGnTfOIPBZHScwD3aTMbR8RztOll8iMMsio4Y5+nkClTLafmxpDtvQ3v4AF7p
	BgalOVxfnDFysTVDrISRATHSvYDoir7CfIxdvvQ2K6OnsFxmgBNprZ6F95dIY+RRj8QRHV6Fb4J
	hLMlZD4w6rQWWbnyurckQZm1CdA82w0pIf3bqfU57F81VUp2Swzz05AnImQfe6BBdnDr2DAlZ3i
	rzrj2HpzCivCB
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr17539413eec.29.1798227184120;
        Fri, 25 Dec 2026 11:33:04 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm17430546eec.27.2026.12.25.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:03 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] netlink: don't let a socket filter trim broadcasts for other listeners
Date: Sat, 26 Dec 2026 04:32:59 +0900
Message-ID: <20261225193259.969893-1-malhyuk97@gmail.com>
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

do_one_broadcast() can hand the same skb to more than one socket:

 - if nobody else holds a reference, the first listener gets the original
   skb and later listeners get clones of it;
 - if a listener's receive buffer is full, the skb prepared for it is
   reused for the next listener.

sk_filter() runs before that and may trim the skb, so the other listeners
receive a message cut to the length the filter returned. Any user can join
the rtnetlink and uevent groups, so an unprivileged process can truncate
what root daemons receive there. With a filter that returns 20 and a full
receive buffer, a uid 0 listener on RTNLGRP_LINK sees

  recv 20 bytes, nlmsg_len 1496

for every link change, and only 20 bytes of each uevent.

systemd-udevd (v255) drops such uevents ("Invalid message length (20),
ignoring message"). With a uid 1000 process doing this it handled 0 of 6
change events in a VM, and 6 of 6 with this patch.

Always give a listener its own clone, and don't reuse it after a failed
delivery.

Tested on mainline (19ccdec18fd3): with the patch the uid 0 listener gets the
complete messages in both cases. Also reproduced on 6.12.123.

Found with an LLM-assisted code audit.

Fixes: b1153f29ee07 ("netlink: make socket filters work on netlink")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/netlink/af_netlink.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
index ee573ba..ad27065 100644
--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -1476,18 +1476,9 @@ static void do_one_broadcast(struct sock *sk,
 	}
 
 	sock_hold(sk);
-	if (p->skb2 == NULL) {
-		if (skb_shared(p->skb)) {
-			p->skb2 = skb_clone(p->skb, p->allocation);
-		} else {
-			p->skb2 = skb_get(p->skb);
-			/*
-			 * skb ownership may have been set when
-			 * delivered to a previous socket.
-			 */
-			skb_orphan(p->skb2);
-		}
-	}
+	/* sk_filter() may trim the skb, other sockets must not see that. */
+	if (p->skb2 == NULL)
+		p->skb2 = skb_clone(p->skb, p->allocation);
 	if (p->skb2 == NULL) {
 		netlink_overrun(sk);
 		/* Clone failed. Notify ALL listeners. */
@@ -1523,11 +1514,12 @@ static void do_one_broadcast(struct sock *sk,
 		netlink_overrun(sk);
 		if (nlk_test_bit(BROADCAST_SEND_ERROR, sk))
 			p->delivery_failure = 1;
+		kfree_skb(p->skb2);
 	} else {
 		p->congested |= val;
 		p->delivered = 1;
-		p->skb2 = NULL;
 	}
+	p->skb2 = NULL;
 out:
 	sock_put(sk);
 }
-- 
2.43.0

