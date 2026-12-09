Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810492;
	b=fsWxhdJJGyO+bhg7dctzEMlV8kughjQm1luNWr4MFiEAjTeblla+KebpovA3Hc0UuJS6
	 Ax3FAwiXgS6UyV399mjHqL100sDspFK2otNA9ahV8ZKh0rvVtz44/bNcD3wpo784P6dUq
	 OBRPHbBLPwJDD32xVTLhl+OxGgMr+ezV1y/8x4/kGqrsaLarfnEHc604kuwfumb6spp0s
	 oXCiH+2+0tzyRZpKogYn7unK0eYUVy1Yc6cIZ1f56UGUJHgl0YyEZSnxjJH3ZYOdnQXmX
	 i7QSnYr7Iq0rMJZkFuymJSAZG8SH7vQqaJ3MJi7L8sCKEc48GVly1wfcGQ8pE+Bvk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T9ddfUikLC/n0H1x5N8b1qvcl2lg9jIAqi1qf9eVQho=;
	b=SwRcmyADgdqqxlHjYKQS3loWGE3Jqv39CY5RzLJC4Zz9fYJ9VedDgX+0MIlOFDgvGzHF
	 I2Hqk+S8IkebthaisTTQYH5RUGmuZJ64syMHDAsHIHOIaFrUlg1gH5tnnjUx28SwR/gbw
	 1LOlwmk1D3tZiG7m/fStqKi1UOgAXD6nIVGqAXadoKky+mL8WMshRuOf+ijr4Us+ZoRx0
	 BBbL5K0N+ZCbzahw0lsKXdBdn5y/16Lsekc00124DpvZKyXTVJEAI9TINgTPJJkr1hsIi
	 +W9+03CmOlRW9wLpm2JKrJQxNnvCUXDK29qSJvDMmrkWJ2kdOGkGNFk/aSDzUkZmYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSVgj0U7;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A34606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSVgj0U7
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso96631066b.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810491; x=1797415291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9ddfUikLC/n0H1x5N8b1qvcl2lg9jIAqi1qf9eVQho=;
        b=sSVgj0U7AGxlvEvI8zlX0y9iCkD4XRvBsHpcgmFPyv9CyOW1MzU8xN0M+3tTscI62/
         9SjnH1VU5ru+P4suR1zCA05zkeFQHlYyfQTIVpmphCTKwbbpDkHhFOYu593zt211lpI8
         FCC6vPUpG5Piwf+/atEcbl/qR0O+PwwTbrFKd4S6cmuCOf46ntFFEo5m/ptljslTa4Hi
         bhJEH5VmU9XcZs/t155G+7jKJBbpxA0frlPzYzlxOLsGtAS7Gudgd8ax4IeCZ3kLXg69
         9+Nn4ZO7DplVtR8zLgKvi6+21JEqkatZnfX45NPCWZDECyi0sucRQYGSr8b4LvjcjsAQ
         schA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810491; x=1797415291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9ddfUikLC/n0H1x5N8b1qvcl2lg9jIAqi1qf9eVQho=;
        b=gCVSFSCfOE97byf5SX37ORgCU847d55yKcnc8XxmRarxruuqRqm83gwzyj5bW03G7t
         jOd53ze1lC/kg6t4b4Bi0BFBWty1Nfznc7fADMS6xXlgqG9P6TmW+kwOFMYc0rPhy+O2
         VOfo4AYcVMF8gq07L99wyY8aDq0BNdRLjo19pSIyh+P6pL2ihXf97lmmINvjE1Ag8x59
         ykohs8qU2eJVrGnpmN5Gd8n7pZrV/j+0Sf6Cw/+xqlieNWquCbks+E1X0oPsI+5s2jAr
         QhJ1+Ub0lJEKUYZCxWc8EcXHL7IlImkjFAEmrn9syPXi4R2vKhMVime/Tlrl0yqu/xUO
         rJqQ==
X-Forwarded-Encrypted: i=1; AL+hErHbqcrRWbnui9LxA9McBU2SbUnwb0yAe6qycHJnFLpO0WL+jzxbS8/TbQKx0hsCPxLjS8T8h+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtFU01pMNq/moTG6ic7hl4Ns1wMeeEc7lH0mNp0vGFS7MGuixl
	BGsccYcVRaSTjProQrGL1RNVcAFE8sJoUa0t7nrkZWkycyRo2mEA+lMe
X-Gm-Gg: AZFdTZdNDBNV6SH9JhKG9242RwX5Zburs9RfdjtMk6jZshEA8R4HKMI2yJN6V3kIO6o
	IJ7Z0KPhKws01EBox4Jz700YmUedtjdpAqmqcjSjWh053qaYYPo0aLGey+N2g7zZ96l+EreQDTb
	Ymcis2jCjWleMIDXpBsGBO56lhkg65cXxBY1wy+KJCgvYpe8eGIN8dMAg1be+V9C80QqXXXynYJ
	7inDv8cq5u4OujZ2dAPEC6CCngLGwAj01Mb9zN+DWLj0JPQP+yr6lS9ABZUvGWFRjnXaRk83HRX
	o8ptGXs2scLh/AicuHFwZJYVhINdWkwwfrTdbBUDjKgzyCwB4r7JPkzfnqY4K5/NBSA0khbvp8y
	KSFdy4OKYN/SOEfNKCv8AXIXdnKx23Y4Z+DYxlKtV6gcm2UKXFZ+wAiNPFncPDWOD104YAJE+UY
	wK2+WoN+9KCMfUmWas2L2lgVuvxVIfBjAQ7r5vyjJKojpFJy0rLRamrOy+Km7iNr/P0t01a/3pN
	UfJlw+SQqPuJdabZ2c9pHTflBm64O7ML8TkMOVoKPYgZa5xlQ/bjBqxi3BWu9J2MESNBN0eZMah
	sT1A4buWc0BjEfBJEoDP0JqmWtu8HQEgTxRk0iUT9Q==
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id a640c23a62f3a-c55961d3cc0mr156147866b.1.1796810490381;
        Wed, 09 Dec 2026 02:01:30 -0800 (PST)
Received: from theodors-laptop.. ([5.255.118.7])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm66422566b.87.2026.12.09.02.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:01:30 -0800 (PST)
From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
Subject: [PATCH net] wireguard: device: wait for receive processing in wg_stop()
Date: Wed,  9 Dec 2026 13:01:26 +0300
Message-Id: <20261209100126.123746-1-theodorlarionov@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit db2952dfbdf1 ("wireguard: device: leverage core stats
allocator"), netdev_run_todo() frees dev->tstats before it calls
wg_destruct(). wg_stop() closes the sockets but does not wait for
receive processing that is already running, so a handshake receive
worker or a NAPI poll can call update_rx_stats() after the stats are
freed. This use-after-free write corrupts the per-cpu object allocated
there next. When that object is a fib6 route cache, route teardown
crashes:

  KASAN: null-ptr-deref in range [0x0000000000000118-0x000000000000011f]
  RIP: 0010:__fib6_drop_pcpu_from.part.0+0x103/0x310

After closing the sockets, wait for wg_receive() calls that are still
running, flush the handshake receive and crypt workqueues, and wait
for each peer's NAPI poll to finish. Transmit needs no change: send4()
and send6() return before updating the stats once the sockets are
cleared, and wg_socket_reinit() waits for senders already past that
check.

Fixes: db2952dfbdf1 ("wireguard: device: leverage core stats allocator")
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Cc: stable@vger.kernel.org
Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
---
Found with a custom syzkaller-based fuzzer. Affected: v6.9 and later.
A reproducer is available.

syzbot has reported crashes that fit this bug, closed as invalid or
obsoleted:

  general protection fault in __fib6_drop_pcpu_from (6)
  https://syzkaller.appspot.com/bug?extid=1e7754bbf472315fa1e2
  general protection fault in __fib6_drop_pcpu_from (7)
  https://syzkaller.appspot.com/bug?id=2faf8b62933cd4c2221c6e1babc5cc0a2f3c00b5
  general protection fault in __fib6_drop_pcpu_from (8)
  https://syzkaller.appspot.com/bug?id=720b4a284d4d0cd43e38c0b918c21038cf8b5b70
  general protection fault in dst_dev_put (7)
  https://syzkaller.appspot.com/bug?id=780f554e4d489bd0205400f9fcfcd4f3d7b4e5ea
  general protection fault in dst_dev_put (8)
  https://syzkaller.appspot.com/bug?id=ac1d140e92ae45461c3d66eae7bb4df980be0d7b
  general protection fault in wg_packet_receive
  https://syzkaller.appspot.com/bug?id=508816a33dbf17dd721533884e51359373912e81
  general protection fault in wg_packet_send_staged_packets
  https://syzkaller.appspot.com/bug?extid=74b619ee17a93629f02c
  general protection fault in get_work_pool (2)
  https://syzkaller.appspot.com/bug?id=de35c5142a1ab96aa894e0e461a74cff9ea38c5a
  general protection fault in get_work_pool (3)
  https://syzkaller.appspot.com/bug?extid=4e0017337d722bcb26a9

 drivers/net/wireguard/device.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d660..0e5b0d4a47ff 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -131,6 +131,13 @@ static int wg_stop(struct net_device *dev)
 		kfree_skb(skb);
 	atomic_set(&wg->handshake_queue_len, 0);
 	wg_socket_reinit(wg, NULL, NULL);
+	synchronize_net();
+	flush_workqueue(wg->handshake_receive_wq);
+	flush_workqueue(wg->packet_crypt_wq);
+	mutex_lock(&wg->device_update_lock);
+	list_for_each_entry(peer, &wg->peer_list, peer_list)
+		napi_synchronize(&peer->napi);
+	mutex_unlock(&wg->device_update_lock);
 	return 0;
 }
 
-- 
2.34.1

