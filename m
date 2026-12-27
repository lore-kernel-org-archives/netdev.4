Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379074;
	b=fh1bNyLC/v0NyzmL7NTvhGTxvQPvcu/5IcX1cvAChKQJPxbiQMMSybqwH+5+KnGlHpjm
	 tNc9nyNhE4oaLu5lrYKwUY/VPDOlNGJzFvgi4pbhi4judXItg8B7vdT9TUzQbDXrMJuXw
	 kdWyC5pEY/mloVW0e/raHSxtmwpxhbhwM0ha9OtOWMM4ZUpw1ST2+EmeVNpzYYh6vGV0E
	 hrQFTIZzzd4GDfG9Ax8CgL086QA82hkaEqRLFz5Bw5Q67NlgiqvyrF5A2Y3FYnMNM/p3w
	 Gv8h8R1rCPuQr4ESGiVLmLsEdPJywd4tIHzcdHniDk9BpvCLU9Kp1x32nWy9lVdOMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
	b=ds/fPgpaEPTQmOa4NaCgFPfYiNF5s0QfxNhHMix47rCYQocAII9KjfMH7U6HK566r75A
	 pEJnbCWpEOsQZLTjx08bKfx5EUOs8uMCoukSC1DVZA+wWiPdXGKpOSdgSSQo/W8XF+Y4P
	 KPQVyXqhiL9/q3WNEgjgi9bgwGzyLIe8T/tcmPa3GGkWS3LCAT7phPk2rRPmlginL8wUY
	 UyliPtimofmrGS7qOEkO0byWG1f7lKfL/RIfwSxy93VyPS318ZHIfD8Tp44rCgUKwjdhP
	 6d5Co3D1Fb/aHtzVfz38XuUPtPWILJ1IgW3uPlL1He+ZIlDEAsOSH4f4f9IpoRmEAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emU01fsM;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A4C606A324
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A4C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emU01fsM
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2759624a91.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379073; x=1798983873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
        b=emU01fsMFbypOq02gxs332tLSUPrXmtUeYHKUQWVp0z1OiBpHSrXYeqEVc/vmgz5VA
         AKhVoDmE4Peqk7dObu6AJjPn2DqUkYkWuXmmG1MeSFuV6SFzjxAVRQ04VsdCP+FakASU
         yiIq1Hk1Q9IrobrBKKEDVHSUqAUn4No0Jpg/RSdRlfsKyGspGFrsz0/x+CbfV97DTwi6
         3M5l94hX6FePb14vLOOLhHlE1dW5h76Kz3hYGFzleZoWCmigTx5HYocznjthB5VEJ6No
         0J4i/jRG1IjKzlCsUERwUY67KtY1Rdoj+GviP0q35lUyKcd8DCu4V1UJyHM+0m/DSCEV
         Cq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379073; x=1798983873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
        b=RFyQXL7EZixCPUGkQApQfO+zstOCk2zzExKZl4I/8ik93eWSy976WRon2iuBeYQaul
         1D65+qNrQWbv9yONk9pQl1C54wl2CNl99mBbOb5SVsrvpo/RRQVCbaK5x83Woud4OL/Y
         jJokQj9r+ZDUsuz4b2KKi6UjtluH5hpeipDtHF51df73IaQO9uWjz/gC05iAd/ZGVpEe
         cFpK1n26ZWa8/C5ePBe9+fD1Vz2nMxdZK1q39jsJXdWtSSGZ8qT2MYyvDFI/uPTDGtkH
         87ZYGdfy9YVr9Mn+WqxQqdT55XeA09OXVgUcateLj8h6vdtUB1CgCuL9MaLvafNtUH44
         c7WA==
X-Forwarded-Encrypted: i=1; AL+hErEV/nZ+bj+sfBiWhaGi9Klbhb+wBTHDDfb1mO/DzsYlhyrMKWQ0tHTZA3zEiQZGrcN4VOlz8uE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEookaufsSJrsJtBqtFfFmNDIh/t5r3AbLwRYHGZIidWAfOqutd
	VBk/cOZ9HLQy56TXv6CgKHRQVJ5XNnZWq4fek2qyUWHSvYJvXSPqiQe3
X-Gm-Gg: AZFdTZfiOFNQsofdr335iVMlcm0fQJWfQQTpPoteVhfxbKPSCgeJ1bhwEdVoqmniNUX
	ABj52yNLwc2jDztmqOpNy3Q/Qu02TN2n/ExS9nmySZqYVD7W+6fn4EIGhW+Tl//x3BmJenEdiv8
	/zEzr+sL3pEK22noVoV2Rq3/dNqJjyrVRep+9zlWhG0PKvP+u9/wY/BanYWrWazRfzqQb9DJa5P
	9e/mdexwFrDy6qGbfK+D6/cycryxSIw418o+Z3rQILAo0m5xy+kfX82sZnC8dzsnc5Esu3fgZqg
	MS8oEv8Ijdq9f6XPXpSIywQwNaqxw2mtcVRBDI6aaOyr41CYEZVqUIPvOkLmh5tzWOdmo0suSZ8
	eLpXkaGgjNeTcs/H1uOxisUgRpREaf+tF+EZ04C4/CIEWNuQlTtsc3HGW+htZ6zCWPheLmpX/h5
	YXSvWw3PQvAVXUmk+IG7w6YDXJNrWfzLx9GBWeTrZMgD102zdKhnTa7fRdAWpuMvrv2qZtrJq6Z
	ILaPkXpdT4DRadVW1e2FLXQA4pX2dxaNbW9W4WjkycNxBBsOHAvAacstPKVxDyRPopa+JmGMaGG
	DIcYN3KNjsmVQx+ZJ5bUNQJpf1vIVUltqmUvn3SJ/hGCag==
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr15289903a91.58.1798379073479;
        Sun, 27 Dec 2026 05:44:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 3/3] nfc: nci: uart: handle error return from tty->ops->write()
Date: Sun, 27 Dec 2026 20:44:18 +0700
Message-Id: <20261227134418.612271-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

In nci_uart_write_work(), the return value of tty->ops->write() is passed
directly to skb_pull() without checking for negative error codes or
out-of-range lengths. A negative return value is converted to a large
unsigned int in skb_pull(), which leaves skb->len unchanged and causes
the failed skb to be re-queued on nu->tx_skb.

Drop and free the skb when tty->ops->write() returns a negative error or
a length larger than skb->len, matching hci_uart_tx_work().

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/uart.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index aa20e8603f32..249b06d77db9 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -85,6 +85,10 @@ static void nci_uart_write_work(struct work_struct *work)
 
 		set_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
 		len = tty->ops->write(tty, skb->data, skb->len);
+		if (len < 0 || len > skb->len) {
+			kfree_skb(skb);
+			continue;
+		}
 		skb_pull(skb, len);
 		if (skb->len) {
 			nu->tx_skb = skb;
-- 
2.25.1

