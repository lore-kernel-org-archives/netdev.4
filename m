Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194529;
	b=DR0/Ux3k7Rvj2hkAUa2+3vkgyg6LKp/pOFN2BwA4r7NJ2+a/P0Nt5I0yqJkOjLZvc1yf
	 QVW2NpRebDzRfasqBrLPP/B1sKUtxMOrRHwllWx8/S/eDjbIbGV/ymPn7vJuEov1shATS
	 ATpjASRqG1ZERaH66dOluFV663nk0kNfZ7OxAR8KpJztkjuRfiKIXscxcENwWoPpQ+GDp
	 6b5aMN91RI2+/JFEroHi8Gu4/48mP5V6zEfnYAk7B9EHXCg7yATJRU+4B19Crd1cDJb81
	 PWKlpqTsQQ32WKFtXyPBLPp8ULrFYNzVXtDDurNoScDMAOWr1mNIrUE8ZcQSwrPs/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194529;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Znp3wKRp8E6fw91fqn3tLR2o5a6+4mpNP+6RwHxc9kE=;
	b=CNTIDFOwIAh4eVPaDuByj/7x27nrxdMJQZkHJUIkTfq4D34OrofwZzEq+ggKnxyPZTK+
	 HXsTpPbF55rclSC32LbwJR/zPYI/5cdArsccMu4m+LQjF2ukDDm2noBsxuj6D7xGjORyg
	 acZVu3lEHxKPP/2MNyEVJ/czXSvjNBb5FvQHz46KjuhBeEWR1AhVzBL3ei7j+H6zykmxi
	 49p/WTyZv962jghdIxHipaHMXCSAaiscdcsjtFwBk6UWIq6JuftlLSZgVOmfFsfFc6YE6
	 PBaGzOAVZhsVaJ5nA4Kd/e8JRmsaa1HVE5+fGiCMMxmVM16m4VievuwSbZVxfOu2Z6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AXZtekaM;
	arc=none smtp.remote-ip=209.85.219.100
Received: from mail-qv1-f100.google.com (mail-qv1-f100.google.com [209.85.219.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1544B606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1544B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AXZtekaM
Received: by mail-qv1-f100.google.com with SMTP id 6a1803df08f44-92485961ff3so35216376d6.2
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:28:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194528; x=1798799328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Znp3wKRp8E6fw91fqn3tLR2o5a6+4mpNP+6RwHxc9kE=;
        b=0ikWMFJL67sy6n+gkFBcVVBFK9/P8keQW+Z6bsR6HTJCxIXAlwUxmDsMk3ziO3ElyP
         cL6TdNS20lbu+vzNRks8elRxCQZJ6JuZkdEBWzniK7JVoYn9P5eL4Wgj9ww/piSi+T4O
         XyGDpGquY37S8KTftzVyfbJTSOAI8+2IlQ9eH+BwkJz+ktMgEF3p8IDz5kLC6/gRFYcc
         WrIVHrENYEiJT4iPTUSofNPpH2dfm4C2bOi2Sn/98ftpwqpVEeydHanmHq6fJJMS4VE3
         Dycw4tGHtmyf8MSOr1wh4yEpMAEQN4fWbzn2Y6sRyi+aFZc+sJWCZyF0yFA89IjU+Flh
         kbhQ==
X-Gm-Message-State: AB4q+uHk0oKbyS2WjNZfTUcnpeEHjuDqa0387QNmWSRwn+pmtZ71d+hA
	oP2eQVih/qohwumbKEk+RenRdKAaCxGtqki2gPE43vGBC5Qe949vhVXEruC77CN7uD3PBUIp/lV
	X3NhtMNVkxQZ1/RQSIodsAO1LWATxysjhSyts4nHPIjCMSexlzRPYfkxxpJRV34znKzE5Y9Pfan
	r8mwK6KGGaz2D1crKug623hZOmwxEa8GceJdmw0ABmp9eWovwAZbaYmEOig4FF9dlZlwMc3CtP9
	e67cIhwhw==
X-Gm-Gg: AZFdTZfVwClTD7EmaWlvtVA1QDe7+yUV5zFRMx+ZyCKCefSTcy31ZtOPJpBbCQK0Bmx
	kqL9sC94Lylvxhi88heSegAqGgy6vWwu49+EQd2lxAMX9XsnhBeA6KxUhI0JO87NAhOj3ABS/PT
	HlZDyWpeNW+mVZfyIffTqy6BqRiOKFIE7S3Dj14JpHj1COcY62hF0E7UlIPG2Nm68goJ2ZbO0IF
	S/gWLWxww/kAHCj2Fdg5fIseai24UV260EkAiTtqI8mhf1mlvQk8Wm+vNfLeE+Z7Ds4W9tG/bOu
	utOYv7LezhCKxJTpvH6QSnVczaxm1P1+vbAy9lAT+HIqJuaBPArRIvQ42eovSaWqVvtTAza+aBS
	lyY8Wpv3ZKn8eNWW0EXAoI6omfsG2b0gUufDRomAASr+EBERJk8lEDTES2LQKWD65SdBy1tm61U
	uwEiZBBVvU2UkN31N1SEWPOXRgt57tebkt9c0rMtfxug==
X-Received: by 2002:a05:6214:20a7:b0:924:89b6:4024 with SMTP id 6a1803df08f44-9249fcf89cdmr214667786d6.45.1798194527978;
        Fri, 25 Dec 2026 02:28:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-9249db69321sm2183236d6.44.2026.12.25.02.28.47
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:28:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so7920239eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798194527; x=1798799327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Znp3wKRp8E6fw91fqn3tLR2o5a6+4mpNP+6RwHxc9kE=;
        b=AXZtekaMCZ8MKgbKBgv7pjTLmGYa+eSk8p6fjwz90xA93YWXfLRCWDF/zorXy1zDro
         qUzPKQCx1HeplXKl44SABB8++4EJGOXP+oZGqtZUj/xO+rvImanw7Q7u0XvST341rIjj
         7YjtupJJ55HTLUdZpHHcLPb4R4rL1EKzrFqHc=
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr17007651eec.3.1798194526700;
        Fri, 25 Dec 2026 02:28:46 -0800 (PST)
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr17007602eec.3.1798194526061;
        Fri, 25 Dec 2026 02:28:46 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm26233793eec.1.2026.12.25.02.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:28:45 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [PATCH net 1/2] bnge: Set the RoCE netdev before adding the auxiliary device
Date: Fri, 25 Dec 2026 15:58:29 +0530
Message-ID: <20261225102830.1689017-2-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
References: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

bnge_rdma_aux_device_add() stored the netdev in auxr_dev->net only after
auxiliary_device_add() returned. If bng_re is already loaded, adding the
device probes it at once, and bng_re_dev_add() reads auxr_dev->net while
bnge may still be writing it: a data race that can leave the RoCE device
without a netdev.

bnge_netdev_alloc() has already created the netdev at this point, so
store it before the auxiliary device is added.

This issue was found during Sashiko review.

The fix has been tested on the Thor Ultra platform.

Fixes: 8ac050ec3b1c ("bng_en: Add RoCE aux device support")
Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
index d1cc2e8b6e9b..135ecde9b4f4 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
@@ -192,6 +192,9 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 	if (!bd->auxr_dev)
 		return;
 
+	/* The RDMA driver can probe as soon as the device is added */
+	bd->auxr_dev->net = bd->netdev;
+
 	aux_dev = &bd->aux_priv->aux_dev;
 	rc = auxiliary_device_add(aux_dev);
 	if (rc) {
@@ -201,7 +204,6 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 		return;
 	}
 
-	bd->auxr_dev->net = bd->netdev;
 }
 
 void bnge_rdma_aux_device_init(struct bnge_dev *bd)
-- 
2.52.0

