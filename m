Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967978;
	b=X48nqXFo4F3BV0JhKff0QJVBoSMpdyXgYYjnIyoD/I8fqKBiM7okvATTfAszaLiwUJOj
	 06sM4HPJJAt0kzjiJIQd+Rmk1Oge7lHxdPE4ggK4KDgWKOsY/5mek+1jbFPmDrElmS8u1
	 WoKUYPjK371I8ti0iEuQQyFTgM9CLnFnn0LozxvDyFYR/3ZknREeGwweim51nMXEOosb1
	 Nh1Pte66tDXcrxl7EHmvysjTm+2vPmCrwmPm/U19k9ROE8RzD+0fcyYpo8XXyN5LAzpu3
	 RMeXi2nFJq3p0zBUAaBy4vazXyMoRYyYPS7qWxcwFbfB2yUft8FkiADrMDFncpMs9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JUWOzepS19/AjdQABze7iuNUyWAEaa2Ai/3RqmWEEic=;
	b=nKxj2yrtHQ8oBCFNyuETi8ke4vlDNOZB+SMO/uR4Jgn0CQ0zMkCjsVf2G6Yzh4/x/7Uq
	 hdr9CH+fuClJ86mIQGsI5ascFS3apMDG4/lYJr7TkbE2wKY/Kx9frODwQh0SlgI5ndgih
	 RlmVmY/K3NxK0/aXSz3CkkMbggLGE9YHJ9+S2zehcss086q88xsLffU/IANSr2jKDrIoY
	 FFlIqC9lE3/D7dNLa1NFu6FNyu/lBF9qbXPq/k3LDbfzkBg/4XX7xDT4x3PKGZzM9yeLQ
	 qFUe5bGctPDRTTcoxhP8/M/pDHSZ24FjtvSZaq12T7sxzcHwy53lmNvEh7mhQPjdxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQvD22Xv;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D329606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D329606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQvD22Xv
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4678761a12.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967976; x=1796572776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUWOzepS19/AjdQABze7iuNUyWAEaa2Ai/3RqmWEEic=;
        b=gQvD22XvMnl1AIesc/lgkFdBmOcTYJZni+hFU9dy6jNs4nLigfw2oKmX9lzECWa2wx
         4GmM0JneX5T2cEGZIIV2tMS5Jd8wdi5UHGOrg9Yx80HRLlSet4QxWqtnDyKd4CSkMjcj
         YK0gIyEn7rehHKBUlIRx46WnGfvlpNyVHO2DzbDlnUUun2RsKNufvbcVeXROh4vavkxL
         YoozSIKEAQtphyZ3qWYolO/2wtV5qgktLYNOvBI070OyMTXWnwbuiC7acOPdjUCOQzh7
         Q4HF20ewrj0ab2gzce0G7MjTm+J2AagEGAmGU1C5UPt96klY2x+AA8wyLIazvhiKGQ3/
         KHKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967976; x=1796572776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUWOzepS19/AjdQABze7iuNUyWAEaa2Ai/3RqmWEEic=;
        b=KVwfOni8sV74yEdC16fRsuQTmQjC1WpuHWXTwMv1joHcvSRWtzCr5+wbaltsWJpjac
         Cd1hfDmjbAHNJRnzeHYKh2R5ubfo/9DjZwGuvab5U90q4b0NZK+GWigqDuVoLKqNAy+O
         rHnkTT/JqnWn1uUvRe6E0TY6ZYUGazFD5M51zP3BjbRYJfY3SSjaKURva3YowXsw+IGQ
         6jQzX0Nq2pIgfDRvjYv5yh8jxx0YWhN6Hzs37dX8zdMt8eQLFGZZs9daur8Kr+eAbGGy
         I+yJ6n+phaiTBRxmJxS4YyY4VR4VO5KgsJSUQ2JvSHgtbu/o+b+9w+4hFYqR3JC3P3QF
         YdMA==
X-Forwarded-Encrypted: i=1; AL+hErEb1TxTZjsG3WKnji+jJnNBNaCrsbj+10+ctVgmpe9ELRkgsTar6aAG865rtNY1q1mkEDfKXpU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Uzlqd0M1ZPtPiZE9YNN8/df37Wy7hHqFOoDPKsFGi7dFMMJwg
	2Xm830Iha8tOT2KW8IsoolVWtkGSGhDiBLXREiVYRaGFa+7SnqAzl5Jd
X-Gm-Gg: AZFdTZdUn1+X2bu279HWjlnolzNoNdHwYKs4hwWt0v4tAc584sUvtW/RgVmgoxdApdF
	LD7YyxD+ngfymn+4ZZdw+VhQQmhub0MPG90Z62h20qLGHav9vvDUSSeQiaBe1T3jXr5ixVxpqOz
	OMjwfJXZiXfgxX7PyIklv05bNkPBYQyJH8eNa/EEKDdcDjhclp6HfKQHiVVud5BviVl76X7hg3W
	It/K62XQu5odIulWGbjCrE+IT1WYamKTHQuOe1FOmAAkPZu9gNLNDd8a1ibazfwXAQjHMSaEBn/
	wHULVAnmmgBDjX3koTtZuJY298whmPem02jzqKPhLl8Rbc4aJxN6J6llen34h4sCp+NeAQQnCh4
	EB1AIvlC6ASYQmQKGoj66Sf7QwZF259Wf0yrhy7vNfyc04TR8zVIw2GXUAgMXdDFSmzpepnG4/h
	2cUTEuuFcJ6suKL8wy2mmKCT5Yf2tg91u4U/+KI8JV0QB/AcMei+xrb1hi93aOgXSbmN2rUpTyB
	qjVgg9UMVyAvJoYVhw0Ymm2qFVCP8YTYCaH2SuACae8SHSSCPhcMV5Pau/Iw+lA1omTgFr/J6hc
	3Fv/lqxMpWqmjPrAkZiKPAVxD4upblCb
X-Received: by 2002:a17:90b:3f0f:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b41c925a7amr38221080a91.27.1795967976216;
        Sun, 29 Nov 2026 07:59:36 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d459:2e1e::498:15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm49798860a91.1.2026.11.29.07.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:59:35 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+fc3b1b923a16043b9d3c@syzkaller.appspotmail.com
Subject: [PATCH net] tap: don't take consumer_lock in tap_sock_destruct()
Date: Sun, 29 Nov 2026 22:59:30 +0700
Message-ID: <20261129155930.234768-1-ngocthang2710.1999@gmail.com>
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

tap_sock_destruct() runs when the last reference to the queue socket
is dropped. That is not necessarily tap_release(): skbs written to the
tap fd are charged to the socket, so the final sock_put() can come
from sock_wfree() anywhere in the transmit path, with BH disabled and
arbitrary locks held.

syzbot hit this with a macvtap -> veth -> mirred -> wireguard setup.
The wireguard tx worker sends the encrypted skb to a loopback endpoint
while holding peer->endpoint_lock (SOFTIRQ-safe). loopback_xmit()
orphans the skb, the tap socket goes away, and ptr_ring_cleanup()
takes q->ring.consumer_lock, which is SOFTIRQ-unsafe:

  WARNING: SOFTIRQ-safe -> SOFTIRQ-unsafe lock order detected
  ...
   tap_sock_destruct+0x40/0x3f8 drivers/net/tap.c:444
   __sk_free+0x264/0x328 net/core/sock.c:2459
   sock_wfree+0x234/0x6fc net/core/sock.c
   loopback_xmit+0x144/0x6cc drivers/net/loopback.c:81
   ...
   send4+0x8cc/0xcf4 drivers/net/wireguard/socket.c:85
   wg_socket_send_skb_to_peer+0xc0/0x19c drivers/net/wireguard/socket.c:174
   wg_packet_tx_worker+0x188/0x75c drivers/net/wireguard/send.c:276

The lock is not needed there. The refcount is zero and tap_put_queue()
has already unpublished the queue and waited for an RCU grace period,
so neither tap_handle_frame() nor a reader can touch the ring anymore.
Drain it with __ptr_ring_consume() and free it without locking.

Fixes: 362899b8725b ("macvtap: switch to use skb array")
Reported-by: syzbot+fc3b1b923a16043b9d3c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fc3b1b923a16043b9d3c
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
---
Tested in QEMU (x86_64, PROVE_LOCKING) with the syzbot C reproducer:
without the patch the lockdep splat fires on the first run; with it,
3 boots x 3 reproducer runs are clean and debug_locks stays 1.

 drivers/net/tap.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index 2f19fb07bb2d4..bcb37679c5a1f 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -440,8 +440,14 @@ static void tap_sock_write_space(struct sock *sk)
 static void tap_sock_destruct(struct sock *sk)
 {
 	struct tap_queue *q = container_of(sk, struct tap_queue, sk);
+	struct sk_buff *skb;
 
-	ptr_ring_cleanup(&q->ring, __skb_array_destroy_skb);
+	/* Last reference is gone and the ring is private. This may run from
+	 * sock_wfree() in the xmit path, so don't take consumer_lock.
+	 */
+	while ((skb = __ptr_ring_consume(&q->ring)))
+		kfree_skb(skb);
+	ptr_ring_cleanup(&q->ring, NULL);
 }
 
 static int tap_open(struct inode *inode, struct file *file)
-- 
2.43.0

