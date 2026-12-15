Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320166;
	b=nTX6OwMQS4NBluQU0ETrUUcVWgI2+uT23SCDb+mpktd/bsl0nRzjtKBrtm/C8kN2aii2
	 T23NqDBv5kvALtE4ot4vi6n7ZC3ygkbJoFXAAOqLWzUZiyGqqPH6ttRbz39seKeiIE7dX
	 yPUr6gvTWTM4B6wpQ8KqSR39KXoyojeb7Zwj3eJ4CvLJNHB9ytyZKaMImOiIXDgOVgmxb
	 jdEHxBoYcxOfXu0aMsSNNfEhhmnKZaXBFnTFA6O3CQtHsF8ZtEkKW54pFEUFWVQ12QjRA
	 5Ey9YV1nsm9qoPkyF3xF/UGOnXK5R2rQkUUUBkPrk0UyF6zfqZzRGux+I694asSArHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320166;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=c/78hQZXgHq7A8oo8XvbrDk6ZDUFD2vAvIuJ7/x5a6U=;
	b=CXGFiNQTcgXhvCNNR2H0Ca17uNm3qJlF72ZP0cxQyhkDx+oqLpbOAnTK1It517Feye0s
	 VZzor3IwHLSo9uYJlNavBVugKaf74F2OdlviJ2DfAy76+H7/hD5kqUN0o/tBRBenRdLYY
	 vJHaT9KVd8Rsom10lBxGEF2Fz7HjFIssJzSmFw3hDizws7K71If90LHEBDbKUrmHhHDTq
	 2vhB/j4OrAs+TFzXf0YvgzwQVAy61qiox9MWfwc8jYehL+ydbgZVXTIH+IShuhL3WswHg
	 DrphZxayX/SiL9/BHsXdGUWq+UF0XtPldsIko3Cn4kYmMzOixJBCbRuFXtXhcmgaRaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OiaP4WKF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCE5606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OiaP4WKF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6A9664E41953;
	Tue, 15 Dec 2026 07:36:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3382760080;
	Tue, 15 Dec 2026 07:36:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 35CE1103C1A7C;
	Tue, 15 Dec 2026 08:35:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797320162; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=c/78hQZXgHq7A8oo8XvbrDk6ZDUFD2vAvIuJ7/x5a6U=;
	b=OiaP4WKF20MMGHZ1FUbWxyEzMwCg9B6IzTZQeQNvfLQlOmFRfOJoDFRSRuxd0ZkpnmDRR2
	tRDAHE6ue5+utvoqAJm2hyqc8t3Ygz0eW+wLR6ni10Kd409hraIScKXUuAY4jBhK1Iq54V
	Yb6k2oXjNWNp2sYimmoDy6cHZY9Yd80kWi7cwiGtf+JXCXFNvkCsHoVVOU+3eb6Rj9tl4M
	mZ1d2pHV3Nw17YK0aZbTU3ANl3u1UPRAxttyKLY9ChzyOLwoXDc9G+55xwK7JKhh/A0sk5
	lI3FCnvyK7SpZtcb25sAhtJJLYgolwKrO3wKWOpRIDhDO75NSfklGeAI2HnTqw==
Message-ID: <546001ab-983b-4882-bdd3-37b059baffb1@bootlin.com>
Date: Tue, 15 Dec 2026 08:35:52 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next] net: stmmac: add platform flag to run NAPI
 in threaded mode
To: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, rmk+kernel@armlinux.org.uk,
 laurent.pinchart@ideasonboard.com, chenhuacai@kernel.org,
 abhishek.chauhan@oss.qualcomm.com, hongmei.xu@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, mohd.anwar@oss.qualcomm.com
References: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 01:40, Sagar Cheluvegowda wrote:
> On PREEMPT_RT the "irq/<n>-eth-0" interrupt handlers run as threads,
> and softirqs raised from them are processed in that same thread when
> bottom halves are re-enabled. Under a high packet rate this appears to
> keep the NAPI work concentrated on the few CPUs that service the
> interrupts, while the remaining CPUs stay mostly idle.
> 
> Running NAPI from per-NAPI kthreads ("napi/<dev>-<n>") makes the poll
> work a normal schedulable task, so the scheduler can balance it across
> CPUs.
> 
> Add STMMAC_FLAG_USE_THREADED_NAPI so platform glue can opt in to
> threaded NAPI. When set, call netif_threaded_enable() in probe, after
> the NAPI instances are added and before the netdev is registered. NAPI
> instances re-created on queue reconfiguration inherit the setting.
> 
> This is expected to have the same effect as writing 1 to
> /sys/class/net/<if>/threaded; the flag only changes the default for
> platforms known to benefit.
> 
> Testing on a 10G stmmac-based platform, 6.6.142-rt74 (PREEMPT_RT, not
> net-next), UDP TX with 8 parallel iperf3 streams of 1.2 Gbit/s each,
> threaded set through the sysfs knob. Throughput is 9.48 Gbit/s in both
> cases. The CPU figures below are averages over the run.
> 
> Without threaded NAPI, CPUs 15 and 16 spend 60% in softirq and are 13%
> idle. With it, each of CPUs 12-17 spends 13-18% in softirq and is
> 41-47% idle. Total CPU use is about the same (~57% busy over these CPUs
> in both cases): the work is redistributed, not reduced. Only TX was
> measured.
> 
> Signed-off-by: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
> ---
> QUESTION: kernel flag or sysfs?
> 
> Should the threaded NAPI default for this hardware live in the kernel (a
> per-platform flag in stmmac), or be left to userspace through the sysfs
> knob / netlink napi "threaded" attribute,

Just use /sys/class/net/xxx/threaded, no need to put that in the driver.

Maxime

