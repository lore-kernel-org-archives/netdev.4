Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997212;
	b=zrCO66/Hlb0+upoDOqEqxKsjL5LKqUFgG5Rnp9ZZEjx8bUJKrZsX1VaDcN89OYtRdjBn
	 it5RkpzSEOM5++ZPVPLhSR4WxgRVNBvNc/dGj1Sp4BW9oY3WKrVqHddxYckNCot9TIhNh
	 vLaqDK3kJ9CZ3XUHx1m5uPYyKtsqIiUHH9EHBBbXPYYeo8Vgopmrl3pMckKbfgJY3OKgz
	 1yVHMNtdTKoCd9aNjr5VT9tcMu2LV68/mEnhTTsj+9GpFaZLTszQam16Bg5Y+62orbdIS
	 PxrthH44zkMBtcjNXLRXZmF3pLYWDILviRMLmXnqSROzoKSADDpDdpDtz1xaxUoL6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RTsk+AfDQMFYla+ab+BAmMqQmP4uypNP1vHpM/OkMhQ=;
	b=woaiyWmHLh3IgBd8kqjdfoEBZEQg7hROiflVyeQSzPaWKCZXFT5q+trcWHirQfePIEAF
	 +qqkpWPjC9sPknm+yzHcdgQ9JOGG5I5t2NrkZAVuGklK9kRyPZ1aqEqqhN7X8uQMXnaBB
	 2k0ATpYQTBAbJeoN1O7nvvO0BlnosnmkjJ/XDFSJU7zv/bFn6csXSus/cdT/Sj4S4QJAR
	 CGFk7D0d1HKlbyyyf1uzL6gq31LXib1G1qh0ByCGaRdNXMIK6rm2P5EFnVkBr+PQp5XE5
	 XiV72Zkv34yFD2S2AGW6LPz3gDWOfJs/SsUkAE0z2oF5XwlX7KCLHr4V0DiVBxGIdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR7QLLp7;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0B8606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR7QLLp7
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8253bc5a613so6243576a34.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795997211; x=1796602011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RTsk+AfDQMFYla+ab+BAmMqQmP4uypNP1vHpM/OkMhQ=;
        b=rR7QLLp7upvJbojv8deTjV5gmXRxZKMDWT7sZMieK4vU2f3sf3Kjg06JqijRFs04kp
         Z705HqXaKk2J8m/XZAok315D8PVB62N+pBapo0sWMmcO23mfHw3ztDfiFLS/XqDZeOJK
         nZeIkrKePprTANOFuQtcLqu+phlm7S5ED0P0rTsYfjKbbkC4/n3EBFVDDsQ25fAUsPTp
         48zv67Tu8RxXc1ALIboQUKWJVg3ZjwH+kcfT4l/Gt6aI9D4tyzGJ3KQwizIbyZX//qsf
         6AxGCMwUgxiPO8Ru94DWPspumfBfDt9chFZ0mA24JnEaouNwwoc/skRvcC7PbAtt302x
         Zmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795997211; x=1796602011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTsk+AfDQMFYla+ab+BAmMqQmP4uypNP1vHpM/OkMhQ=;
        b=O7MkS6fDO79OHUK8fPuid0XRrTP7dOLJ/u2EECY8zeob1rHJA9xK5W5qI/2VqryrtE
         9qPoR7ZfpzotjN2GI8LZdu/erZqIp9sY3v6UzsK64jbhvWVeW4O3raz7gKSJELPzZUK9
         pkdHzzvooMf83jgUIWvJ1sLWe3QVmsng6lFCtF5vHjmsQNf5lhJooMHD9X4zs6JV0+Bm
         eRXrhccTiqwJ/1brc+rwIyjfHg++PGOdzKu+llgk0HQKxdl4PhbhUKJ1kx5Lsnx4ep/a
         xzuX8k44GP6gXDV8z6izMfW/jkZnEAk7Jrb7ad86nYacgbHJYNJYM0NC3XQswh2OFTk7
         fnmQ==
X-Gm-Message-State: APuU4Z8ca8u8wQcILFVwW9vYNUzmfCvW/450qR+6lD9ZWdE3G/G3GiLk
	4QZ8ElXjif5zMhCTEUUf2MWJ+0zQ8mET1n8TAIdsb0m4g1vJUU2b4Sxf6H7OUw==
X-Gm-Gg: AZFdTZdNv32yf6Uz7w0eb3mWXDKzG8PWw/L4QQHOveI6pa6fTBaAV0OJ0fB3lMc/RcO
	tUiToqlbao5yWGzVJ2fE5nVXbGWq4b7qT0TPF/FHtZZ9EG0D2cVRe/LRXh1qJL/LKi1lZ4tcjsc
	3RHqpDypAD6nM1jyu7wN1GgtqGM6COqEbabNYCUhOzI8mtPTuDBZEKUz3dsWHqzWTB4btE9GtlJ
	dRvMIq55E6+fHVt2gwPaLuVXu6FVap4HHRQFcxw0w1O5ipUZvNMuaZQYcvs95YZz2q63d8T8ysu
	KeLZCZF28bbXxe6Vnk520AtJsjsOSKc2xHp9T4+uyDIGyCivy4QNdH4f81YYos/DlYcUwU3Qk7v
	b70bHHHQtsEIhSOX7jlmpszIcDfe2amc/NaRbXu5oxSq5gkXnQIRID6OECFXwN0qY0gibpNTk3c
	X4PE9Msuihx5GLlDFKv/BYQ7+nuWG61RpEQ20DlRVBbTlMjO1FxuhFrnSvrFXSkXrKZC6hU+HSc
	++DvVn7WrY0ZakbMQ2dNy7Okb4CN7d2XAnz08/6VYLagfQq+MkwPgWmNUF1hO6AKnFhzDLEPKGS
	xErHjmY94oT2bVU4/cRS/9UGR5mkKbMKI180ElKbzM0/RnaZRFkkARAqEbVgKmOxvawTPxI+Tl0
	8fYKBnbhrHuEESOAYSPh7p2Iyccm5LUIjTJqPcX8xD4b8Lx1dBDfrkPoEcqgOad3qiMU=
X-Received: by 2002:a05:6830:438d:b0:84e:4a6e:5ced with SMTP id 46e09a7af769-863159f0374mr34164720a34.19.1795997211363;
        Sun, 29 Nov 2026 16:06:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639825528bsm6084751a34.1.2026.11.29.16.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:06:50 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Arthur Kiyanovski <akiyano@amazon.com>,
	David Arinzon <darinzon@amazon.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net] net: ena: reset the device before freeing admin queues on restore error
Date: Mon, 30 Nov 2026 00:06:33 +0000
Message-ID: <20261130000647.1158646-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The ena_restore_device() error path frees the admin queues before it
resets the device, so the device can still write AENQ events, such as
the keep-alive, into freed memory. Reset the device first, as
ena_destroy_device() does.

Fixes: d7703ddbd7c9 ("net: ena: fix rare bug when failed restart/resume is followed by driver removal")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write this patch and its changelog.

Compile-tested only: QEMU has no ENA device, and KASAN cannot see
writes made by the device.

 drivers/net/ethernet/amazon/ena/ena_netdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
index 560b20a5861c..5ef9c0967bb4 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -3370,8 +3370,8 @@ int ena_restore_device(struct ena_adapter *adapter)
 err_device_destroy:
 	ena_com_abort_admin_commands(ena_dev);
 	ena_com_wait_for_abort_completion(ena_dev);
-	ena_com_admin_destroy(ena_dev);
 	ena_com_dev_reset(ena_dev, ENA_REGS_RESET_DRIVER_INVALID_STATE);
+	ena_com_admin_destroy(ena_dev);
 	ena_phc_destroy(adapter);
 	ena_com_mmio_reg_read_request_destroy(ena_dev);
 err:

base-commit: fad0d57b12f6979bc0127f0a4f704c6d7177ca78
-- 
2.56.1

