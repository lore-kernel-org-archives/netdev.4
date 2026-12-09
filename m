Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841354;
	b=DL8qxql6zCsQIBRORq6MJJqsflyjMCo6DN7/oHCJzgHbGO6Qfx6ISdZsEVLB+jiRe7EH
	 Ucf84yTSeoQJESVdWAN6fK3SWdtGaW31f57XMyBXMAG1b38bcR1Pv/d9SEqK5D77wC6sA
	 vV8b9Xn5XFP1VT1CwIBmwbV4yMrfohhZe+Evmqk5Cpx9dgls3JDwI4ZSXw5rzqznI1lu2
	 w+RDGmR1I04WpM+GU/VF1TX4q3ukOR6wS+LFyqMtkD91D76fn4vU4mZVf9JMBdCwuhcGe
	 4MxiQm+EjAHwYlBZ/zcM9R2fsWIciOufCcZ6vPfbkxd1EjR7m2xSIsQmjKM2RSBtNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
	b=HhgAGWOg4NziH+R+mSqJIH3qJm0vLdFOO8PMkltnwakvr4dpb4e3k8/bYx1Zk2BPLb6A
	 pTVM22gG8qSIqpS4Sc8zMYKBeXm4jHZjf1wvnKGpEKSEI257a2BP+O9Bbw9+44wXtTPHz
	 fEiebc/7SjmLCvdLsausHIFpsGHb3iaJk08KmK76TzJceVJc8u143ra9TGwU2th7Ry+T5
	 uoEoWxoOv9NAOt4BL0hoXI9ewpMWY8cI3aRud4mt4XiVpNXcQiF49VhUcd/2U5sERrkL2
	 coXliGcfHbo+J7zUhG4+aPsl09QMXpmEAERNalRwokgZ7RSVEwD0x1XilSOK1T32CwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U2bAWeGk;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE940606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE940606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U2bAWeGk
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4af81963f35so813223b6e.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841353; x=1797446153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
        b=U2bAWeGkh/lKrBfcv+KI/IPpdOqy+4RetNKn6ATG5wGVAQonAfmfvwT1Mz163r1o3g
         2o19yLWIB6CfJzAh+LCxjUxLAJXqWJYLTk/5eutI8r7jv1IH06sC4U0fBJbZ8wxwyBXG
         +PEG16CsnYvn/s4x6nbXDJMnw0Gg0jIvmhNxvJVr/2u0GSubw+P6dnHNuFNxeGJGrntB
         KD8U91DEbtwWsWjmnL6MAZqFRndCwPTemlnC/uVExFCpVkVyHyMPBjMxCP/N3l7LMJwb
         M3P0L/xeZr+gchl/RHgBzove7zi2mZ12av4bBD+xPQ/ztDj8gqL3yOTJzJhNGD3CSYon
         P0Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841353; x=1797446153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
        b=iv9HWbDCnlUuNE09cNXHsQaX3ml8h1PL+MNTpTAeEyc0qf3nwgClF6QiilnCzJAkaC
         S3Srs+GX9jItKirCc1CtdOGmxY3sQoKVGtNdUHiASDHNVaxN/XFQD1zn2MsRfagvhSWi
         QzxpwC6Qv7JHiEuDStGZY1ztatrErXJC0Y6LrI6h4AlORkjMihrfrnxQ2Z/cDZq2Jr59
         gXJyO/MohKLW3I4LcHhX6KHmXeqTZifXHGJ3/BRrPQAb+T435RIyseMxgRoWNNiXrD6l
         SLmvKjVJfbRJvbD/zy+IwJw6i5x6RRQoJ1SoD7LjYD3S5kfisy97XJYB24Xwm7Kndz7m
         E1Ug==
X-Forwarded-Encrypted: i=1; AL+hErErH3EgqtT0U+jKPMf96W6iOdBk7Go90ZPLnAQsGnxOYdue3Bf63z7og3gkXbkDDKEdOUFVIho=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9bk82auc2zo44S0oZom7CK2FXgZoTtvHZR6cwztBagqSJhGXd
	xNoBA7ThGS8KkCFTZ73aYti8TP60JoKxECBQJCKnyKkoZxQQ6jQasFBJkvxYQObvogS+Avd8MVh
	XL98BYTo=
X-Gm-Gg: AZFdTZe4hwdFu6KINlbL3/1qoesLI5f/MVaMGUaRL8fx7It5G9NhEJO51a9CfeJWg/T
	TOFRiH9+h2GMRnAx1+dljvhcpe8Qfz3idRU6Lvl6ppOtElYXCcVwynX9UTErEVLoIZFjNFeclf8
	TGfPF2WoVxgJ/ZLY2gC9IewCAtBoEno0VNKT87Otm7IZOe0jhAgwMIzN70BFytGBTFJ3BYhrWdt
	B0DG/hSPcochi6ZY8kFq3s74xFx85630uDPputO3cBlBvdGLU5aW07URpGBCIYEwbVU6ZugSWx9
	I8Dfyl5s5GMHLp/IhtiqrsNTh4mwDSo84TPDjTIv5lnkZKsvkqmRaL/g9ENPawgkzDNnbdBs45B
	ZoAZ5uDQhURytymtopf6C4u7N50FtMdOuWZTKzIyrtmBoKZwSKh6IBBzdq8YO9tKXafYYn4kk17
	dKaJxuO6dLI2rxUkV0LiIe07D9XftodPMJm2kZ4SmqdGo+qiofMJwAH2nfutmUp0Pf3IXVmnCw1
	5u2anczWkDn/uPnsxnzfEwT15Bcuh6sFuH/B1FWaNF51AI9Zscmd14ZQs5zw6QNbbnUrTcDUKnV
	LtKHioXLxZ3RTZ/8xgxEgeMhHYtaQDZ66r/DVQ1vZsyfPIVXqhNLHiL3HwTRuZfPx8LboRqxpm9
	/ozcU2Uqp9JNEl1CfGQwPZa8gMC21lWBpdZ5mKbY/OAEUgW8L/ThSBL6Kg+LTowPAjjib
X-Received: by 2002:a05:6808:4f07:b0:573:399d:d487 with SMTP id 5614622812f47-57f93e7fb1emr2718327b6e.65.1796841352908;
        Wed, 09 Dec 2026 10:35:52 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:49 -0700
Subject: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
Writing an IOTLB message doesn't wait for anything, yet poll never says
the file is writable. A caller that waits for EPOLLOUT before writing
waits forever.

io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
isn't O_NONBLOCK, hence a write is only attempted once poll reports the
file as writable. That never happens, and the write never completes.

Always report EPOLLOUT, a write can always be done.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vhost.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..9f145a9dc7c4 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1790,7 +1790,8 @@ EXPORT_SYMBOL(vhost_chr_write_iter);
 __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
 			    poll_table *wait)
 {
-	__poll_t mask = 0;
+	/* a write never waits for anything, it's always possible */
+	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
 
 	poll_wait(file, &dev->wait, wait);
 

-- 
2.55.0

