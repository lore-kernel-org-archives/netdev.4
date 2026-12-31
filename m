Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703214;
	b=VE9ydAU0OJds/w19OYAXIlkFMExMHEgNunSYY8AFbw0D17aC+1xLwN3MCNiCvb4+k2vn
	 X+zX/tJL6hMweOSyrDERpi2wQ1iCZLcHOLeeR0HY+k7CuSdx2PyDAtxBdIfGhn/27ilR9
	 whYl7BFSWc/CSTQGxh8DXkQqPWwcW3prJmVhR/jCXlr9PZJoKm2TJpN+fUIndfBMK+HKF
	 mpnrTIf9HnBMAO6FkuT1XG/vIsoReNjNYo8doeR2BVQEISbHsfIc+n8eHNc5WZigD/R8M
	 5uH93XeRdhrphgWsyIbjK90Ihj0bbbp2eTIVxqtqMJYISRLdus29Xb0PV+z/eaPsyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PbMrEan3pv6kZNXGXJCzxlKJzoQJHtPe27llY715ZNQ=;
	b=qnH6KLZSazRPVS8BA5/jbVuJGLgecPpcoXo5SwRaiR04kba7j7fUmtUxiSK2Sv8bxNTJ
	 XeXTLDIAQunq6pc24+kfJ2s/MH6NGuSb+ne8xgSpcnqH9NWKjMrDqRWZ6v6G1k4ukzZrE
	 0vdYe6TOsP7fM4v7KKWR5LvJ20J+IYn/RqGh/S3GBuTJJApgx/J7b1+Wk81b6Y87Yn31v
	 RDtptgUzzz0tBfl1yOypNkjyXDKjVJrZUujSEH5RU2ADQble8mV2kgZsJb8Co+AfcWnDz
	 11vWw6cyWH1EZC82zExk0F6b+9vSmrSND/G0oN3M106O4txU1IuUdPWq2b6nAZFMCCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="droxTTw/";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9D6606A687
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9D6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=droxTTw/
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3589311a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703213; x=1799308013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbMrEan3pv6kZNXGXJCzxlKJzoQJHtPe27llY715ZNQ=;
        b=droxTTw/3yaOZ1ZkniJsr4khS8tzYquQhEeqYI99ZJjVyi8m9y3c7eTa7XH7kG0aZ8
         nFHk1LNMm/N/miVhwXpbW4jwSfXjWaheLhHsjhXg0ejcvTJZFjNyFb3xY/eC36Xc5Gvb
         wuREI1bts2RPtCcFAqIfX/Fc0ZohRYujFfj+RMFjM9RRx0lhEj7+UsJnm1NWzwnvyIt/
         cF7rQqdGej2AwZyQ241Fq1FFLZIecmDNZ12xmzV6Q2g3pE+iMUuQJv9MYq9tPYGr38IY
         C0s9B7tv9g4oyqxLp4I8PjMEIrV99BjYswTHT9Pstcbx2r365qtHdKLUbuZgZFeXqzBS
         +5zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703213; x=1799308013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbMrEan3pv6kZNXGXJCzxlKJzoQJHtPe27llY715ZNQ=;
        b=NPZ+oTSnQN2nvz131qWyAQ7aFx+lv+e74HHyLGbNCVC1E9k3xFfZgXHQLDMBIcnFTv
         EtJ65TSvqxOkJvkTajxxpqbs336kDSbOhoh3wi8KgzLB4H/bFOAZbJJYkz8bdZTVBf4/
         WGhvI+rKLPRyEWCqKfXsAl8JH+In9cUUmvBNlgx9E5Sh8SGLfnvKnHre5RCL7cRD2kb4
         kJIld7VHbz0OHYCZodaADUchxeeXSiFc7ShUZT51M26gl9zSVx4EBXhD5eGAmfCnfXIf
         yUYYJUzM+Tb2L99euhIcD/UEBGbmVbLLnQXNIoDXI6VAll17AT9sWLNX/p6UB/yR/m6b
         uOYg==
X-Forwarded-Encrypted: i=1; AL+hErH5TdXUpkfh3K/0LUpZOec+/P/9+U3oPCq0a5uCV0WKi/Ayf2dnLVTzNzBsyBU+kllx8W3lfiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2RWfYsmGIOSQOIPFqklQZJps0nwmrra5QbclnNqMr6E13Y7VT
	VeZHX/Y0/YBhd2gQ3U6DiBM82ldHNwTw1tZCjBfVdhb5vVL6dP3zuHw=
X-Gm-Gg: AZFdTZdsEkUQ4yTbNB9ZbQ8iRSRtJ0SR+RlVkulUuxlhuhp8EFowF+1HtLVDlZxlXHX
	8lvPjYU0c2T291+/X8x2e7jO5qL/ugNECZwmlo7fxVnlontaVCTuamOImbwyco7hkVMQ4FJ4aTQ
	FVcbwb6rZdLt6h3F/jLLpBr4siL+W7RrOVABGp3iOkx8jW1bnbE49lPyh0I06vXyTKMdecauJUa
	9aZzlevbC+nAr3OWU1tNMT8ndhUgRIKji0/Qa7vnJIDLPkvmwPshHeqbAr1MRwz2Dms7xgbnl3W
	dWcHgNG5BOinr9N/XbydwEBNrIJhg8DM1nEn9LyKcNsk+uQlGOZCeQwb+AzF2xOnaez0Hy7r+q/
	ryM53SQFKsbAY/Txhp9nb1US0/xc7ztPEyCqUcNkEfFNBcBMWOIlIoAScAIfiYzSL9KQTLjLcU7
	q3cXiOT5JDj5P8w6LQcQwBXSb4BG0ZXQCKQkKgeHiZ4ZB41YaWaaQa+Zc8mIjhW/qD5CUCVp9AG
	R87k9lbDR0HBepu9u4jzVcW7Wg9m8f+y0sHCGwipCTk99ZzBeQGEso7UQH1EltFoD6DLQzxQz2B
	revukvMbMsqfLxDKMljdvs6B0YZjEbQyeqBanrUlAIguwM9fDFvQlHDmn6E/HWSoOdTeibiWg62
	dlv/uYipDJiVH
X-Received: by 2002:a17:90b:3d92:b0:3ba:3145:1892 with SMTP id 98e67ed59e1d1-3bbbb48b26amr20772627a91.12.1798703213084;
        Wed, 30 Dec 2026 23:46:53 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm32789814a91.3.2026.12.30.23.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:46:52 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] netlink: don't let a socket filter trim broadcasts for other listeners
Date: Thu, 31 Dec 2026 16:46:45 +0900
Message-ID: <20261231074645.2739675-1-malhyuk97@gmail.com>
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

Give the first listener a clone too, and don't reuse a trimmed clone after a
failed delivery. Run tx_filter() before the clone, it does not modify the skb
and a rejected listener then costs nothing.

An unshared skb now needs one clone for the first listener, where before it
needed none, and that clone can fail.

Tested on mainline (f69035c81d74): with the patch the uid 0 listener gets the
complete messages in both cases.

Found with an LLM-assisted code audit.

Fixes: b1153f29ee07 ("netlink: make socket filters work on netlink")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2: run tx_filter() before the clone, keep reusing a clone that was not
    trimmed, mention the extra clone in the changelog
v1: https://lore.kernel.org/netdev/20261225193259.969893-1-malhyuk97@gmail.com/

--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -1475,19 +1475,13 @@
 		return;
 	}
 
+	if (p->tx_filter && p->tx_filter(sk, p->skb, p->tx_data))
+		return;
+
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
@@ -1497,12 +1491,6 @@
 		goto out;
 	}
 
-	if (p->tx_filter && p->tx_filter(sk, p->skb2, p->tx_data)) {
-		kfree_skb(p->skb2);
-		p->skb2 = NULL;
-		goto out;
-	}
-
 	skb_reset_network_header(p->skb2);
 	skb_reset_mac_header(p->skb2);
 	if (sk_filter(sk, p->skb2)) {
@@ -1523,6 +1511,11 @@
 		netlink_overrun(sk);
 		if (nlk_test_bit(BROADCAST_SEND_ERROR, sk))
 			p->delivery_failure = 1;
+		/* The next socket can use it unless it was trimmed. */
+		if (p->skb2->len != p->skb->len) {
+			kfree_skb(p->skb2);
+			p->skb2 = NULL;
+		}
 	} else {
 		p->congested |= val;
 		p->delivered = 1;
-- 
2.43.0
