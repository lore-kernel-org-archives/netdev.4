Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785670;
	b=BeR4mB3qgcGW13ZG4UROEy0V/u8r5SPTNl1oy5fflOhcj8yXBQaOS+JZF0DG7mN22Ybn
	 Kgl3VkTmmQR0MHeWilqNnrg+WsPdOEYPHgylRxxYmsnVd7F7zB0JpfL6ogfpThZtGrn1u
	 tj4fM9mqthiqiyI8DAvctl5vdI1tcPEYY1EXeIu84WNnIqYz5PWdrDHoewP8QcbSnZDJ9
	 8p7xy9kI76Uj6xPcZLX9tbYgc/if/tDL5QwTAVa2YW5O7Y3Zuqr/7MXwIb5elJvvo8J9c
	 JC9apyCppswIhWDAsFhvoClOlarjJvhBKDrv8c2lp6whmhH2wySzc0XkyxMMc5rQ5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2RHN0BVpjy6RmF6vCSVCoEc8ZXdIpLFDF9CrDWyXl1o=;
	b=TsOPKlBMAPSDHM1b4dTWeQ30UVwplWNsO/xKIW5hHt+LaOjfvxCBb037ByCsVXuO/O+G
	 pREM1utdVdiTZ2o2Ej+YcizYJ6lddp7vxcnL2i2SLWY9DI7N6udCSAd2HfwMSxyNAPZvN
	 mtcMgyF/SQhN9ZB57UI3U38Rm6Xj/tiV3PUM2maMnTs0APunowN/RqBTtCdpJqbQUHmks
	 vkqPoas+a88XcsP3WWrMlgPHAOQxHtAbRmY6vbNNmv5PAzt/lXLq43WbmQh6VXkDqfix7
	 hK0FInWJZQL3i82sZ16bWin9W6O8zhoyI04rfpZ4AcjCEIK5yMBIXuM+H3q5F7qU8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BIRrIx+g;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B90606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B90606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BIRrIx+g
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso444176a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785669; x=1797390469; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RHN0BVpjy6RmF6vCSVCoEc8ZXdIpLFDF9CrDWyXl1o=;
        b=BIRrIx+goqZU4r1P2DaRUNz6+/U0zznHna/uhBC3C+Pgq+DIUl1O7i27lSE3dC2qfc
         dz/RugyDSVq/mVtD9g1t6U/Zcnf0L0AEtqmwE9W12/kPK2Xeab9FCxmC+FynzSnHtXEE
         UNxDghw2R8JLMqu+eGXasj8DXwmfUNI4GKTpfsWsAvC0zk+CobiSBE5H9vhBnM7zk1O2
         M4IogY0z+Ic7VUgttNMXuWZqOgpsUR9BX0cGU6RBZjHASH/JjDeJr+BNIcYd7E/FKvaP
         4/SOolb4NUm+7isil3ln75iBmyOJGiqG1Bn0CvbG2JrDQeYwKM4O+S5xH8yKFtPivoPk
         4zWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785669; x=1797390469;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RHN0BVpjy6RmF6vCSVCoEc8ZXdIpLFDF9CrDWyXl1o=;
        b=OVjPUMXuWC58Bo5BgKm4wWm99QsR5HeaydkWT29wxaw91vgO/1I3uDpwI5djHFh9Q2
         iEzzhS3tw/I4Oy4dADZXVgJvZ8Rq8TVDVTlH0hSurbBmMTXoL8AArLDjAbRSA00s7GQs
         Zd80jrtd1S7a+x82SgQbG6jkos/+WoUPXcn8M2mUbb0Cmcb2AHt6/EvThtv33+Tw6Jcs
         Ywtk7zKwySbZ8W2sCVztVf7wc9L+FLItd9GLYOEt0pZ6/N37mZuF8DwmQW82Tj++93YH
         +GB5m6zXOTZgqBNYYjEeW04ivEYr/NR8oyNKYbGgwwCJYQ7a1IqFUADgO8oUnqCjO9Kc
         eB0Q==
X-Forwarded-Encrypted: i=1; AL+hErEOAy6jkOAuL0CGEeeIaJL6nseQB5YP4welDts0ceV/SSxO5gjrUI8mkuD17+OT2L2TMTQ99dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtmOfb4pTc/7iWBXUkjaKBAGz7kUI8ZfaVgoQzHFgCdO4C/If8
	iSex8SvaIKEoOjyr+RumOAFp06DYez8QeJxha6Jh7xcLJMzz2eu/tjNFAbB76MTnubhr8B9fpeG
	J09WJKQ==
X-Received: from pjgg5.prod.google.com ([2002:a17:90b:57c5:b0:3b4:d24d:f77f])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3b4b:b0:3b3:c00e:56a7
 with SMTP id 98e67ed59e1d1-3b86f6dc605mr1516278a91.42.1796785669098; Tue, 08
 Dec 2026 19:07:49 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:17 +0900
In-Reply-To: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030745.2198852-3-kuniyu@google.com>
Subject: [PATCH v3 net-next 02/10] tcp: Don't call get_random_u32_below(0) in tcp_plb_update_state_upon_rto().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>
Content-Type: text/plain; charset="UTF-8"

Even when net.ipv4.tcp_plb_suspend_rto_sec is set to 0,
tcp_plb_update_state_upon_rto() calls get_random_u32_below().

Since the cited commit, when get_random_u32_below() is called with 0,
it falls back to get_random_u32(), which results in [0, UINT_MAX].

Then, plb->pause_until is set to a random value, which is normally
cleared in tcp_plb_check_rehash() while tcp_plb_suspend_rto_sec stays
0, but can pause PLB unintentionally if the sysctl is raised later.

Let's not set pause_until when tcp_plb_suspend_rto_sec is 0.

Fixes: 7f576b2593a9 ("random: add helpers for random numbers with given floor or range")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
---
 net/ipv4/tcp_plb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index 0cc14cf41f8a..d101a424c444 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -100,8 +100,10 @@ void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_state *plb)
 		return;
 
 	pause = READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * HZ;
-	pause += get_random_u32_below(pause);
-	plb->pause_until = tcp_jiffies32 + pause;
+	if (pause) {
+		pause += get_random_u32_below(pause);
+		plb->pause_until = tcp_jiffies32 + pause;
+	}
 
 	/* Reset PLB state upon RTO, since an RTO causes a sk_rethink_txhash() call
 	 * that may switch this connection to a path with completely different
-- 
2.56.1.987.g2ec0ab4260-goog

