Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368845;
	b=W+2fYycJpFb8dxzE17dLFp8O/fCrPS1rMZoAFmatR5HN2OWoql+RWnVSsXhXnQrf9Fw3
	 ms1pvM7z33vrb5AOo8MriDGal9PdAeiFWJCI8nAaLo+/bwRQ4FhCNLiDH3Nez8JUp9/lG
	 bR/jazugN3ZD9L0ERM/3gEoaDf2YJFbfmTQ57vZooax99mmn6wpWg70YAdxZstbDzGd7j
	 5SaHq+8azcxGgixW0Of2Wr/0d3qZhJUby21VA3XILyPOwri6zI99OgSb0MSINKRcC1j3s
	 bMSpXN6jOCMiv53iiISx+QvoT/N60B5id8+T/ckiePX1GMAJxUn8v+TEk3eIojnwpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368845;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZTeh9UOgS/LZCxrn3Fm4Ye6PvvoNrwl8we5qDn+iY6s=;
	b=Ptg6XNJgFaedTx0HIgq7Uf+4iDXowpF/SNuqihDvmJc1QSOMAHuoQDtYnRn5fZSrvCG8
	 bEAIUirPZq6tw1r3VSY2aCEBnrqaadBzMIU1SfYLkYhnH9rIctP/rYeCk1jW2/F604apr
	 vMv7Mq87dr71/Ti0cmXBDpKnhlYY23YAWBbck7WjlSh11EJA++VpD1PoL5XD496XrHST0
	 suB/IebSy3uPy1/InoJLTZrLr6HzormPVR59xYU6vOh/dPs6ks5qFC4aGtvffe9dS7WlI
	 rbPCSJF+xMpaWP5VyQ6uR/Jw1eCVpc59qOGPxQUZIR1a7jWdXFfdBTvtuk5zlws+ykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zoredARt;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 874DF606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zoredARt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=zoredARtYIAUkWxFBQUEK/vJDkI2+AcCGk0LwUhIzdhAK/8nv5zMdSRx9ggaB+XVUv8hxirYYlaRD
	 pBGB2CRZ+MEHa+TD2eLVCyk5LcZt5h6Z+YG+9dOIVLNWmX7LjVuRI61Ps1ThsSgku6CIq+KxvkNB8R
	 WrdDrOkeWJ+Z1w+w=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b1269c2faa-a8289;
	Fri, 04 Dec 2026 15:20:34 +0800 (CST)
X-RM-TRANSID:2ee96b1269c2faa-a8289
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1269c28f8-8eb9a;
	Fri, 04 Dec 2026 15:20:34 +0800 (CST)
X-RM-TRANSID:2ee96b1269c28f8-8eb9a
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	Philo Lu <lulie@linux.alibaba.com>,
	13057616121@163.com
Subject: Re: [PATCH] eea: do not credit TX completions without a matching descriptor
Date: Fri,  4 Dec 2026 15:13:14 +0800
Message-ID: <20261204071314.345908-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179636657003.3305.15898421567218826693@kernel.org>
References: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com> <179636657003.3305.15898421567218826693@kernel.org>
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

Hi,

Answers to the questions:

The issue was found by manual code inspection of the eea driver
(commit aef5055e9764, new in v7.2). I was auditing the TX completion
path against the RX path and noticed the asymmetry: eea_rx_desc_to_ctx()
verifies the meta state (ctx->meta->in_use) before accepting a
completion, while eea_clean_tx() acks every completion it reads,
including one whose id has no in-flight descriptor.

The issue was not triggered at runtime. It needs a device to emit a
TX completion that maps to no in-flight descriptor (bogus or replayed
completion), which I have no way to produce. The impact statement in
the commit message follows from reading the code: the phantom credit
grows num_free past the free descriptors, the queue never stops, and
the next eea_tx_meta_get() returns NULL, which
__eea_tx_desc_fill() dereferences.

The change was not tested on real hardware. I have no EEA adapter.
The code compiles and there is no behavior change on the happy path
where every completion maps to an in-flight descriptor. Testing on
real EEA hardware would be appreciated.

Best regards,
Hongyu Guo


