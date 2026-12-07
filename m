Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679218;
	b=kyPg5MD/myd/FE4k0djQrPZ0LeN3p6yjXSXQhT2NaLHgbUgpxu9RJtrn5c4gE4CZ+PHA
	 lIRZIbPRGS2SqIf6OKwveUJ9tzV4w2inDgiZZrLhZFIZ/uvSX5eB3SvUESobJqgMN5MAH
	 CrkQy3a0KE2hQmV10H2IuG0H8paQX2XRFfuXW7I+zjBcpnXtZ1jHXGgjeJf5b3FWGZ7Sr
	 NirNNwaEb7K2kPhSiYlt4Qs+GbRmcu6x0dgwibz2U9vfJjuzxa+9FFDRkcFUieRmNc0dP
	 2KcYxu6s5tA76pflPFx6HwUGsQNmDXxfFHtoiwNlEYUiyl1C5zN24u65sqGQbKOAcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
	b=AhyRjTznNNOWfDFamEqMfOw7Kw9ldg7J2iECETuDMrXJ6aSzMffij7CT6UU0Lq9qfUyu
	 5RKKuWa0z6Js6AOYunW68h91NGlUukYHAFFz/m2nisaAmjiDO0CTABbXYKBPnEtpex7c+
	 h1SJp6ou3OmC/UWhRPSsWBw2N4BuRmdK8ysqriF7sK+vwyr2FV/+s5vATewLQG4n4foHP
	 diYOGZslcJczgoxAMxrYV3toGMALG50hQNCEexvvj3niZI1X+tL6EsiXk5uqMREVUoBiu
	 Jrc2xFH/Kxj1mXtUkNh3VDS9o+XAxgzk8dJlgrmowA8ne3ZdgWXfBHKTPtqyN8cgnrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=smG3mJMD;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22641606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22641606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=smG3mJMD
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so400889c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679217; x=1797284017; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
        b=smG3mJMDIJgo0fv2gEPgQ1N5x46ASaAH8P7DedJfFMpynr8FmXH+B9rpbQ73xI10w1
         IixlHX58DEageCZd5wBrLoN78EZoBetcJU5QjYZ682VGrRvUQRRr7lhU4s1QqF8B1p6s
         PuDTHaYcu21bb4siGZKF36+0r34r6HOaqaqyT8YNXuDZLysP93p4GxkcpGvA3HIEzkTp
         09U+dGwvvw3Hlvo1rG051hC7KOjzE5EY9F4KjvF27TjVlLC2Q1IKGfejk/IkMxCopWfu
         sm3GAQxV3V8oYkGTEP5Qp1w/J6/EAC6lJj3O9ldAR8RcoSvKg3y0RMlSADjo2tcdDnxr
         Ksgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679217; x=1797284017;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
        b=Y4aW9V7PDK6be3qojmcAIUVQ1zlfJ8UMQEw4wYw1SekdyU+fkmSr/3F1hIaLG+sp+Q
         GBbo/EeQDL+5tGFp0tKZFUfc1RPORKh/8mWOgO2Rkvn9r3XMvKrvNU91G/IEX/yeD85C
         JErV7a/UWE4qcCIPCIccvDNPAVHLhL/36OgGRKzBqAPp3a4IclHCYUAejVGcx4SAy1Dt
         9iIHS8l0WbnEwPLu/rnu8/9nPlWqi/Q4ZnaFxeoauV+9670v8KMhjhgkJi2jdWRFnc+s
         HMyntkA0j/nwTEss4UHlEQgRVbo43VHfz4TJsvmpiJUIfu2bM75DvG94+fjEoUFBUMqL
         7f/Q==
X-Forwarded-Encrypted: i=1; AL+hErGt9K+b1xukzXSjvUxqPZh2BQc5F2Qmuc55CH2mUxF+NpYw5IbDuQtS3I6gTJQQCWInX+/AQJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vhNY7xnPZJHt0fvmQ1YPirpMp/KGNYeQUSH+ICx2L6kKVPGHY
	A+B2WznWUBnxCWWrxYHTgPhCigl4LEP7p5Yd/U9hFg6SXLr8DE1wIdVpnP0tGr9sygQ=
X-Gm-Gg: AZFdTZcipiOQ7zj6s3GecSRNKUnKCythAhfox3rHoY3IVu8Rw2IAb/Q/nqyjdW5QY1i
	4/3TuolSeJfN25Y7mn+XrAoa+lsMGRjvGcdEqWykTjx2wymLtIDyg3yv0cQCBD772CTuMfM/7HI
	B6ppe+gupwt0DmHRAzP3uX3cURt5cMVJYNRpTKSQQ4b/JlaxHxZgDQbKXH961Xgve8JuUhqRnOA
	S3LAPlu1UR9YMW1yF4e/xz9TM31OlDCLlD+BXZguD8Y01WCvxzJmecDBHbA+VZqT9dcdvWf3a96
	1xffYzac0MKAfoV5y85ONFtjBnXZU+gdnfw+ezf5Dtxda8432HX1MoHz2+HKkb/+j8bf3rnoQgq
	ZlwuBRia8G2soV9ArPAUMA1Sht74gHfQ54dPHUYBSiAM5n+buU+XxVmrhj99sFaWzhk7EFWTYaG
	kt8yGEQOdotyPrlLyLlL+usaHrq30GfXC0CUoJ0wBwS4b3yr2AEFex16pAHBuBJ9NBzmnx+mz9s
	dgCZwCdpK9RTZLXPEP2fnBSNhmYjBDWilnMOrMkzKYWQ68xdl4JmhxHuYqqYIHBoSkadh/7BTj1
	9Gx53Ev0gLjINc5AYvc/VIBT7T5L+UG14Bv7lL5UKPsYg/z/FwCOBQERAhxHPwvtZ6yoIZG4Pm5
	126QEitWL3vKnw7U9cvo4JAgwl0EiCF1BNZyQ60usnvGRwupq
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b5d6fd1b65mr12270194c88.0.1796679217059;
        Mon, 07 Dec 2026 13:33:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/3] vhost, vduse: honor IOCB_NOWAIT on reads
Date: Mon, 07 Dec 2026 14:33:35 -0700
Message-Id: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWhERVXEYuqoWPRSqd+EnF3x
 fJbvHcBYyBkaLMLAu7E5F1CmWdgrHYzChqTQRayLmWhhPOHpih26zmKytQKG62xqSSkZA040fn
 tuv43b8OCJr4PuO8H4OtIC3AAAAA=
X-Change-ID: 20261207-nowait-vhost-4c67e8aae842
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

Hi,

vhost-net and vhost-vsock IOTLB message reads and vduse request reads
only look at O_NONBLOCK when deciding whether to wait. Treat
IOCB_NOWAIT the same way and set FMODE_NOWAIT on the device files, so
RWF_NOWAIT works and io_uring can attempt these reads inline rather
than handing each one to io-wq.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Jens Axboe (3):
      vhost-net: honor IOCB_NOWAIT for IOTLB message reads
      vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads
      vduse: honor IOCB_NOWAIT when reading requests

 drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
 drivers/vhost/net.c                | 4 +++-
 drivers/vhost/vsock.c              | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-vhost-4c67e8aae842

Best regards,
--  
Jens Axboe

