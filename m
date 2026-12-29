Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509082;
	b=imvdva4xKENxFN5BIVTwbjCQaYIdkH4aC2XJKEb1R0ywyB79ThyDY/iI1cY6G8vuHC1j
	 Zpu4fckRJ/twHsmBrvxlWyLx8MgrNNDXS+IeWW56NQTyFOAjeAdSPsfeefl3bjFk+9QlB
	 Rv6jmZN2PuD4fl2d74siurk9osuuavutoi3hiWh72vh5etuXckLsapZKuKkHky3u3Zyex
	 MwgFYKKV5aYb1P2i8glp0g+rWri608dwATuwBy3RxVvyijKqaL4w/rI0X3M20i8mHN5LU
	 FSOo33noEvnN7iDr0bfbHEOcXt05iLewfjgV2MKnk1VK3EUBHD8wY7Y4diPKnUMcHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
	b=sf5Yaj/1PtQQr1HznGXYX4zHVCFDpazRFHsdigIdVXWZ4s1kGVx2dj6z6PXGQqmiZ+lo
	 2d6I+kMysLrc66oMznAYWx+/ZCUsFdVfInsn92iERBMgzMWV/7e5mPIX2hZyq1XolXv3K
	 KERWd7/L6ftKANuVgAxkJNJ/8GEFc/SxRp2UzFnytDxxyfMXTedrb6ExhBRXK+FRKKAaa
	 1ZZ2vcezlgKeiIOQ+wj0eENz4U8zRST+1bX7Pga1FJHERnbiprSuz7jY/gIfBdC1+wKQo
	 j7J3gD7Wgj0uhUHXhXwM/6NAcNHcdKCGnLec5L/+5VmiDYvhB/J29eMsEN3b1q1L36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz1PpuVA;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BC6606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz1PpuVA
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f76f7542edso40959175ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509082; x=1799113882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
        b=jz1PpuVALrfYRAm0dHbbkRqDRGQV1VXAF6ROBZyEcXUKTGEAOAj+MWo8wgrPQ2S0Cg
         cgVq+gwRgU8xPWRGpIbZWkjHyvcVYnbASLCD67svzmscaLf09AvbXTvvi9nlhd0SIcx8
         yy/AOCNkht+OQ5grikWXnowoONuHhIJpw1v9dmThOh5yankdYHgvKGDmpIwose5DLsKU
         f6f0nJYcO2o7z8s60xyNINuvaRetfmDtpmVZdIYbZ9yWqbsMGLr4Gp0fb4l47iKQP3t2
         1HYmiwleRpAYm3dzztC0ad8TVoLES9sL1+y2puVyAFYmpEdx59a20VJ9UKNY1sx+dST3
         GqEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509082; x=1799113882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
        b=FkiGEAE0CiMnt+4+gn4fk4Top8h/oYWd0mYJK9KSO/rhOFy1O0rX/WtnuE247dUWOk
         NtdBfsg5UMv0CB+p3yyXpEo7sJqO/Lamykh09tzbd8Akca8wH0UnUBabiCnqz0sc1zR0
         rsGJbuLOqmYvyeERv3x6ETNJ7VM7mbECuSAbQ42BCtXNV8a8kLGvZZwWt1TMCnOz6x3J
         RDF11CMj3ZKGrkSTirSlC2mxhU50ZIk248YqLNfpdSTcR8QeW3TTfQuFWKgjjhAMLc6V
         nYPuLf6Pi3/n1GO+uZRi920Ti2vJeXXu+LNbGSYBlnOdgoc1QzzUn4ZKD6ZuzOrW9fX2
         LdhA==
X-Forwarded-Encrypted: i=1; AL+hErGIE1ktSSzmJ48nG9jN8EFkG6b/tI9HAFBYYKP7CV3bL96Ei1zWDZO7U1w3+sKCgM5GYdKUZrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDQALxZsvbQ1k/eXo07QnyC03/oTsf1wBiR7GexTDOxQeGa3po
	bB80M5sZ/Z3trEM/xKPrKOEaZ0QcHwxxK6RD4RTPOIu7uNnQsEuTYSKw
X-Gm-Gg: AZFdTZfBMAziGCndt4gb1OFw46swS5sQkln7y0kz6O6HNzjoFJozqBcGr4D1vlifgDZ
	2SX5qYntjanIlCrDqL7asufgni3fmsKd53QntjiFDcWAlhXKS+Oennl6fS4ljia2sC5UyBtbUKG
	pn92RdK8xY0v01tLEZFTN2/SHc4z4Y6TphVeyroe8pBM2/KtOw2rzJr7F7yfMbi48pxnYT7XDNU
	A6f6wWJtBu9c1jmh6TNeIvrKc923mRTz9RPQTzxSud/YKlWwW6E/sZ6Bs+0HgYdCMkWDDS4qJj0
	W++2nyyhijUpFIa5aD0O696zi43h5dSDG6S/nnAfL+uaA5PibSWM9yVXVT7Ucpe9MlKckSM0did
	lBYhDgMk9ZtEdB29Gjr/RcVm8WJViytWhRkMVCrQPLE0Qn6Pc3LnCNBwaK0LSWRTUwD5BXVcyZ4
	2xd6C/6oo7zNajHi78wRwAto2mJ8eM7w/exRlb9hhM1bcQVedOaVoyK/YyQ49WVhXDtH4TyEsoX
	35bIgvqwBAIGrIW3I6GJIBRB0soQ8bU1HXain07VrKAuW40NX8nQb6tZhxHSlwH1njbkIOA1B7D
	VWNA/BiJZaxH1Ngdgi0IsS/MPzsuWY3548fXs/7HoF8vF/699X30w+uLXZDF3yKx4Q==
X-Received: by 2002:a17:903:3d07:b0:2f5:2098:999c with SMTP id d9443c01a7336-2f7722f8b43mr177993235ad.10.1798509081741;
        Mon, 28 Dec 2026 17:51:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm136934285ad.24.2026.12.28.17.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()
Date: Tue, 29 Dec 2026 10:51:14 +0900
Message-ID: <20261229015114.84-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

espintcp_sendmsg() builds the message in ctx->partial. If sk_msg_alloc()
fails, it waits in sk_stream_wait_memory(), which drops the socket lock.
emsg->len is still 0 at that point, so another sendmsg() on the same
socket does not see that ctx->partial is in use. It builds and sends its
own message there.

If the first sendmsg() then fails, its error path frees the pages of the
second message. The second one can still be in tcp_sendmsg_locked(), which
also drops the lock while it waits, and continues with the freed pages:

  WARNING: net/core/skbuff.c:8123 at skb_splice_from_iter+0x38a/0x7c0
  CPU: 0 UID: 1000 PID: 65 Comm: espintcp-uaf Not tainted 7.4.0+
  Call Trace:
   tcp_sendmsg_locked+0x1af9/0x3830
   espintcp_sendskmsg_locked+0x1ef/0x2c0
   espintcp_push_msgs+0x242/0x330
   espintcp_sendmsg+0x4f4/0x610
   __sys_sendto+0x23c/0x3c0

The two senders can also mix up their data. By reading, a packet from
espintcp_push_skb() can get into the same conflict.

An unprivileged user can reach this without a namespace.

Set ctx->tx_running while the message is built, and check it in
espintcp_sendmsg() and espintcp_push_skb(). A second sender then gets
-ENOBUFS, as it already does when a message is partially sent.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

 net/xfrm/espintcp.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 8412dc8eeed..85c4e7f908a 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -294,7 +294,7 @@ int espintcp_push_skb(struct sock *sk, struct sk_buff *skb)
 
 	espintcp_push_msgs(sk, 0);
 
-	if (emsg->len) {
+	if (emsg->len || ctx->tx_running) {
 		kfree_skb(skb);
 		return -ENOBUFS;
 	}
@@ -339,11 +339,16 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			err = -ENOBUFS;
 		goto unlock;
 	}
-	if (emsg->len) {
+	if (emsg->len || ctx->tx_running) {
 		err = -ENOBUFS;
 		goto unlock;
 	}
 
+	/* sk_stream_wait_memory() drops the socket lock, and emsg->len is not
+	 * set yet: keep other senders away from ctx->partial.
+	 */
+	ctx->tx_running = 1;
+
 	sk_msg_init(&emsg->skmsg);
 	while (1) {
 		/* only -ENOMEM is possible since we don't coalesce */
@@ -377,6 +382,7 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 
 	tcp_rate_check_app_limited(sk);
 
+	ctx->tx_running = 0;
 	err = espintcp_push_msgs(sk, msg->msg_flags & MSG_DONTWAIT);
 	/* this message could be partially sent, keep it */
 
@@ -387,6 +393,7 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 fail:
 	sk_msg_free(sk, &emsg->skmsg);
 	memset(emsg, 0, sizeof(*emsg));
+	ctx->tx_running = 0;
 unlock:
 	release_sock(sk);
 	return err;
-- 
2.43.0

