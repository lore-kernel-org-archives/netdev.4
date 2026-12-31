Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687261;
	b=zgmQDKpFo1Zvs2tlxZugUAeHgo/QcFV9GPzPdv9X67md0GvA5q+zdbOpJLyKHpDVybDp
	 c5h8eYNVhT/O6qkgy+CnkYivCU4Vy8dRwreNJ7fZwqfG1oywiS2dhleZgBADTETmsIOvJ
	 71/4kd1/ftIyPQDIhyGgRDje7P69qO7WsEz/mE0H2kkddHvmUCECWHGwmsJq0mKTl73X5
	 kXWbsDPMGyUlOEC/ZacJwfrhZTM7HXCQctqgAlP9JTHisTcpthjQTaapLNb/rn/JQsThf
	 zK0feu7R4W+xL1L/jpmbMPaigYeSuKrLGPa7nxDI36wr9zEmU5LvJama3PTOPvlqKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NtBKPHkrOWnFrxjjQ6yViCxhUxT0NsR6rAnngtjD9Es=;
	b=QB31uUBSS99z7LE0Z0TN0MYc+2ib0y8Nv1fHle/muNLhQSuSAB+XvCMXcUJRV8Uov0FH
	 LTLT819CEdFdhlZmY3N39CK8FYe3q9qVjAm3yiJ5Hc3UexFuF+WXNvso9bDHiH3a3aGm8
	 6WAqX7mscHreO4WlWuDiICPegEZ5YaWfAReIodvMAGuuoNgNsXyl6EYjYJ+NUdT9RIx+c
	 NT01PTjBgYONfvJ0YQlri7GdTeSqtZAFmRcddcrRuoWm9dxmrXcsAdn2eM3lwQmZQfP2A
	 b+lg3Yl2jOjJLgqsj+6iC5lF1xG44qJB8AR0CeyBvhNhX405jbZFSQABwpxMDPomPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnF2ybQC;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0AE606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnF2ybQC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a104417eso61217325ad.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687260; x=1799292060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NtBKPHkrOWnFrxjjQ6yViCxhUxT0NsR6rAnngtjD9Es=;
        b=TnF2ybQCzuCHfZBHEKCZ6Fhrh6se74d2VFl5HWDBiLzBKdUIdhPdIX0F/TUE7dsTCz
         iEr3SzwAXINyIrH0+tBtXb1zuASTLMx0ZAmZMzL4ZrSq4nzVng3I6JXHbfBcA/9o4jeY
         yEVBHuOGembuMLnIVOlkTim+6LEiuBDt36qGaCFhE/BM77foCn6SNgqDriwbTkElPTIW
         qAqD8F18yjeWdH3fAUwjHUSCb39Sx27Hb6jMw/nNhwXoO1XXW3FqBOA2qr7w6+izi7z+
         tDEBgAXmpqIlO1bWxSlmcjwC1Z3xwVayCHNQfF/JdYgK1Tkd8uuuyNdFs/Si9enInzdk
         V4XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687260; x=1799292060;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NtBKPHkrOWnFrxjjQ6yViCxhUxT0NsR6rAnngtjD9Es=;
        b=jPbkEfle8tCYByru2kpugAH4LwUPNocwiDEVZZQIwFnxGsNeCxHuWrWFI31J6qLj9s
         SueIYB/18Q7U2hIyWVAATZRIvJ1Fpkb8e5RzmFIu6kPGYo8w9Wk+d/E4N0XwtJZ7fwHn
         M1UHww8XLU3MjGSKWnzWDag1FCK6MWDgOjxazwOLFh/lAD2Lsm/uZAEf2qpUThm5bGIW
         D/01DIpnw9JQXSToa6IY7EcXUcfyGaFmsnxgdFxKpqrlR1KekQCyvdzXsA+xOht7Xxg5
         h0zhFqU4LlHQtVv/QJrzoNFXhVrYSxHKpzGOFh6uDgq3DteNc/qjyqI3qppE6oIU/kHs
         wDtg==
X-Forwarded-Encrypted: i=1; AL+hErGIF0YQwhRe7WPNaB5dbx4vXIDnCiPlNLsSPLs/LUwyuMuiSoYQm93mDcWcYMaaBzHfrKnYViQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvHgI2aQ3411vJV+oUxR/6xgyOXXtikzHhkUy8h3zKZlV6aPGn
	0OAAfpyMcs6H43sdzu/NsPA3j1TEPYrEfOBPQnfo5JTibYl3OGSKq3bU
X-Gm-Gg: AZFdTZfWmCPJbGvxL0x96V4VlqySum0DiQzxbx+j3R3N5XlBquWObYZKiNiySFYGEow
	25062jUqCjByK6SF3B0xKOdMa+dfadin8xd7gPJj8/WvD3X8FU09SgBheC6DqtLx2xehX+DMJwG
	WpMxm98C7Lgtuu+3KtOkNNlh8ZKklgEESvuYpckck/1lrqdgmFfubEeUidS6NKLZYyZXS+jzeUj
	Ta5Ca30fHC9PsGxCcqEZ/Xz2c4v97xkV8vtAn5sPH+jps+T0KKE9MewPXRc155cmYnBTZIovA0D
	k0Bgd55vovFZdGmt3VYGL92m4O8YyPwjGeGM5SMRcJoGKf0q51TsCjp8MKtJQLKOTqXXNYWqKSO
	p0XJV6kSbZ/raZ4vnVVfxkwCMhJCpAJ4dAR4ePHc+fgYbM++A5Z/bqcngzmPgYvBmMZ2sf7yEqt
	I65QaM+X9PkoDyeOA5Ve32Gij7lvCviY2fmOV9bxUcuDE+V+u+cB5DY2RYZwNDCZM2dBXt/b9d2
	JcBMo+G9G5vj/fqMUo/ZvfWXNyBp5KPsrnqPouzuOjs6VnIo6xcR0CZEjFuyJpHnTDQcz40vs3X
	UPSiYf9ncch1aS06f8tTFqzPx4cliN0vgSDgqHlBODnQoyY+In2KF14=
X-Received: by 2002:a17:902:e811:b0:2f5:33bf:1f0e with SMTP id d9443c01a7336-2f77213c462mr171456445ad.13.1798687260361;
        Wed, 30 Dec 2026 19:21:00 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm226464455ad.53.2026.12.30.19.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:20:59 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Chas Williams <3chas3@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org
Subject: [PATCH net] atm: br2684: Set up a VCC under devs_lock
Date: Thu, 31 Dec 2026 11:20:55 +0800
Message-Id: <20261231032055.728828-1-ginger.jzllee@gmail.com>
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

br2684_regvcc() adds the new VCC to the list of the device, drops
devs_lock, and only then fills in the fields:

  CPU0 br2684_regvcc()      CPU1 br2684_start_xmit()
  list_add(&brvcc->brvccs, &brdev->brvccs)
  write_unlock_irq(&devs_lock)
							read_lock(&devs_lock)
							brvcc = pick_outgoing_vcc(skb, brdev)
								list_entry_brvcc(brdev->brvccs.next)
							atmvcc = brvcc->atmvcc
							bh_lock_sock(sk_atm(atmvcc))
							-> NULL pointer dereference
  brvcc->atmvcc = atmvcc

Fix this race by initializing all vcc fields inside devs_lock.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 net/atm/br2684.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/atm/br2684.c b/net/atm/br2684.c
--- a/net/atm/br2684.c
+++ b/net/atm/br2684.c
@@ -583,8 +583,6 @@ static int br2684_regvcc(struct atm_vcc *atmvcc, void __user * arg)
 		else
 			dev_addr_mod(net_dev, 2, &one, 1);
 	}
-	list_add(&brvcc->brvccs, &brdev->brvccs);
-	write_unlock_irq(&devs_lock);
 	brvcc->device = net_dev;
 	brvcc->atmvcc = atmvcc;
 	atmvcc->user_back = brvcc;
@@ -599,6 +597,10 @@ static int br2684_regvcc(struct atm_vcc *atmvcc, void __user * arg)
 	atmvcc->release_cb = br2684_release_cb;
 	atmvcc->owner = THIS_MODULE;
 
+	/* br2684_start_xmit() uses the vcc as soon as it is on the list */
+	list_add(&brvcc->brvccs, &brdev->brvccs);
+	write_unlock_irq(&devs_lock);
+
 	/* initialize netdev carrier state */
 	if (atmvcc->dev->signal == ATM_PHY_SIG_LOST)
 		netif_carrier_off(net_dev);
--
2.46.0
