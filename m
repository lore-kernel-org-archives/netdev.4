Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097356;
	b=jAeJhcIUgA3bccIyVYO+63eD4ndPBLBW5fkXM9leBC3x3x8Se2ZIYLL7G+yMyEgRzzut
	 Cf3iK2rik+iuSA3XhZT06LGtBOfuPRTql5agQQQ8pg+yhQSBkek9zEyyVK4W8PupNkIFu
	 wUFLw2y+edZbsInSnh9HpbA9vhQV99ACtSmHKtBZSAlUKus83oXaarK59ZrGsJMbEBoc0
	 GvgWsYvdfUzoB/fX3dnckedxTir0fulbLgCzTAuQd6bWXuwPdEqDOW6lzvfipGp/8YTrn
	 eZKUW/g4Hh6fR+ykXi9NHul/f6od7fFb85wDPySytTK5xIDcpXFZ5QtV9V8l5ZzzNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wk6BIKR717jeumkuVamqMPOp5ukRx4Oei4zxjeL6vaA=;
	b=eyPwNizbpVTnMxmCqiP54wumdWpHOMgT/CQ1VGeGJZ7pte8uFQWpWgFubRTQ26RrTMLU
	 DoGnUoaIs5wOq0IJ1UV1jxagBM0Fp1Wwfh+yePVEYndbOKK6ASQ/05Nfb0DBxG51UDb84
	 TSJOp3GrAONgJgi36IVhP6KJIesNRG9FrD6VevKcPwiM/AVrkCFKrbnnQhg2e0wR09rbz
	 RLbUZELFcc6veISU9ViE5uYuZ9k1YuyE2HhfLyRgcpXxJmoP4nkr8NkYw5o5Xtqjs1QyR
	 a2VCeFdMyxDbOEKer/4UM9EuH1d8UThehkXSiuN/+vVr7jPEGqXfU4MBFt98ZMc8csQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hpJ/668K";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF10606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpJ/668K
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f01f296937so16746895ad.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097355; x=1797702155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wk6BIKR717jeumkuVamqMPOp5ukRx4Oei4zxjeL6vaA=;
        b=hpJ/668KPQfSpGgQr1l0+Qt2UwNI+0Edt7a44+bljiJcVnZimIwThYqrRFY5t9vpIe
         +0CTQRdBPBOSbtvLL3asl2KT5fqFhFTzgWIf9xJ0+nmZE53UELdR5L/e18fqczQ000pL
         z4+3+c4T4qH+NxS67dldjYfo3NLEctgAswIGhvrEovvXZeSp2b4IWepvn+lI+glkicMv
         dIc7BcOBZUq5XuOB5TbNMU8YrrFQt8Mt7Nad0mmBmEsUPAqw/dRqN+hb2mUok20T4aBO
         klIr0qZxzsGrpthqxvggYs9IMCCYsDgAn2aMpEBt1Nt5PmVXDSaE02vuGBdZYVTMcEO8
         HlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097355; x=1797702155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wk6BIKR717jeumkuVamqMPOp5ukRx4Oei4zxjeL6vaA=;
        b=gqyJBO+z2v1EooncAXDWqBS40JWtf74Axx4NHBAP/8kYV+Sw5bz58HLOWOaysoq/rE
         FwkJwZ07BblixhKe9uonmO2nqpZPbWrPv8wGD4EJ67sbSVYLHRBjBsnV50vIvBCn3k7+
         o90FT4AGH382zLqdZ9yzubp2tfH3L0WLe/xfoR5DGZ1BUprD5obKOOxNY5V1eNaSD2Is
         DdCcmC5/725tI+Ui8lW1pCKVr01N8xFXx0dacpPuaSN+KKoNfrlWp0y7xxQuIZoz7bcV
         Dtrw2N6n9mCFpHjpJLfz+NMXOkqN11x/3N2/YlQI0QCCrhqS63NREE/5PE3Ey8zFT2uv
         iXyA==
X-Forwarded-Encrypted: i=1; AL+hErFJzis5fJrfQbUT1fv5jbui+u6aJS2F3dDmWkzdFPQMVCyq84IxElvVArfEn9Y+VhFuYqBBfT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbQTBMnsNXceS+V6nrmLSJukMI8u2FB4qhSp3eKDSwmTHqSQL1
	v0XpIrY3C1V7yj1GLiQv56JjH4Ecp/2RKyaN+G0iRZjtXD6OwjZQ8NY+NKai4pFP
X-Gm-Gg: AZFdTZfOeLSsS5JH24C2wsjfF2JrrqPqCoLl1X1pypsxvGPL+AitiQs/POzKziL0Tj/
	QSqBsN+FHG2062xlXgVbNQUIcp72LN7zlAQ1kV4k329ZOPArnvS14OSw3nEsnifDvTd6cJwZiBA
	AKd/9d9++UPcMGkUk/9KcCL2rQIphGXVZNNa8F3JaeIZnIaM+merlls8YSd7z63uaUAWuQp67tx
	IJzAx4RCqA0yIGSNpw31IV3s1qxk1nUE18Bw7N9Veo0Bh5jsZICRtDF+VdwipkxK8pFU+CT0M3z
	rrL2qw9xiffQzGTp5OZxN7Rne1OtvJ3zGhR463kHDUmD2VKCNdfucBxsGaeuXUo7fEK/JjYg3lu
	z2XkcGXgEFtxwqMd503H7+bEeniguey7ugOQMdrcE/RZ3poawjJrWiGfe3o6TBJOxPZ3HnwVYbr
	2+lMHB02OFToSDy0E5qWseNQ+ImvfQU1CE9bIgv3svN0w6tZS75kQtt673Df1QlywmVjlF75EhJ
	LBcYZLKyMHbQo8xsSWURgZpD3E6hPee/qgpJVEY3Owm32tAwwb0DBdni0rpGwbia+5hfb6d7Ew8
	1uSMvp2Fdx4a7oNnGzb3CjdHuUIn6EPqC4Ntk/8eGJcejdhgp+f/ixxAVKFA66GfMTQtFi3xLA9
	2lnY4r8Q2m4fYhAW55go+aiXe5YO/Vi64qDz9OMubfGKA9LammAVg6qk+8Q/6dw==
X-Received: by 2002:a17:902:f606:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f49f38afcamr20502565ad.2.1797097354947;
        Sat, 12 Dec 2026 09:42:34 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b7044fsm6224725ad.43.2026.12.12.09.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:42:34 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 3/4] rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted conn
Date: Sun, 13 Dec 2026 00:41:29 +0700
Message-ID: <20261212174130.138-4-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174130.138-1-ihopenre@gmail.com>
References: <20261212174130.138-1-ihopenre@gmail.com>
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

rxrpc_post_challenge() takes a ref on the connection for the CHALLENGE
packet that it queues and rxrpc_process_event() drops that ref after
responding.  However, if the connection has been aborted by the time the
work item runs, rxrpc_process_event() returns early without dropping the
ref and the connection is never freed.

For a connection without security this always happens:
none_validate_challenge() aborts the connection and the packet is then
queued anyway, so a peer can leak a client connection by sending a single
CHALLENGE packet.  The leaked connection keeps its ID, so if the bundle
subsequently replaces it with a new connection, destroying the local
endpoint hits:

  rxrpc: AF_RXRPC: Leaked client conn ffff888002ce3800 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Fix this by dropping the ref in the aborted case too.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index ba7dcf120bd6..2533227d8cfe 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -272,8 +272,14 @@ static int rxrpc_process_event(struct rxrpc_connection *conn,
 	bool secured = false;
 	int ret;
 
-	if (conn->state == RXRPC_CONN_ABORTED)
+	if (conn->state == RXRPC_CONN_ABORTED) {
+		if (sp->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE) {
+			/* Drop the ref obtained by rxrpc_post_challenge(). */
+			sp->chall.conn = NULL;
+			rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
+		}
 		return -ECONNABORTED;
+	}
 
 	_enter("{%d},{%u,%%%u},", conn->debug_id, sp->hdr.type, sp->hdr.serial);
 
-- 
2.53.0

