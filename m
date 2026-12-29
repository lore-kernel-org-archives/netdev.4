Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573156;
	b=yf9OEhp7RxuAS6TVDBItYb/uWWiJBCAbPymJ/glbR5QR8AlAFZbGwJFukXZUf8L+dCA6
	 jz5lVL68OBnEVvTdCpxku4lrJyFE3JhIB6iYt/5aWOb27JDDOp3AF6NWOp59VntHC9UZd
	 oO1Izo47FLwC7X24xbVRRp130wqO6wqRxvgsz0pCLCdQtgO8umS4rsrcwyFsLCWMQ/GYK
	 Smtv3S1TJbX/W7U6L2W/EuQqN5k0aNurFRVHf//h334STn5r79RFX7WwFRxjAKTHPVNOd
	 mhZCy/sZYdDkEuE1FopVQs7rmULBYYdIhOx0qR5a2NwFNX/GMRDi0ZN9TZ29SwEU2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
	b=G09ZdYVfaCS8bkOL1GxIPz3ZQfk5B3OA673LaFHKF1tOlMF+4Kajem5zUY/7fVPi7S9d
	 9jSNlywX8GvkzSM+kd2C+I8vKU7yPQJshjMJg2xTbx8pSbY3T6z1Xro8lCexijeGifr3a
	 4m2C53BQePk15/D5QO5NlZbd3L1dQ6OzfoG6FMopLRyZnJqEgbYsBC+VMG1Jx7znBUwRb
	 bQBV6y/Z4/O1SFPlaBHtqFJldEGmquQbFeYDS0sECtMqj6UXcPE3txEoN0d5Y0GH/Jp6+
	 eko7lagPfTiWJ5uHZcbmxoyW3qthkz1XDPnL2C5e/QEbieRaDwqqo3ms3fa1oxnzaIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=mZaZ6PcJ;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18230606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18230606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=mZaZ6PcJ
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92106d5371dso90654726d6.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573155; x=1799177955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
        b=mZaZ6PcJfmM2wZE8aQiteNnQTrSgF+pTqYe3GadVPlwv6NCaqD83XjUiQikj1LJSox
         t5XpUX5aPUcUH7vl85OLaL0XCjHt5BrpJck9bTEPuQoI6J2vrMNNwBM/XDtU1xlFVYlH
         T/EKmxA3dwQwQxV5Co0TRC4wIG04EizzL4KgPnSuXmB4LcWBq+NydVVSvgVQCszk913e
         eVpYkRZ0MsIXOmMztklbwv+ViFq5pLvsXZlEtEt6WJdFTtAkZCTC7bkUal2VW00ZPTZP
         y28+fU2QZzU5ac4LyNEm7TP1tvZ8W3UdDFY6JW+BueezaUV+B1Ic7YUYzEzCxquJMK8q
         uW6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573155; x=1799177955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
        b=e//c+80Q88+Ms5EOozK3kCmGXVeY6qDdiiHL0FXaRf4JOdRM10DE1mpjzY/7Q5IFGT
         hAHAPdOnbrZwsoWDkz30FBR6D/nNC1iTWQ9f3qFYn4y4OlL2AIQ+3+L049iUTa8w4Cud
         EaQ9zSg4oCrdJINJ1Cy25e9eavC2ZUgvSwqwiPvEJkADaqXmWR/IXEO6ul6rN9Ha0Hsi
         dzOyhrBcEq1nCI7cnCIc2qsG5ic86nZM6zsENNJXqfSfV7BWkbJscvC/GpOQkQ1P/hZd
         aintOghpGOTter8g1nox1Fa3ZwcEx10cT26VYREkAjMNTV46613pwb4Cc1PvSSH4mYEb
         MVog==
X-Forwarded-Encrypted: i=1; AL+hErHgj5QfMAnMha/C/18HPJX1Aeu+QuL64BIpI2LA+R2Aa10UHH6qbUn37m/bmcCNXn6FODymYDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw1MldMQfTBSMx0qC+Fb52eQY8fNJ8T+n/oLbRKOPOYG1WEdOO
	Zr6hQ0lwia7yX0xTKinm35uu9MWYYB4JiGkDvHVCi3eLXJYFNz49c0Qt2ay54yilWtU=
X-Gm-Gg: AZFdTZetpet1ElZw9mGWgmrCVfv+hUXf83oXO71qOWpcKT9sih/3JvNjeyfwwKUKuI/
	tfQbhQqoP0IKu45vy7Qa2Jf3qlDjez8ASJECG+vYNrRLdpr+WpIqKvGGlSbhK+c9XbL4VLcIhQP
	2bbqetF3sE67ii8z+SUFo7s9dHkK6PgJLWzEYA6QX/6Wvg7AgR0BUJ1atRKwb0l2L9dj23MfNrg
	kaXLm2ZzdzpQ1DUMwLAbzWG2X34+sMzD/ojntyIx3cGCs1U3JWLRrpiUKC5Zyi4g3Cfd6Wrt5Xl
	K9f+dSYXIY1x/z1UEcMYtDZLVjWwZMAnA2iwtaiJNw071AzHgZaFq/zZfGgxjWGrz5pY8hTvXQX
	40torkOPnfGfqaiSPGVQY34jsosyeoY8paLN7PyNsoPzQvAdwX6IkzN2cW5AnOK2+LIiLg0hvaf
	DrrnaC8wEwqKPgikQReaOt3qlm9epJHyGBkKvdPU5vgdEZNikHmPbUfNXwkJpG+hTGyFEXXBOOi
	eFPFh8Reo5bE7abOcSKtbDtPgUxniF+vggUlVtSnGX++8YVIupfm80eRkFDu/BhltOATYFwpgnc
	lLp4+WLAX159qu54lo37l5smCNINSe2GqN31SWT25PifsNwdqI3oOi45Q6rHVaYcWoC0AcwzwOh
	El583H5ZsY3JrKpGKyZ00Z90cWEZ4AzhQ9LMs3QOzFefPsA==
X-Received: by 2002:a05:6214:20ef:b0:924:7d82:f1a2 with SMTP id 6a1803df08f44-9249fe0246fmr421480556d6.19.1798573155065;
        Tue, 29 Dec 2026 11:39:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm261883366d6.40.2026.12.29.11.39.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec] xfrm: espintcp: avoid blocking when flushing pending IKE data
Date: Tue, 29 Dec 2026 14:39:13 -0500
Message-ID: <20261229193913.71776-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

espintcp_push_skb() flushes a pending IKE message with flags 0 while the
TCP socket spinlock is held. If the send buffer is full,
sk_stream_wait_memory() calls release_sock() and deadlocks on that lock.
Pass MSG_DONTWAIT to that flush. If the message still can't be sent, the
ESP packet is dropped with -ENOBUFS.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline a79543c10b20, arm64 QEMU, KASAN, DEBUG_ATOMIC_SLEEP,
SO_SNDBUF=65536: a stalled peer gave an RCU stall, none with this patch.
A reproducer is available on request.

 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 8412dc8eeed7..ab1c4a733d8e 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -292,7 +292,7 @@ int espintcp_push_skb(struct sock *sk, struct sk_buff *skb)
 	offset = skb_transport_offset(skb);
 	len = skb->len - offset;
 
-	espintcp_push_msgs(sk, 0);
+	espintcp_push_msgs(sk, MSG_DONTWAIT);
 
 	if (emsg->len) {
 		kfree_skb(skb);
-- 
2.53.0

