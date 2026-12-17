Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466535;
	b=tcwLX5J0TOlcQSFK17fjge208QUlQbOAMW7IFXGFZ3A7yWOaRORLjUdzwAI8vWy5oduG
	 4mDdj8QLwGKA/ud4P0Q4DQ147Lq3D/ZOmdrUztIrRw8/75myV0dHp3Xzj0NtDBqxtDMf7
	 6BpnOaoRAgMYyvJwTjZU7TvqY33LYXRDNBY2XXqrqh5gOSzI9EXL+fENbkzmiaoGx28MA
	 PgERenk7ywWwo1vHRKl8K/69ZVG9nImf8UYiKATt92Im/6n6KnSQXrTMdrqPLfZL+eQKU
	 tEJDgLdwSMGnvOOTgArUoVhs5LMVsPy+0mpO29R+U2f36HdFJjp41MU9BV5P3l2sWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
	b=ppw960fWLOJ4iqjOCdsI4/cu5TRGEF/UrU0lu2XOGlVpnn0iHSN5qrKiEnuaYhQ1sDZh
	 WUYObqJAVp6FTu55/JTLG0BwEIA9VFlWjazvO8BZ6BuIxo5CPACRr+DmPaKo3ydIrQfco
	 LnzPZFNAZ86aKSQeAt3NsZ9UsZFsaTZzpjeM8Z1x7F9FPU7ghPpfQtErTgZ7nf5drLFLf
	 TWgXdqNO1Fft3O/XeYivEYeG6Qj0dkjcdrm7rEkXNrfE74GZGVHJqXAymVqWqaOxQCJ7Q
	 DzNnS86n5QgeywecoSh082hHxpbWpgDZl7IcHYf8pLTdjpqUOTQNbkX+FD1CJPm17dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Xd2141hg;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AA6606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Xd2141hg
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso182315eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466534; x=1798071334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=Xd2141hgIpXCuZHR/2tHwbZHstZ4Opx5ANhu1psRQL1btLOJLx5mX6F5GAXxvgj5lh
         H2jsVbe1xp6SIV9WGb6Bmv67Sxe1rOmh4zpJ1EafZcuC1/7QKeHH+pMPTB/JMOKSomFn
         L+CtQ5NP2QOQDV9+BMCnOq4zbNKMVZBICu9AOLdu9KxBTaU1Qj+LvksA9eauWpwKOY0C
         KtDMJ0RgAC55w+mVdsTwid/w9nHWgYaP8v2JmVeM6Wj7GWIxnOUsBTBl9C7/T+CPaDi4
         pUkE8LC5dlKaWSoIaCAYjJwrKRErRk/b6L8Vdm7PXEAnAsdOUR69o6JapvccmeTFdTmU
         F+pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466534; x=1798071334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=goyfcgN0lMMhIhG+sp0o47UF54ic3RqREhw7h8WJm+Y4OudTY/GcY7vQbgr/GbVL9r
         OK2XvDbdStE2TGwi4i0bWj03N4/t7MdeOFQBRNxCg6GQ9Km3BqYdD8ncWzKCszqUI8Sr
         RL9CdJdy8oyo3YAWut/LV9+ikLe+72vGW1KPlXdQQc1wZqP639rvdle2vLGeC84IwaiW
         hJx6pWAWWC1DrTFmvGSN08qp7FDZamRAzjsN6Nq6Hps57UjrvmnPQuaOYniTJFwoVXvN
         uUt7OR5DCUyuVeEuOPTnmjJGvqRTYqz0YhY5Z0tdpfaK0rWZD/NcQoPL78TPfyTBomcw
         V+4g==
X-Forwarded-Encrypted: i=1; AL+hErEYiZ74ugFFRkueJyXbJRcTkQLzmsxF8NJyQt7YKuL0ZhsegPGi9jwYcBBCDTXiUWTeyChH3z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6eLmMUXKPgXosyXlAjpojJ+pKwNpHuelVC0ed2m+4Q3emkJED
	nFvN2JHTgGzd4/EkD+43Q0KKntg8uv1OF3I+WE4ueFSP34KpupketfJgBkuzCGFaI+cU
X-Gm-Gg: AZFdTZfHEjG1cRba+xRWpylISwivCH+yrzG3AfFRGgUIZ8aVXcNGdVGsyOc56VGA66Y
	xbTKUpZbBmI5pVt9Ob6Smhpo9cAq9uoU+ojcwLJZclXl1CBdHTmQqWSYoprOwlLieYGcQge2JWe
	cdNeTIM0wXOc468OjM0xKTcd0/5eaqNIx7wfUMEPr6zZWtOIEwdRPpQdURJLv4gLJO0v3jLqzbD
	JMbv+35/tMxbQpqU0Pk9GP55AaIS1WSgpdzKxGkI5LqTL3RbOLTeSZKsmfMKOUHjktKHBFRTMbu
	xuFWiMn5PRLjxEe87jnE5SNeG+ub+o8cGaIjuMN7ekN4cP6mog8k1B4IAOnVtIu3QV1GJU7XDgl
	/9KCgcSPYnFkk+AVqNGzhAAGYaQimbhTo00+b39qMgR4Rlks1fTxNwvjWv81atn/aZJO1+z1pIq
	bmaaNHA6HKAvhuujyn2FIr82Ssfal0TqDcXzoep35STEMnTidm/yF8kl0ROIlH8Trx377hb3o/l
	QrQXa9zDUYkJhiiLk0wQTUW12A988BVdcPdDOfYRB5sw0sDM7VBAumB65nNXuHb8nuABhO2VRNp
	6KoS21fhCH755nUx33gCYzPCYGEqbpZTGBbEdtil/6t7byn9DVVO74xaoL0aOL+6pHB+PbE0zMv
	bQD/+vyPMWRoJQOp8knazfjZqFr51euWBpQoAxXuZ0PMXVgTiK3IrOecgmnnPQViyQQxHgX2DB4
	HBEziLmP78A3ij6rQNOtphSiwffbJPfCzY
X-Received: by 2002:a05:701a:cc14:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1bc0a410681mr26231c88.5.1797466534463;
        Wed, 16 Dec 2026 16:15:34 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:34 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v3 2/3] vsock: clamp SIOCINQ count to INT_MAX
Date: Thu, 17 Dec 2026 09:13:29 +0900
Message-ID: <20261217001330.2669971-3-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

SIOCINQ writes the queued byte count to a userspace int, but a virtio
stream socket can queue more than INT_MAX bytes. In vsock_do_ioctl(),
the s64 count can already be truncated when stored in ssize_t on 32-bit
systems. Even on 64-bit systems, copying the count to an int can produce
a negative value.

With INT_MAX + 2 bytes queued on an unmodified x86-64 kernel, the ioctl
returned 0 but wrote -2147483647.

Keep the count as an s64 and clamp it to INT_MAX at the userspace
boundary. Preserve errors and leave the allowed socket buffer sizes
unchanged. With the clamp, the same ioctl returns 0 and writes INT_MAX.

The Sashiko AI review agent found this issue during review of the
SOCK_STREAM receive fix.

Fixes: f7c722659275 ("vsock: Add support for SIOCINQ ioctl")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 360e1c3d4fae..f53f58b6f1dc 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1591,7 +1591,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 
 	switch (cmd) {
 	case SIOCINQ: {
-		ssize_t n_bytes;
+		s64 n_bytes;
 
 		if (!vsk->transport) {
 			ret = -EOPNOTSUPP;
@@ -1609,7 +1609,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 			ret = n_bytes;
 			break;
 		}
-		ret = put_user(n_bytes, arg);
+		ret = put_user(min_t(s64, n_bytes, INT_MAX), arg);
 		break;
 	}
 	case SIOCOUTQ: {
