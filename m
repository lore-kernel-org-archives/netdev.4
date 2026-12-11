Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986882;
	b=wev45r4UA5vEHeKB2jPWQUFReYSnN73Bf+nNNAhs2Rfo/rYo0D5sMIX2s4QmzNwyl+rO
	 dpa6fC5nGaqQi59r3Sp4/m2RrXQ8d/tFPpBO4Xq4l+vNmUATYcZE4xrCv4gLyRKrXOa7y
	 FE/+xKXQuqU+z+HIws817YQHzU25uXYceAymmsr+UGFw8XdXlIivDa1Z0NY+6+qojFsfE
	 mdhoYbJ2G+Oia3an7jhC1IOeB7xNfUtLbn9NaDvgeMlkhroixl2IWDbnYuTymbZfqWjs3
	 Ias/IFcxCV5sHvxzh4wij68Frhmar7FbyGAfQvBJd8t28QwlMVmzrk4sNYvInYyAdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986882;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=KIPGg0BVtl+tcj50BZg8ClP87xtItDizUbsaTcjw+es=;
	b=Byp6YKKw3eVucdr2YzrwYWS/mehM5OApkKRQqiC5tg0fOhn0r87L3UcybTx0a8Sv7GGd
	 9Vb67BV8Ib8ahF5nFAOCoz1E8ubmKxrwJSWIWDQhULt5bM4W7NZeHZ7TENzuR8pjyM1aH
	 OyPEqR1rKjGueL9ebqeT9jvy7pOZLgjyWb3jDdkoLP6UGdRICJMnZZU29eoZuhkaSgLhk
	 kzcyQF/473PvI9FQ2WUhfOyiqxUdljvn06tZbJ3tm50Lh1JQf80PcRivbmaHzDSrxdOa6
	 CvNrlYAPa0dI5mQv8ZBbC+4XcaTJU25SIlWMwyrY/5rPcdHK3nqA/5exTSInPUQTjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=g+9BDZgo;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35689606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35689606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=g+9BDZgo
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so496018b3a.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986881; x=1797591681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KIPGg0BVtl+tcj50BZg8ClP87xtItDizUbsaTcjw+es=;
        b=YgIOjESK7Mgvdm0AQjPyfUB3uLp0bkDLv2QOB1zt1Rs68ba7SbuUDTvPfmVtMnoYTB
         x2Z9RLjGdLp7oi26jsKXe310wpBjSv/Iw2rIfAGxhtBzfGWAi+hr1YgNr4E6vDFHKgav
         TuJ1RTiVeRk37zpErzgTIwVQ9pAPYvroYA3ND9CKEnTO9B27OzFMIeWS+0iiK4FzbpDx
         CFibPyATZzmTDw8p0kGrIVN4KyUZXRlZCWG/gcHXlFxT5vmPzsSSb9ZaIFFACIMg4eyv
         CECu6Y4DL0uIpu0LKezaTOB/Gv6uZ7UZlqAARO4jMY/xIXTQO0lLQc5/9zKmxfE/R4JX
         mBtw==
X-Gm-Message-State: AB4q+uH2IpMdATkUY6T85YdmwxV/Fl7v5/YQ0IPKw7VKrIxZH5/qAqfs
	sX8R3ucvEd26rl5PobhNTlb4yGAxogqm0Mx4JhA7Mb0hUMrKfdWQ0TfLNsooxNoEDpzfUrosCBY
	1sRxZJzN4m3TaqlCyR40gQuLh8EELRhS39wAwDS73xdpaFCD4t6YSsK0BAR6+s7uEy5iMvc2NcO
	K2tJC7PYUqSt6xbPYOyifR3OdI9FdVUNCmJmiLFoBhr3E1oK/jchs6NOzkH4oXjmwRzYzA659hl
	GkMJS6b0IX9Ues5MK8=
X-Gm-Gg: AZFdTZcrAuWe7wprd37gJkzvC9bLXBgrUi/I4gNim7O5u9JRJ19ygY2LMU9zpLuoMQj
	mDMWHqelBf0cFhCwYaJ/0VLP8I5uemSkjUhZDdFNynFHBCXyCV1rY6UZTDNp6NC5HPVQiv/pyrI
	UX+N+ITMhhkbAkzX5LcwUCxzicd1P90Kwy91g7zUtGjSfIiaGJQ5u2xL/wD9f5p+y5DIXt/mNx6
	90+RGC9SJmNMYlJMDgQkz/HLZVwPaziWSw+lCq+ssHxn4RCaOpSHUXTKkC7NEfUkiqpfK5nT0xb
	b3vaP1o96Ndf/DrfmUFbXg5CUEr72naxseBmF0VYSkyf0w0w3Adc8K4492pX7sj72mt322V0Ti3
	wstK+PRweFeW5sfThuOqLaAx7PyR3pLFFFiUfUXUuz4QRblHQHYWgYoQG2foeq4CI4Gtz7mO0X6
	/T9IqtSQ643e774qPmm0R4OvsF/VXU+MmBXN7uqLopOmc=
X-Received: by 2002:a17:90a:fc48:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b8ba1c72f2mr1762291a91.2.1796986881244;
        Fri, 11 Dec 2026 03:01:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc42916fsm493439a91.3.2026.12.11.03.01.20
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:01:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso806493eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796986879; x=1797591679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIPGg0BVtl+tcj50BZg8ClP87xtItDizUbsaTcjw+es=;
        b=g+9BDZgoaTLz2R/DDemI7gXGj9j+cvnYpdler2fgYee0VYOlN4QbwMIzU5HkUhWLf/
         r/Y2TK7J8A0CWF/d4q2V0BRGDiNX/k30z3XiMdHmwzIUy9Ohvia6T22d4QeSa70okY0h
         5wo6OIJf6d8DHnxrABGpCvJ1LfbdGI5UXtNYM=
X-Received: by 2002:a05:7300:214b:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389e36d21c7mr2476440eec.36.1796986879435;
        Fri, 11 Dec 2026 03:01:19 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389e36d21c7mr2476371eec.36.1796986878632;
        Fri, 11 Dec 2026 03:01:18 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e6ff316fsm4846774eec.0.2026.12.11.03.01.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:18 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: mkubecek@suse.cz,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Subject: [PATCH ethtool-next 0/3] bnge: add ethtool register dump support
Date: Fri, 11 Dec 2026 05:01:04 -0600
Message-ID: <20261211110107.188901-1-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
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

This series adds a "ethtool -d" decoder for the bng_en driver (Broadcom
ThorUltra devices). It decodes the buffer returned by the driver's
get_regs() callback, which is added by the companion kernel series:

  [PATCH net-next v2 0/3] bnge: add ethtool register dump support
  v2: https://lore.kernel.org/all/20261211043201.170957-1-ramakrishna.koduri@broadcom.com/

The register buffer is laid out as follows:

  Offset            Length   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 - 0x3347   0x238    PCIe statistics
  0x3800 - 0x3877   0x78     Adaptive QoS RX MBUF configuration
  0x3878 - 0x38db   0x64     reserved, not decoded
  0x38dc - 0x392b   0x50     Adaptive QoS TX MBUF configuration

ethtool_regs.version tells the decoder which data is present, and each
version includes the data of the previous one: 0 is PXP registers only,
1 to 3 add the PCIe statistics (96 bytes, 512 bytes and the full 568
bytes), and 4 adds the MBUF blocks.

Patch 1 adds the parser with the PXP registers and the base PCIe
statistics, patch 2 decodes the extended PCIe statistics and patch 3
decodes the adaptive QoS MBUF configuration.

Ramakrishna Koduri (3):
  bnge: Add register dump support for Broadcom ThorUltra devices
  bnge: Register dump support for extended PCIe statistics
  bnge: Register dump support for adaptive QoS TX/RX MBUF counters

 Makefile.am |   2 +-
 bnge.c      | 546 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 ethtool.c   |   1 +
 internal.h  |   3 +
 4 files changed, 551 insertions(+), 1 deletion(-)
 create mode 100644 bnge.c

-- 
2.52.0

