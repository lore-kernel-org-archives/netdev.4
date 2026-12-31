Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690483;
	b=BVZKn6q+XyT45aAcQ+4bMyQMcqibXya/Eor/WyiNyrRPdGKV5cpFhW++o5QrnTrCqfQb
	 QZJDYOV4adDYJppiaZFXrRKaXrZZSLfXnbr0/FxbSYttskZot2lQTJTul3N898mGJPU0z
	 nuH3DFIZq7hHs2m+HNhxf6EYJw04O9Kjqzjs8kKMP/twkB92Ad9+L81o1a6t5CbbV5yL/
	 atGTGY91ALzvtwtLkgxbX8B0dW+2EycrLrUHHFjEh5Yu/eJWosCwpHbI58pfn/eSKuUy/
	 5nlABeR7uEmQxPSJ5CgCc8h/fJKTUh4e18sjtfhQlA//YSHv01lcEXC1x5gMiWCS4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DPKF3WUVyCQBfyO2KN0iK+d0f/p5R6gUkPg6ummNimg=;
	b=m2qm+Gcy1SVM6MnwmhAoY3rtQv8ubdjXnc5LjmxTsP74t+yTrtAU9wr4zrHPtpY7TxId
	 58WC4F31mdsxW4ajK6KHX4X+f9kqi1bHZs5zjzp2g5KqfQ9i5+kARct42W2KOh9LZfzMr
	 Fn7HamFsAQwN06efiRo+FA4Oz6pHvbBZiJpia5kTNsp10z4jYOaq4ki7CP09+2ILvmOD+
	 aQQkbkiyB/IICHnvewMdk+Sd1wuSz05mnZf+aQq/pmNRWdmZQA7sCHweonESs1lmzPCvc
	 5W8rpDqQa2gAMN7P2GAVptL5jhCcJD53hx3ER2pQ71rmUr0epWGS7VB9Hg52nJ48q3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AswWUXHE;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7C7606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AswWUXHE
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820c83584cso6575517d50.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690482; x=1799295282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPKF3WUVyCQBfyO2KN0iK+d0f/p5R6gUkPg6ummNimg=;
        b=AswWUXHE3vdxK3TeQ9O6GyuFBssPBSN+uHgVlq9D1NPBwI2b9yZRLwc4hxECwdT1EK
         6yF0FsFaeOO/8VG+zwKMxu9kD/xDKRampIkf6pJVa1NfDwgqSvHroK/2lkM1d/kZdO8D
         Xqk3JoCQvyY/QaOf8cFMvdXPMyIfGZQO5iuyuEJpAlAPWoCGQt2Xs/cYWe2KEFPhNM54
         cXmIvYVOQkzGLg7UpSeO9unDRKudBFdmHlvrwUQyRTqXl3Ovxpvky6EJYxRH74pmoApo
         K9y4ZzOCoLPUEwN+uW2uJTxax3vteyOvUVuIYDM7A/5kUpos8iPEREGXIMq5GP8Fe+L+
         CThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690482; x=1799295282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DPKF3WUVyCQBfyO2KN0iK+d0f/p5R6gUkPg6ummNimg=;
        b=TH+HVcPDtsbZf/sh7jj/1QAmRFfAMyMQhGTxLwkzobktdGxt6xHQ6TqOijWeT4D01s
         35hYPI4XIgumkdHRqBnEoP40O7vUQ95AeBCqx5JTDr7mRvvMTg/+hAceJZqVwusLnNWD
         H8qeRNTpr5Q+m91vleYxU9ko4U0UgBGzBTWo/9PBV37iFhEuXcKJqWpOY3+trMHYzSQd
         OtLFW1Kht+pMr42iizPxV6z2+UunOiCtLBWGbGr9OTj48Fp+fvUjIQUwzOoWYxSk4NPO
         MKIUS1G7oDZw6PnXqxsgUTVZRtQzjTaJzr2lpZYIBh3K8oG9ncwK3wzH7btbJD3DiT4O
         KSsw==
X-Gm-Message-State: AB4q+uH7mMg14pDukU94ME4yIo7agPLZUfevizpNFeL5p0g39HGpXYcw
	64ruvd46UW0NWzXVu7TcZWYBoNf6hIaIiwuvDBaOLUhxLM4j1TEMIZ6VEyKLl1tUD2J1Jw==
X-Gm-Gg: AZFdTZfHVU5l6pRiluUkMRJmplb12pz7h4Kt+FK/6QkW46mdTTfLdH1yiyoGqc8Q9q5
	/buE4tfaPKmC0s+aGzifPcadLs85JCsAlRNLdjqKJE0aOL6a7A0XW6SYvxdhaFwORfzXRA5K9C4
	VXn6LYCtcf6KVo8kQCN5zvBCNafO2NpoDCjuYVaTxVvCTA7iUQf7Ks06aL4ztwSGZeO2X5a4oDS
	T+qs/d2K4E9LBdhNk9UzFRGvVmyU/81HNH2F8RYsFHMu0j2vH103P2wmbw+/07c6RPQ1bDMsD07
	lX7JdymFSQMfl2Fb0v61/dzocA9mdDbOwG/Ucd2tH6zlRbKkpjdGxVB5tt7IrCyFl+0KbNjdJ5h
	FOMIO5QVEg/O/fnT+CIQ5ps9bMW+qrq+/1vVpOcFevYCPLsWzmgsV3XX6CAeiZkObk3q/4FVM53
	LjQapxtICHS9EYFQCxBDN3mZldMajwJMoQNHJYYFXeOgffM0407nRWPmRv0ms8Vrz0ioQTLUjPJ
	/OzChRWldRyXL8vR/+Mr0TZJhBH6M339aUmXnvrZv3EeZR2hYQNe7dfXqKKwqEixzkIHQSjOadw
	GpOFnJZH3YEA6RNoakyZ6v/x796X6t4NjMwfyzM5eqMELuo83gEGehVZSpAlp1kuzQjkbht8iFo
	=
X-Received: by 2002:a05:690e:478f:20b0:682:1cb2:3e22 with SMTP id 956f58d0204a3-6821cb240ddmr4405390d50.87.1798690482110;
        Wed, 30 Dec 2026 20:14:42 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6818sm16646864d50.16.2026.12.30.20.14.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 20:14:41 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hkchu@google.com,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net v2 2/2] tcp: fastopen: do not queue SYN data above tcp_mem[2]
Date: Wed, 30 Dec 2026 23:14:27 -0500
Message-ID: <20261231041427.10745-3-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231041427.10745-1-juanagusnicco@gmail.com>
References: <20261231041427.10745-1-juanagusnicco@gmail.com>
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

tcp_fastopen_add_skb() queues the data of a SYN or SYN-ACK without
checking tcp_mem, no matter how much memory the skb holds.

The peer can send tiny IP fragments that each make the kernel use about
1 KB of memory to store 8 bytes of data. A SYN with 30 KB of data can
then hold more than 3 MB, and they can repeat it on every connection
they open. This is a problem on servers that have TCP Fast Open enabled.

Fix this by checking the limit with sk_rmem_schedule() and not queueing
the data if that fails. The peer sends it again after the handshake
because it is not acknowledged.

Fixes: 168a8f58059a ("tcp: TCP Fast Open Server - main code path")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- check the limit with sk_rmem_schedule() instead of looking for a frag_list
  (Sashiko)
- count the SYN data that is not queued in TCPRcvQDrop
v1: https://lore.kernel.org/all/20261227210458.69889-3-juanagusnicco@gmail.com/

I tested the patch on net c7e9456f54e0, in a VM with 4 GB of RAM and nginx
with Fast Open enabled. The attack took TCP memory to 3797 MB without the
patch and to 464 MB with it, with tcp_mem[2] at 383 MB. The data of a Linux
client whose SYN was fragmented on the way still arrived, and KASAN
reported nothing.

This patch applies to all supported stable branches and I tested that
it stops the attack on each of them.

 net/ipv4/tcp_fastopen.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index 3677d9f79de8..341b41d58f25 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -261,6 +261,12 @@ void tcp_fastopen_add_skb(struct sock *sk, struct sk_buff *skb)
 	if (TCP_SKB_CB(skb)->end_seq == tp->rcv_nxt)
 		return;
 
+	/* If the data is not queued it is not acked, so the peer resends it */
+	if (!sk_rmem_schedule(sk, skb, skb->truesize)) {
+		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPRCVQDROP);
+		return;
+	}
+
 	skb = skb_clone(skb, GFP_ATOMIC);
 	if (!skb)
 		return;
-- 
2.53.0

