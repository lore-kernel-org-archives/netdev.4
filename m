Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292833;
	b=yW8bEGeFzABRxy+Be8eLlNYLeFWc9UlPB9bYzUHabhsqrs84LZM8W1NiHKIVYZgOFcPP
	 vmvrBygtg8F4Igg0fhG3ql8iC2/M9vtq7bZUCzi7bIUZKaG1fx0fjej4kH/4B4ZT/rqWB
	 ocaaTAyeP+ktrB2GYjCJ3BEn89R56GuNEYyz7WuS3xbV63aKI4f4oz2Uk8W+lfSLqSR6n
	 wdEyKE/SlQFJEuJ37ujXlMMLZEJ5PfypKwuFwSz37dKBdhGjCoSqUXwWKP1KaN9898Msy
	 gNJdc1x0pXEvjA2L86PAFKPvhvrZTNVDpVetsVXsISd3HZOC2Wi0KCiuAVkUhfFiG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MlJJ6rHTPjkyBhNH3p7oR5AA4enZPCa2vhaJro/O1QA=;
	b=1cBjlZ71LpWcpGBGO9CyaoAi4zJMd9Sh/dSM00mEMeJNPUPjMWTffTxpdqcNnlWN2gC6
	 3/Rk2ev5kVdSTMG23+SOdlN4/MJXc4fbOUxCvcIMgiejJb538Ectdm1cUffg6ri+3YBGo
	 B3spJOJ8oIzl2gEnvBoxsCbnpHYM5VBpQ5mCM1Zfi4EoWn21/D4wFzmTRPz9Pjtni/P/b
	 HLZTsCqJ0biYE6B8fQGNQjJ5DvX+P2q8LutOkjvaTqGlz4P65f3EQ4B7pVZzNNaGwhTDB
	 WuR1MxrVfx7RfepvnmB35Yi5Hjlruxtq4MoahndWE2O0kY5KXLSiFnG2PKvULc8gX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hNYircso;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63288606A682
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63288606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hNYircso
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b6202bd026so66209c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292832; x=1797897632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MlJJ6rHTPjkyBhNH3p7oR5AA4enZPCa2vhaJro/O1QA=;
        b=hNYircsoOgqpJS+Pg0Jy6BvJ/LSuYtHP9VhXQ9r9BCW5sQbcXvyFWEv0jkmamQqNJU
         4+pL4g0MAeMaHFLKbd1WrCYnOuhy2bNr/+A7S1lm4NYzhLn5h9Om9MzITfa/kDa9/xqF
         ul6hWn75GQ1juG0QLdZ41GLZXIQLN55wthM2MnTLty5OVuDPRijQJ9NQRg033y4ZR/GD
         Tg+HerhV8u/9Qtw8AXGQMaY1K7uCcgJmOJQwJ3tBhEpybscQAqOWxOxiSNdBNe/oZaLe
         XTWSS2da3Pl89gVcAzdKjv3UGjOkE7dr6KaKT9BcHZpSpyAREePQVsFBO9x9G+JlVh+r
         uAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292832; x=1797897632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MlJJ6rHTPjkyBhNH3p7oR5AA4enZPCa2vhaJro/O1QA=;
        b=KPLXUej83ldDVPCxQcZnG3yKjaJFJCbE9iaMRLsx9rpgjM8JJHN2pX33tk0nX1eHrs
         Ks8a1aLl4AW62+lAWpnXJB0q2XBuDzkvGYfNufaouf+F6ZKn2UFPehvR3but+uzwBzhY
         N23lXQafiUfcV1ab1AICLA8R/qgOGnkdSgMC7pIf++v+h13CuoRctLPu3xYNSy3XzSFE
         6sZBPjOGurznUTP+qYs46l2Pym/5AxEpCtTZnCB46sxa+C+ySBftAC6zk6IFHjPyPNlH
         tezHZ/YUB+0FOvzcZIq8hp4mO/JxvPd9j6TFWMbKwGh6VbDyCHHhsJ6+VpGNK3fXLsvp
         RLng==
X-Forwarded-Encrypted: i=1; AL+hErF7Gei8ylajbDPfwF+tFT54DjNncMXP2kFLUeC1GaFFrZwPVeBbb173k9tnlwunMe/Uxihyo1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1vrFnTJ2dWnDyJciwkzr8T9KrKXwfNyDFcvhDN3OO5VPbdq1a
	IEe5ME9ecrGIFbB6OZxuJ8XfwaJPJq5L6E3zb844Pb1dPcoeCgqlEOzp1fE67Cq4S5842QX/nfu
	nN5W2QDY=
X-Gm-Gg: AZFdTZe1nv7bokQ9M5T9gqrpc6cKauYJ+SyWZWp4cDCWm7jOegkExgXB1hpPj+dEvO5
	6kUMSRn260WRX5a1JEHEtWLIt+EoiT6jbs+tuR0ibjQh/BeR7cXlonJELvKu/ARa2lQ6vq/XdEy
	BV9gpWMjZsKN3FoRahb0i3TqdUPnEIBoxSRXHpELwV/CUoW+RH0s9xqqSfi0WoO69EpcyYEQ5OS
	8QmSgCz6Cn9bmB08w0SH0jc0HOWDL061lFPIXohrnQ5FEJ3XtlkvKhG7GbwTwXsntTJv6AUC/ij
	OGK9vXUYkYdoj7SSDnwORFs2vp/0fwqEkI86OvAcT6IdkpvgFG6uqOteKJge7V3Yx9MXgoB6B4E
	Ka+SQoY7TVYdNQO/ob+o3NojFTftkCcqXc9W/e6sIxViQvo4Fwh89Ypfe3yli0LbFOUpjAToPFa
	zT4qYvXefaYl+P77ukAWrarXbavvBreUwmas67QIOUimGd9anRn83PM1FvbP7uPHCro0HRb5T0j
	vNaY6XlkK4oXfQeb2kBG/yTAf3dZUpTkKqq+MD8KPKob05z8fZufmNc0apvtBUzjVj8m95QLSnH
	7ovXE1ho8tsnihGt1h9zKN5WBYv8tnPwtHD+FRGvFpGdFe2VgncTKnKj6EImy0tcTmO+8gVCAAj
	VqUnd8aIyLuvOv9wkg7NHa1jTgtMZs4dhgKHBNsiA6kVx8Thf
X-Received: by 2002:a05:701b:2213:b0:1b7:735d:e4e with SMTP id a92af1059eb24-1b78226913emr588264c88.1.1797292832208;
        Mon, 14 Dec 2026 16:00:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm273075c88.4.2026.12.14.16.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 17:00:29 -0700
Subject: [PATCH net-next v2 2/2] net: qrtr: tun: honor IOCB_NOWAIT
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
Message-Id: <20261214-nowait-qrtr-v2-2-3f7bc8d87107@kernel.dk>
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when waiting for a packet, and set
FMODE_NOWAIT on the tun file so io_uring can attempt reads and writes
inline, and RWF_NOWAIT can be used.

Nothing is needed on the write side, as a write never waits. It
allocates a buffer, copies the packet into it, and posts it to the
endpoint, which doesn't sleep.

Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/qrtr/tun.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
index 3115cdc7d08c..c74eca310f08 100644
--- a/net/qrtr/tun.c
+++ b/net/qrtr/tun.c
@@ -43,6 +43,7 @@ static int qrtr_tun_open(struct inode *inode, struct file *filp)
 	tun->ep.xmit = qrtr_tun_send;
 
 	filp->private_data = tun;
+	filp->f_mode |= FMODE_NOWAIT;
 
 	ret = qrtr_endpoint_register(&tun->ep, QRTR_EP_NID_AUTO);
 	if (ret)
@@ -64,7 +65,8 @@ static ssize_t qrtr_tun_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	int count;
 
 	while (!(skb = skb_dequeue(&tun->queue))) {
-		if (filp->f_flags & O_NONBLOCK)
+		if (filp->f_flags & O_NONBLOCK ||
+		    iocb->ki_flags & IOCB_NOWAIT)
 			return -EAGAIN;
 
 		/* Wait until we get data or the endpoint goes away */

-- 
2.55.0

