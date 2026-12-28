Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486742;
	b=0s2lQVqKedt6M/ma8YwekSx2KUptfoCn0noGI2hN0WHOBYtujhy8i7ufmumzUxcOQTVI
	 y45BX8AlcvvK78R3zjessGocCmCtmM8FcfadL4XxlU6/QGTqy2h5MkE6v5I6oR30eCfG3
	 0gKWy50qHK15qMhd/6xAMAW86kzOXRIlTCh6whuyiKVr6nzyn7dpFHzDtXoAd+lw/Ur6i
	 fW04DG5copCMwPxErDGY7PWiX8/gkMkVULKFLEvrFAYenU2Mohl0gWUXwCLnYoppnapMy
	 p3dbG7xRcf4E/rBGDB7e4M7JP6z2NZ5WRPvPHDK5Jo76D8h5ZY8/PwlxY7uSEmwWeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HPvN1Dj3I85phRSFF+y4CPA0fWTb0pgxQjM4uIyIk4s=;
	b=AsXTSLgs0Dw9vxElKgy3z16AzFSm6RBEI7sOewPPz7l53tidWhtYfsfgNYc2kGXiIFn8
	 HieKmB9Yq72bV/kiONDjw9kJW+s7FKRO2lY3Ckd1INHZ6aVr4Htx0d1GQPWZuMecjiMXn
	 FlBZRsqq0rOiiY+hCRnF7zXJvLsEfDWi5kQ5KtoQs6yBTSciVGmLd7uNYmlIS9q3Tn4CZ
	 FZ0TUtvB2TyRSnKefvrWXF9CmrRRvQCsesGxgDFHKynuuHX95NXdR0iLrp+mv7W0mk05e
	 0xEZvctuFtYdt6b/wmAKatHiSDcbsM6/dndhnIcRGycAT5PQHkBJ6Ax6f48zjOGMq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEYVkTb9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D02606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D02606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEYVkTb9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so51893375e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486740; x=1799091540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPvN1Dj3I85phRSFF+y4CPA0fWTb0pgxQjM4uIyIk4s=;
        b=wEYVkTb9sAmK6ixvHTT1ZRubKoTME3+G/3IzvezgKXzvxKBN9wTajuVnCO/xclMTo3
         eukMZQx+aWi4SSnYu0hllFsv+a5qwW7Y5NGbjyEtOS2u8bYpLUgR4BGeuGpqgMjh6RbS
         zs0EIUeuTavqUP3SH7qwYUNV5XgQYahEV/fMT5jh0r1azIaV4UC5PAu//AAtQ6BAOtUL
         CndXxWfmySGuLKp9Y3u3f59rvIKXxeOg/DPmYtNvRhrv8yr+yfaMmUdA1bmbiL7EIUw7
         avWeD0ZjqJq0TvMMMbytvU2Mfos9uCYmCuoMvVrCgndHQNNTq31bvXRYgYq1zt5dFd/P
         vqjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486740; x=1799091540;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HPvN1Dj3I85phRSFF+y4CPA0fWTb0pgxQjM4uIyIk4s=;
        b=pMunNHucDU8GO33gvC7fMdcDVeXB5xkQrLPCfaZUval18epuGJUISlqKWrocFkcDCA
         UQG5FLWqKn4fVrbEFgkzj6QbNkh8CJyJjR0GpuUi0xAV+9i5r8OGoAMV6kjJAv3PD2Z8
         g8e0BVva1DNc3loOteETuJAq7aUvGlPdeIGyKbvr/A7zRFKXpIPB9mOje4i627ACowML
         DcNgbft4tVmJ/HKu2UiGyazdJDgEGZmQEHPuy1QnyhkqXgP8Vxi0ieohC1WKqkIwcoiP
         3IdPZNZM7m1m+ijaPqLHy7p7Hqtjoawv1nMUeHtFWfKA0ypKenTJVCC+0er1ovewQQYO
         JsdQ==
X-Forwarded-Encrypted: i=1; AL+hErG832zO4nw7yT+0OTO7YYoHVtlsk0HRkYhafOFeRg0ufCAUt8XyutC9uZECRVku0p/l3A/8/6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNiKVytylfEWV5vS8KA6ZQ1yuzytRHiit62F1/FEOLO7uZUO52
	N2nFSsGc+vTRIMPRhEvsLGxNv+zuCGR6hoPYFEnDC9NJ02oRLC863M0/
X-Gm-Gg: AZFdTZeooEJkq9+6J2+pmLk8skGVtnDPAckWon84BosLEqK2QOF5Npt69tOfuRweuOs
	UklD3KyWb5wroU/5zd61KhKf2rB1hybOPcDwdJYCd/RDR9KRpfvDHdUFk0pNCx75q2hl4cJCS5t
	S1z6/H+xMollMmKfsqWFQVyjsfAUFNujAHa16klbcTdKkG6gLWzOcuMJkyDnG0WCai4UmJz5EVB
	kZFUpchTqNVklSJtnvsJvVJDNinQZ7y0/SIasHhn8ZxVgnq6kbgdJVDxZ+qypADJsIyWPAfpbD+
	kd/WH6i+Tyhe8vNqQfvM1KxZ/ZiZv0ZqrrOHHKm5qVVxV0yPu38sbBSXF6KenEkixhOrM2PAHw7
	ZYUYgv0UhjpD9q5stW4YxACoN/Dtp7d3J5d7Z5hnE7ttMMtrKD9/xq2DGRNsrERlYgkGHCe15yu
	I7rOMZpJGkf01xvg3ddJT+n7ZTbVZLuMKeI6eg4kuQitdF4ninKobPcUfVEBIRKtTE8sEw7GQmw
	0xmB86gzyAR3XsFzCthvIFlQ1rvE/J9QL/+j/nU8udBUnoDoNPX+XyDnC0kvp2PNIKzp2/vmOaW
	dUIWYIgYUNszzQwr0KzjtONJjSFmCgotTtJiq+Ej+7VNeyuv
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr352358625e9.7.1798486739989;
        Mon, 28 Dec 2026 11:38:59 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm746908745e9.7.2026.12.28.11.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:38:58 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net] rxrpc: Wake the I/O thread when the client conn reap timer expires
Date: Mon, 28 Dec 2026 22:38:16 +0300
Message-ID: <20261228193844.382074-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rxrpc_client_conn_reap_timeout() only wakes the I/O thread if the flag was
already set. It normally isn't, so idle client connections stay until
something else wakes the thread.

Wake it when the flag was clear.

Fixes: 0d6bf319bc5a ("rxrpc: Move the client conn cache management to the I/O thread")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Found by the Sashiko AI review of "rxrpc: Release client connection IDs once
and under a lock".

 net/rxrpc/local_object.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rxrpc/local_object.c b/net/rxrpc/local_object.c
index 5a7acd595e11..c8574d1703db 100644
--- a/net/rxrpc/local_object.c
+++ b/net/rxrpc/local_object.c
@@ -99,7 +99,7 @@ static void rxrpc_client_conn_reap_timeout(struct timer_list *timer)
 		container_of(timer, struct rxrpc_local, client_conn_reap_timer);
 
 	if (!local->kill_all_client_conns &&
-	    test_and_set_bit(RXRPC_CLIENT_CONN_REAP_TIMER, &local->client_conn_flags))
+	    !test_and_set_bit(RXRPC_CLIENT_CONN_REAP_TIMER, &local->client_conn_flags))
 		rxrpc_wake_up_io_thread(local);
 }
 
-- 
2.98.0

