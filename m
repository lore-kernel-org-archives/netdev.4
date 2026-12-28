Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486796;
	b=Jne3AbjwZcfK14EFWbYrAnHYqSeSvox2G1IBGTcmTigtpCSMcvsJ/5NbZBPA7dbeooDj
	 btdRI2JREzfJOktWnq+a4YQ0dhzA4OFbzpwtgan9sp2n69Vq0fL5GfON8leESqA23xLap
	 uLz/FlYgQfggtNhenRg5ieZlCvNGUfVCD76uPhK1xA/xhgaUpjLZ3RvDzSmpDR+6d+D6b
	 rYcz60DKHCqfdeveYeQ8Q7d9JPoc5UHCHq7NKCSHhE5tBIGvlgO6JJyMSyws6YzfzT0Tl
	 hS8DQsbGJXMg31QZgYbyxu/Zg5pyLYCTOBfpLkLKTLu4lNWj4tGmc+Na8Rpwb1rCH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GMbOM40JTyyCyk7rB0gkeEDyZbUqFxnVd7VlrXMaMkY=;
	b=KuazW33mWdLZjsu6j3LEAG6S4C3gI2tqPlSDb/qoOpE/DOVGCcjHexkSglhgz6ph7yIl
	 dFfDMEy75cm39dk9olxRv7K6zcvq97pUnXhQ47FknpHFmc8iJNCvmFoTqshPoLTlJLlOL
	 jhlTvXLec/9pQOTqhkv69fsuU9yQoy6dt15j5Dt59NSwKybew3fVKIVdKyWnRJh6HtvRv
	 EknMvj+rN2PWDs1TEUS5TO74VW0LvIvLjkC6qTpsBZ5IC1V74NP9aiJ0lR4lV0fuQSkPC
	 g/bWRk732m14v68McFRjVHyAoYnwzNPxfD3K8neEa1GeWANn5JdBQxg6p8Cb/cfPFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t8mnSHw;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF9C606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t8mnSHw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so51889665e9.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486794; x=1799091594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMbOM40JTyyCyk7rB0gkeEDyZbUqFxnVd7VlrXMaMkY=;
        b=0t8mnSHwfl4u7YVg+bmNug2JF8qLUcCSlLq+EBiIh5tvrIpaOC5Yw0bHNjUaPdMJ1P
         04L9/zQk9efCIlPUzSF6PIJGZ7ULrf2JRmkBWMrNnWZvFVPkin3MT/NG40uUSRmNiQd6
         M1d4Yvt843Tbz3XzS7tkjmqKHeE7T3rfyPUA5LtUeV/Q9VaRlFtsxIczR9xHF3/pu2Q6
         JXKJe3DbJe9Kw85UMskWVRnKg863ti+Ebd8wJzwnbFead7aMB34RgcmEnM97eIhMGW3g
         xCku8iM4S08IyNG2pS2/ctLsIPwmoZ7mz6Mu4hA9pA+Zs9xlM6nazD27zNbU+QBa4T6j
         HSPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486794; x=1799091594;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GMbOM40JTyyCyk7rB0gkeEDyZbUqFxnVd7VlrXMaMkY=;
        b=p2BVCEiZi66o+H4t3qPf6SOy3GEATZshsSVLVnZWxCx7mvl/Bk6O0teykffdff5waD
         xTCLg2PrvX5bJEfebV5GgJ2qYOGbJ+3MISDRojfw7/5jMfscUcW4yDjn9YHGl3uDxhji
         qXMsGNp1GcmoG3xLbVtXrgf95pmNH6XltLUffaZ7Vp++cyfnt5Ks6oGvGNSIsluTl5MS
         YX+JV6y8t22Eazz0NCcD5TiwuTFZgnCNyfvUZ0Hg90e1FiLm5bDfL8i3IX2qlzJf1acQ
         b1M6ThbuULSyJoEMChXbl217GeQlW0CNrzCChM+UhbPLG5EPO8Qu3zR9sPS1hHfDTcZF
         j1iA==
X-Forwarded-Encrypted: i=1; AL+hErFBcsyXJ136cL4crv9xbfPHYQrtNLLFjXKcPAjlw59QRs/hhdrClKx/o2V1KNvQEyUFBr7s2SE=@vger.kernel.org
X-Gm-Message-State: AB4q+uECyVivjpohB7tsHzIzYdM8xaI8yfY3p+HTlRTvwdOzyzKPEur4
	N39SuACEmWsTjxQimdeY9nK7+4GQV3pA52oL2Lb8NtjAdkbrwI8GnakF
X-Gm-Gg: AZFdTZcTaEmH0EgOFbw+lmY4SE9+w+J0LOi3U8hFvH6eNcqM+SHLdLGWC76pnQusvRu
	U/tcotyYeJtTkfarvCHDoWcZf7qe/cGk4F4DWkwo5zk/8SwaLbKgQCQADgGQDf6MhX1WJDEH4X4
	BejRaptauFlOyq9OhaPJyluZ58d0e4GgzvEAG3XMMihkRk5XNTPoQ9KSgyCIGtEaazKDEHLXEwx
	u6MHEoxM0yw3bcwwjcFZ70hlicIMouprj4svhXeqV63LVqfeLE0kAb3It4Ak8p9NXOrW/RnH1mO
	ShIyHpAtazW2HrQUrA3QHBUjo8QLOmCXgXQEmOZP9zfYjuiRiQ333+SuIqhciqzLoBepEiBpUXV
	ne0+XB6yo1GjBcRJnHXs8X0eehJYBOQoYkmG7/DQ4hj0QRAns3wL/L1iBzVgI/k6pVZo9/Uvey9
	E5cw5vRms2qDj+dYWzqDx+z3act1R9pXQrL+SCb8bFtq5K0slfJHrsChIGyXSo2V5d6TJoLcrE6
	jrZh1msuxIpR1T4qiGe4IsVqBJbv947Zd5Gvp9TqSzkLXhohn9q1/fvs3BWXHqdCLSFIK2XRiaL
	h/LvVOLgH2tlJXft0W9VgSrX7gm3AqGiCdm40Be30O/NtDd6
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr348673915e9.27.1798486794536;
        Mon, 28 Dec 2026 11:39:54 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm34313530f8f.43.2026.12.28.11.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:39:54 -0800 (PST)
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
Subject: [PATCH net] rxrpc: Don't free channels of a replaced client connection
Date: Mon, 28 Dec 2026 22:39:29 +0300
Message-ID: <20261228193938.382452-1-omermetekaya0@gmail.com>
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

When a call ends, rxrpc_disconnect_client_call() marks its channel as
available in the bundle, even if its connection has been replaced in the
slot. The bit then refers to a channel of the new connection, which may be
in use, and the next call takes over that channel:

  WARNING: net/rxrpc/conn_client.c:615 at rxrpc_disconnect_client_call

Only mark the channel if the connection is still in its slot.

Fixes: 245500d853e9 ("rxrpc: Rewrite the client connection manager")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Found by the Sashiko AI review of "rxrpc: Release client connection IDs once
and under a lock".

 net/rxrpc/conn_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index d736854fd58a..95710274a3f2 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -662,7 +662,8 @@ void rxrpc_disconnect_client_call(struct rxrpc_bundle *bundle, struct rxrpc_call
 
 	/* Deactivate the channel. */
 	chan->call = NULL;
-	set_bit(conn->bundle_shift + channel, &conn->bundle->avail_chans);
+	if (bundle->conns[conn->bundle_shift / RXRPC_MAXCALLS] == conn)
+		set_bit(conn->bundle_shift + channel, &bundle->avail_chans);
 	conn->act_chans	&= ~(1 << channel);
 
 	/* If no channels remain active, then put the connection on the idle
-- 
2.98.0

