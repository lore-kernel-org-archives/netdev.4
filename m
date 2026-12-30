Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643765;
	b=ZIrSJdWsVYJtpbUR9u2oscZ9gTTS0CW2tJvqiT2MA46If31HQJO32QMICgFx+VLmSmwn
	 IqwWff2gd2cnwMKQuxi9U1CF1gCaOfVsX2/XAAbi3ceHRzYrM6Gv+GkR1H9OhJQPXLEXS
	 iSZheXbhysH9NB19v9vZSPXuF8Dp7j1oql4WSYSzj1PcqUGBpoQe/Znc1VMWX5sPlhe65
	 ethEbe6sYpOexHAv5ZXuPola+MbD8iaZC5Wc88ydCdLfVNQgzTxaBWfHtO8A/sdnReOJ9
	 WivuercuLbTDB4od/u30psFuRCUmnk6wh/+V0+0/SE1BuL6HGN1w6Y4U4oblRAOQ9OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
	b=rXo4p3OCXATqP55bQpCJ0rTaRcTrljpYVJKv8vwRxyqOuOnSpExJ0ixvB28+f88QbKG5
	 ZIjbQ9w+BFiPuuSpOD0yFOCoGhuSXRe9YgvCUmRXHLWugxk5HAd80eXG/RHM7CZsRjSc4
	 48SV3NUxV+JyHgKMlBTkMB+f5Midb75Dgi0cjX18kz53TJttiwwG8A3gs+qji0PITXrvE
	 kIxE4pozK2nxwDYfKnXqHT2dK9mXgUGOm8yASCIgw12pT98S0zPt+feqXZnPx4RX9nj7S
	 10L8j3UdmaOQSNCb0RBZpjF1osgVnCEyMGDJbegA5VC0DM+QshQCO9ZE3KsiV4mMb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lURnc+G7;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C34606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lURnc+G7
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so11091581eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643764; x=1799248564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
        b=lURnc+G7TCIG6N0c10El25GjTM4bzWpbpg0CDeTl+zX/CKfd7WsRr7V4maKfpiNoiW
         lQ98Z+2p/wae5Hd7c8gvz4aO7mS9KMYSbGjx/jaS4HEGf7o4m4cu0HT3NbnkemtkesN2
         1KlXQefDJelVutrxC82qBrop2brZz2mYFZ8QAlrbH+dguzb5L73vG6vx+/H5W96L4eJ4
         EsLtb4ND7K/sfZPxzFKkbbdAQteUq81EbtFHIgSB0Jah8gnOhOjZaeAsKgRh9hRcpK9+
         zeGd39htd/o+UYPlgWbNdswRj9wNQLdLrBjfXDZ4ZGgkrHSJnKczlnndBOPR5CZfAKpG
         aFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643764; x=1799248564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
        b=kFRsHLjdGxf7cMpfdXa1Rgv0j9lvJ07JxH1zTavTtZf7BVv6I1zkOc65YA/rLKoTs5
         PHT/0gy3o7g3LFc0w8VYYTLIrruzzfidnbfYA0+Exs3tIeAu0UVFqpjUreYK0xYqyGhD
         vTBK5tJgVXJhsvCCALthW0yWSsC+MIibQBWzIT1y+0Px0oCxQSOyZDCgzaAVtsHERQas
         F8KcYeYYxBgRHSk2SCHimoVk8zGYcQc5QCNfOQGkj/DZzEiiEaHIB0wvYZf6nYR135mh
         oxjX4gKc/Cqay8D81Z9SxGIbNhO82L+9vZAA2ndOufxiQBjycN200dl4S/n14dj2ONm+
         boaw==
X-Forwarded-Encrypted: i=1; AL+hErHbBC5zN9Qm1Wiyrtx0Dgmgz4Hn3OzfCRPGWNpZpWNErqoW+Q5vHhxQRbCmZQ0J9exQV7WWS5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU0yFmxUusdcqBtmEYCsUZvZCwFSV3D05Pn5AdySOT7BuqehiW
	yo/yT4p/uvGAoBV9cv/FSsPFuGeIWZPOgjJwRPENpVnJaKVCZpk169AMzPIELA==
X-Gm-Gg: AZFdTZdvx3BrBRUeVTofspsBxoWbnZcDPyNxJcu/Bma8ljvZzm44dEGXAF5TvRSJG88
	7LJmVG8OTOhtMkZJYZKIuZ/j63YHxYw0eCF8cLSKSjMLOEBDEFOTVk6j9QHN1NJUqvcEjbT+dV0
	Ctl+upgPeFUQbvqcvVRnjK1bLurcvpTuwZPdIwBSmCyXu/CTgdHnBpFHkaY4z3XnKMvYpgCAsen
	9TgP7NXHczL1oO6Zst0nU3PQdtJdMPGfQHd6cAcRT7NLklQh/4AOvxT+EMXU7a3+LerCSJk35rp
	UXwB0y+2jxVQs2VHLL0eqlA0sp4uuvTwLeApLCAQEZfrGx2O8+SKFDjcPzJNtLd2LGXq1lT0wKy
	8qoahOgtM46/v7X9egz+YRw+aoB6PetlzEfD4KzNOuDoFWzxJUhTAoXhlx1u7N6gIPshyzzSSqj
	2uACH+oRz3B+AsFwqxVyvgfuAK0rkgxBy8+tfXzwpbTmzrFx3PuxKCHzmugLXXv6prJGk1MK4pk
	cbj3yVZBvvwH4JXedW3X577RXFd6T++eR7FeF0ECZQPJET6vIh8gXL9cn8J37ap5PDsPL7mumbA
	8uk432CSaa+Xp3Vb+bNEDr31GdzGxj8YJWR0A/RqGFabPA==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr32375359eec.24.1798643763953;
        Wed, 30 Dec 2026 07:16:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm85490200eec.3.2026.12.30.07.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:16:03 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: st-nci: shut down SE timers on remove
Date: Wed, 30 Dec 2026 22:15:56 +0700
Message-Id: <20261230151556.827283-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

st_nci_probe() initializes info->se_info.bwi_timer and
info->se_info.se_active_timer via st_nci_se_init(), but st_nci_remove()
never calls st_nci_se_deinit(). If either timer is still pending when
the device is removed, its callback can fire after nci_free_device() and
devm cleanup free ndev and info, causing a use-after-free.

In addition, st_nci_se_deinit() only cancels the timers when bwi_active
or se_active is true. That is insufficient because:
- ST_NCI_EVT_WTX_REQUEST re-arms bwi_timer without setting bwi_active.
- Both timer callbacks clear their active flag before finishing, so
  st_nci_se_deinit() could skip waiting for an in-flight callback.

Call st_nci_se_deinit() in st_nci_remove() after nci_unregister_device()
and before nci_free_device(), and unconditionally shut down both timers
with timer_shutdown_sync() in st_nci_se_deinit().

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: 8ae01f796771 ("NFC: st21nfcb: Add support for secure element")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nfc/st-nci/core.c | 1 +
 drivers/nfc/st-nci/se.c   | 6 ++----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/st-nci/core.c b/drivers/nfc/st-nci/core.c
index 1ad3275e6c14..f535c8ecc3ff 100644
--- a/drivers/nfc/st-nci/core.c
+++ b/drivers/nfc/st-nci/core.c
@@ -166,6 +166,7 @@ void st_nci_remove(struct nci_dev *ndev)
 	ndlc_close(info->ndlc);
 
 	nci_unregister_device(ndev);
+	st_nci_se_deinit(ndev);
 	nci_free_device(ndev);
 }
 EXPORT_SYMBOL_GPL(st_nci_remove);
diff --git a/drivers/nfc/st-nci/se.c b/drivers/nfc/st-nci/se.c
index 607ec768eb7b..8ab18cb23386 100644
--- a/drivers/nfc/st-nci/se.c
+++ b/drivers/nfc/st-nci/se.c
@@ -751,10 +751,8 @@ void st_nci_se_deinit(struct nci_dev *ndev)
 {
 	struct st_nci_info *info = nci_get_drvdata(ndev);
 
-	if (info->se_info.bwi_active)
-		timer_delete_sync(&info->se_info.bwi_timer);
-	if (info->se_info.se_active)
-		timer_delete_sync(&info->se_info.se_active_timer);
+	timer_shutdown_sync(&info->se_info.bwi_timer);
+	timer_shutdown_sync(&info->se_info.se_active_timer);
 
 	info->se_info.se_active = false;
 	info->se_info.bwi_active = false;
-- 
2.25.1

