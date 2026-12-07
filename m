Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679219;
	b=CdSWqe5f0QQZ5crKw1xLeAGu6G2vOxSUEhpgDyLCXAoKy4iXuDS8deukC9VPRyLAxytL
	 xS89M5sG+9m8n4HYLM5OFlCGFSoB9f7KxvpLlqGQh10Q2JEPv33UxELw2MQe1COelC93f
	 DzZmZw5BEA0cvdU14VynmXhKsTv8epi/kJ/JTpsVrWH94PBbOP1kUCxxvjNPXSQ9qKW9a
	 PL7zDccgyucYzdLzqEd+TUJncdIR/GzbIwGNjydR18d7KI7Qn5vBhezfMxb9tu0Nyesea
	 j+25Crlo3vcw7RixSHEibjSar851gJ/+Aukp7GMWhPvWSLVwU5YIfAhuMCw+iiNV8cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
	b=4zT30UM57DOux4KM1OR2Yg325Kp4bDEbvUGPGKvmn+pMdGevihiYnIABMvf50F8NzqUm
	 BBRxMocWZJMzDssd+h8kOGDqm3QKjYuLdhjwtHo10yigGHH/3AGov1IEkX9dwCiVxh3Fm
	 4dtu1OveOPQ+IlKhmVtiyTvMDxGq5MVnWb1HhY+0ZoWogRd5Wi0HzhAJxARFbYshrsJDI
	 AyxjifNV/2++fT6ANcLGRqAIoI8bhkvcrR4GoW1tkvkklW86nQQVjikxX+FWsm1k3BW8k
	 9URZGxyBXDh/uZbAKdvA2R/urR+Jy8d2zlMKn2MprRYOxnOmpWgHf/N7ye1kuuVDXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eJ7+vvrO;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A37606A33F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A37606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eJ7+vvrO
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-18818daa3e7so182406c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679218; x=1797284018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
        b=eJ7+vvrOUahS4Z+Ix54xlkcs+x9hqhWC5yAlQawN6lX/aU8VQiwGTWAETdLK3uO2aR
         yXcDsELnfXXtXx4WP/G/RqkLRfi1OxFTAtEwD3XlfzeIGaDlu4LJiCMNYU0krC494aMX
         Bi7hm+N8D3oqBdUcspYE/onbEVfFGcY0oiug5CG0m/HV4HVFbnB3Qfxpsn0BlKMxWj+z
         O7YKMagk68SxeOWm09dbhOBqs6xQAxPa2mnTBClMtgunHX2TXllrG5lWVtrcJTlXCNhC
         vCYcZG6k2+vy/4lFHPJ9N5KjfjH+C7hKnrf+A/MKgEiApn1jphdIAS3zHfnRkhI2krnn
         7w5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679218; x=1797284018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
        b=mUDnW60lxlhm0iGDNMG2MdZ3hh6nixmpS+ssG3oUM93lUFvDRqHqbdXYcJAvCB5iFy
         vns5DqpBfR2HbW6VxSuKqbfE/Y05Qv2Ccm0rTlFHhQDMPrHVgBxygEbEUkMmm6hryOYC
         7gL631ed0nXqvr1pfTeKIWjHP6+21oGbAaH5wz3SjIPFuJYb5xxLXY9nB0kYJSjmKVuz
         P2K2efp+Fbv7vnUPnHWqliC1KCIDhVH96Vut/MmJxgoXeZDmr5KbZyrGBFD6Fu4jbR4a
         6Y/JLdF0cJRtpkgw4+BweLJPZITHLikdW3Il6CCdk+3oo3IhsKxlAh/OU9rCEOa/MF56
         j6tg==
X-Forwarded-Encrypted: i=1; AL+hErFFfeTulpph/vQ3nSPgAkEBuOutqwNwLNaZLGfF6DWWojCzGaftmhUKZNRrPxVzNBOJ8IXsR6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pgHEOZTOh5Vz0+jR6gVICuJ5WoX5gB5zCHV+0fcRcv3mJMXzR
	m/WUYO3fgoHrglGU2UvvyOmyHdStnTgVqYDdPOX5vjNErwor++lcVltdhq2M2o137JY=
X-Gm-Gg: AZFdTZfgDU9Nh5SM5cqcffqni0NjzyWsNXuofm69TKzs4nWjmet4vEPwAKvWav6aYKL
	owbdd90TOhcTrOSEPHwSKm6NXuVGAnTPk2ffu/dNTZVsIXWiysAWfLtV7HIr/KOzk8vLppVuLNm
	reAqGtdZYTttrIClvFYTiZaTb0W4Hwx6SGwnnl3r7f7txgXE1axYWDSQajoDmuP7D980wi9MKcZ
	//RQpt0m6A/XVFYFB+M2+B/IIEb3CXlCfH1AbKI6lLc/u9yDJbV+9wD/pcwKeM4BgBdv/vzBChW
	EaH+SN97oP/62LX5l9pZhH0uDPmu7FUhoyk1ejlSFra/FlDlUViPRrzSOzl+W2fZCQJq+Ay22fJ
	gVw9qfc2sSE12zNMi+IiQLzT8as1C45PUWy7/BaZ1n+mGSAY6bup/Mk8XIAV5JLa5pQWSu7SKbA
	NKZcL0KUhbF1di18bynKtovLrhD+3MMvtnIm+SUCdx2sz+Mu6dDQ1YzEMN9IxWaOs20PHQfemdF
	jS96Oo93FCunZTqR8MrvMGGS3GzAJEVLPfaLXOccf4MZOT+OUuQf1mMxcfHb/CVBnyJ2hkvKwd0
	tEUR+qgwx7M5ij13i4eA5VMCukqBJQCcv7/tt+lEZkvodjStHyCV2TaUo/RIFN7zNnePZQ5S3bN
	GyZRS8UyL5l0V+ddbKjTjW2S0iKVnm635WK+Hv0qugDMNRMzq
X-Received: by 2002:a05:701a:cc82:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b5f373d2cdmr723832c88.3.1796679218099;
        Mon, 07 Dec 2026 13:33:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:36 -0700
Subject: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message reads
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
Message-Id: <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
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

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and set
FMODE_NOWAIT on the device file so io_uring can attempt reads inline.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..4662cf89d119 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1398,6 +1398,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 			vqs[VHOST_NET_VQ_RX]);
 
 	f->private_data = n;
+	f->f_mode |= FMODE_NOWAIT;
 	page_frag_cache_init(&n->pf_cache);
 
 	return 0;
@@ -1852,7 +1853,8 @@ static ssize_t vhost_net_chr_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	struct file *file = iocb->ki_filp;
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }

-- 
2.55.0

