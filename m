Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601451;
	b=25fuzBiQRJKeQvJKWxZqbYRTtXwQFUNRScaDrozHzGrYgS0LdAZZN9uk5vNCOV1ImWaa
	 syZgfpvnQA1UZcb7lFXhPwMC63DVVZvKWsY82+QZfcc3ObSer4Z4JfZ4IQOyFtvfDNR7f
	 RNCfErtHveKAG9JOA1D7SW2BzJ2kpfej5vzA/Y/2E/XA+ccfW8vzhWcrnVr7hvViyEaCg
	 xodIeqU8pzvkv2e2/CX4n5msoE99Lfo9MABSwNEeOplHqmpuwx/vvwx/d/5dMaJipd4x+
	 gw1/Fk6lNH+nBAfGj+GBXSWmNYT8uZRvmlLM3eOkdKAyGFaJEJrVryeiv74fQslqcog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
	b=rsdZ14j7gyOKxBuYWoWERcM16m4znYTp5x2SyXlPdnPn/kIB4W2KKvtpfyfDLeirEKko
	 nTEVcMd6fyzSr4DDPEov/cGxiELDwLE8NJJPdyfTmUSwwCYr9zu4dsskQXByYCUyBOyOK
	 gc8TYb1tzobUyJyiqDVXHB6W9M0cVHPKwGGEqKa1JrvjxkP5SvPcyrw0OJgqyoJRUj1/0
	 A9sTWBInYpOa7pVP0NMIEvCkiQV6ZOX6KhcJD/rsEdqZ7NgJ8B8d/rAb6T1dC0z08E9AL
	 rrEq0ej7O22/SpVkgJFnwmpSYeypnbV/zY3L74oWP2/JDle6T8WeC4ihfJReA997D+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gir8wv4m;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E1C606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E1C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gir8wv4m
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so3921955eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601450; x=1797206250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
        b=Gir8wv4myro7+ffjEWm4SueYqj8J7AtBQEQwS7gKrVrfPgN0y1vYbAiAntPtGocXOi
         xE4ZX1W9QyFwMYqpQwHztkx4OKXZ+7jCkLL3bWTPpyEdvpInmV4bBVb0CLy9b4UwNIds
         b8+46b0jWiuwLvdLGoJEWQ6vLfO8jWSqrP7tk0Q7cmuF80Z//7i0lsMBzeqRoakpIP0g
         ZXvCFfZxjtnnvF1yccFcZ79bp4J9vXAVUdZqULS9lISeECVGq7rwOho84D02014DRK4B
         Ptn5pcFpWX+E6+LiMbsCmU2CFdARHNppg3WduQbvTQIJjzkZ2DIpKOqu73nOJDu5bj7t
         o6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601450; x=1797206250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
        b=eLwb9PgmDm6QHLi08Y0PF2m2rZMuDMQ7PEZm8+H6CTw25vRhAATaSlom85ZFopWmQs
         W0/RLW3SAJNImU8v+j+uHjyga7MQoK7rd1Z+guJbiKWxhgAPXcGZtd5nXajr2ulB3ao4
         7Wxh8CMYDpGlp16y2cyTmxSmDOoLsiJn1xHhYWr9xnTLE7RGh8Vnvkp+SW8ihrHHPwhP
         R3NwmiNKFwr9maT4aKclhlyn7/i56M94lKhjsaSiq7xIddJGqP1DeiM0AcpbeivO5cZU
         gJMVOcDw0RwMfWq8FQWYpMHHK/Tq4CSvTEkm4T1hNjZ7WusSTHEw6MOclWxTla0fXfkd
         rAyw==
X-Forwarded-Encrypted: i=1; AL+hErEjnxWa7T+PNjibtPZChF6D15PO95fdP/uvGzKS89XYJAhpcgc6KpXYU1yMDIU1pAFM1dGbLQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZtYHOalyhUcYkb9jwrxt3ubzGNN3Yr384dwZ7nen5BL39rs8D
	GB9ha1J1/cV13OoSqi79AhTK3/0i65paeOAgqez0HJZsMt5nbMAaOt36
X-Gm-Gg: AZFdTZc7u18/oZvT46SUg+R9Qvmpju1i7dodagOg5uaPD7P7BO2p+FZnLhRBkYH8/rQ
	rEnN/7h9lNXJbqZYBHwp+xP5pncUL26Ag7FYHV3VdsoC2SJ7xrZvMtyaNev2tuM0PWfR/i0y58c
	SyZzBh9mjS/t/6b7k1VGwWVKaGp+SOHmdy5J+tA2GTjPHfEz/XRjA8IJFCNtenDKhyb+so+VjJR
	y4RtVb0QMEdMiaTJVjU8QZ895AskyACLWk6yOA6urjKEEKbyVlrc8bHinjN3u78y0NZEx/BGQUQ
	uKKyVi0ehUYeRdpSiYGOqy6AYkzI6lMB1zU8uRc+OU+prM+Yg5ukSCFWe2+dZ+zKL6z4w7GbDqu
	8Gn0OkkmQOeGqxsqmNSNaI3+nlJBx0TK41fN3QoUX7c96SjfN+w8TskL4WxrR6euUJJrjftfFDl
	0vvbm34ZWlz8mlqocfDTt+x4fci9GASTUrANME0KX4QK0I0rqv5kTls2V7/4MbB8y93aSM8qN1V
	nq/sLkmiGJlqgwT+n8GHhGvdFqUDKZdT55rSVb6Wrk/9QLfQ0G9D14Is2H/K3DDHE7iZz1fc0/t
	iI+xmH+kXkoojqldxeefYPjS/0X2eXTX8N7slVWmhUvk9pvpvIpnjJoZoAiSEtRQN7AYsD9Y54h
	6bWaKDkAa9ROmoYN7NV3TKEcqOPlkGOqCQP/pMcnu/FPk1PZ+YWhfEAdxCc9KufIl5qNz7F9WKc
	8Y3Cu8LNs7uZ4=
X-Received: by 2002:a05:7301:fc8a:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-387521b3c56mr9098677eec.23.1796601450420;
        Sun, 06 Dec 2026 15:57:30 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm31977982eec.17.2026.12.06.15.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:57:30 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Mon, 07 Dec 2026 08:57:11 +0900
Subject: [PATCH iwl-net v2 2/2] e100: fix NULL dereference in
 e100_tx_clean() from netpoll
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
Message-Id: <20261207-e100-cbs-uaf-v2-2-0bc54dff5d0f@gmail.com>
References: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
In-Reply-To: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

netpoll can call e100_tx_clean() while the tx timeout, ringparam and
self-test paths run e100_down()/e100_up() with the device still up.
cb_to_clean is NULL there until e100_alloc_cbs() publishes a new list.
With netconsole on e100, the first "ethtool -G" crashes:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:e100_tx_clean+0x8b/0x5d0
  Call Trace:
   e100_netpoll+0xa8/0x120
   netpoll_poll_dev+0x1ea/0x500
   netpoll_send_skb+0x4c2/0x770
   netconsole_write+0x2e2/0x650

e100_clean_cbs() and e100_alloc_cbs() update cb_to_clean under cb_lock,
which e100_tx_clean() holds, so it sees either NULL or a valid list.
Skip the walk when it is NULL.

Found with Sashiko (netdev AI review). The reproducer and the fix were
written with Claude Code (Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 9408f1528107..a751b88674bd 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1814,7 +1814,7 @@ static int e100_tx_clean(struct nic *nic)
 
 	/* Clean CBs marked complete */
 	for (cb = nic->cb_to_clean;
-	    cb->status & cpu_to_le16(cb_complete);
+	    cb && (cb->status & cpu_to_le16(cb_complete));
 	    cb = nic->cb_to_clean = cb->next) {
 		dma_rmb(); /* read skb after status */
 		netif_printk(nic, tx_done, KERN_DEBUG, nic->netdev,

-- 
2.54.0

