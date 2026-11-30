Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040308;
	b=WfX1Ln10cOMRaf65LFZqukpX8TBwcPkPJBQe119lZ9yR0hjcIN4J/TuepLWghgz8HWcA
	 dSv1NdviNPQKOVue4TDJ94kjNjXL/1bOjfyQ1Bj2XF95OTlzb0gHi6dbTQj0GqA90QSvP
	 A/qEO09/z6GVSciDn2sePB02JdDiUhOKglfEoTYmcfX5OPfDAVRYBLaGk6AVTXtnD5jeh
	 9vw09jRe2qqn/avKpMdKTInB0zH0LK5oNMIBhiVNRfNNUOtVOZ+HSB2SJIbmxCfQzcLdO
	 rYX00RGL/uiGDyZlp9/Nn7RgaeJs0jrPLvlBvHVoTDFQH913AR2Wt0vbRV3zZg6aQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040308;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PGuvYYuL+37BOVT47QH7Zu/42NoVrChaoZJs5fuY1vE=;
	b=JYdu9vhKkdgpZj/BHSjtPc+0DxAGAQc7NjKYdoQA08jaJrTymre+DOfIz8dzqaWp0zGi
	 gcbGZI9dHo2yMavtURH/C8Ys5FBjOV7MT0sp9VAFSNb3Hmwht2oq/bX6KXjrdNoCdmH3v
	 rriLv93a2jHLb+X6zzgxCKfi/4+UnU/oyg9D96EiocfojHSZe8fXaAupXBLdFcQ7HAqhq
	 237Xy97fc7EhDOlJKfiV2JyMYiKFyPhlrF9LhCEMB2lr7vYqRx6YDZ6NCQfXVPPNOFS3b
	 gPtO6oCZIlqYQjwPVXSCE0vwqV/XjeDYx6sX61XSKa2KGF6Y9OtUee9+x4d+G+eN8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GOTOqYnt;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694A8606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694A8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GOTOqYnt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796040308; x=1827576308;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hekcY+dZ7nsk6YswTOxqnQLjxfLjYPW50sPN6GWZGhs=;
  b=GOTOqYntruXRnBSFbRB831CT68jyajPDwtaTGIm80LX+U7r3lOP2R3nT
   6aHSE7fag+3etfMiDKuCOmcTCgsm56Eh7MHV5CJgTFgwkUmnk6pLNM2ql
   PHI3KA25NkX/ffKpGzTXE6dyR1dXabkrTZbcpz42iKr1MPAtHvGJeJq7/
   /6JtNE3Up22CADLcy/yYgRG9rThrzpL0eIbSCEqY2psmvbEdXzwof4yj0
   YMYETTcxy2uFUwVqupLfD6BRCA1REqbQxO7Dapnxh0DNwoJMfmSoqlM8q
   oCnmKjzqUmTCzhR1imB0oXmhLMGtoFMNgmRs5lQYxfcjhDkIUnc8iM3dP
   A==;
X-CSE-ConnectionGUID: yn+XeoUqTaCAAyxwmdk/TQ==
X-CSE-MsgGUID: yHU640m6RX2wrQKg3grZrg==
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="298629099"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:05:06 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 30 Nov 2026 05:05:05 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 30 Nov 2026 05:05:02 -0700
Date: Mon, 30 Nov 2026 13:05:01 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Mingming Cao <mmc@linux.ibm.com>
CC: <netdev@vger.kernel.org>, <nnac123@linux.ibm.com>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <linuxppc-dev@lists.ozlabs.org>, <horms@kernel.org>,
	<davemarq@linux.ibm.com>, <haren@linux.ibm.com>, <ricklind@linux.ibm.com>,
	<bjking1@linux.ibm.com>, <shaik.abdulla1@ibm.com>
Subject: Re: [PATCH net-next v2 0/2] ibmveth: two TX and reset fixes
Message-ID: <20261130120501.wkwn2i6uuesh7v7m@DEN-DL-M70577.microsemi.net>
References: <20261123075102.2962-1-mmc@linux.ibm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261123075102.2962-1-mmc@linux.ibm.com>

Hi Mingming

> Two independent bugs in ibmveth that exist on today's kernels.
> 
>   1. After ethtool -L shrinks the TX queues, a sender that already
>      picked a removed queue (AF_PACKET PACKET_QDISC_BYPASS, pktgen)
>      can memcpy into a NULL long-term buffer. Drop that packet, and
>      stop TX with netif_tx_disable() so a sender already in xmit is
>      done before ethtool -L allocates or frees a buffer.
> 
>   2. ibmveth_reset() closes and reopens the device without checking
>      whether the admin already set it down, and can bring it back up.
>      Skip the reopen if the device is not running.
> 
> Both came up during review of the v8 multi-queue series [1]: patch 1
> on v8 06/15, patch 2 while splitting that series. Neither was
> reproduced; the fixes are based on analysis of the code paths, and
> each commit message says so. They carry Fixes: tags, but the
> triggers are narrow and the second multi-queue series builds on them,
> so please take them through net-next. The first multi-queue series,
> posted separately, does not depend on them.
> 
> Tested: on a PowerVM LPAR: ethtool -L TX shrink under traffic,
> ifdown/up under iperf3, and a queued reset while the admin has set
> the device down. v2 on QEMU pseries only: TX shrink and restore under
> UDP traffic, MTU change, open/close churn.

1/2 was pretty easy to reproduce in QEMU:

  BUG: Kernel NULL pointer dereference on write at 0x00000000
  NIP [c00000000009dac0] memcpy_power7+0x40/0x7d0
  LR [c00800000079104c] ibmveth_start_xmit+0xd4/0x550 [ibmveth]
  Call Trace:
   pktgen_xmit+0x144/0x1490 [pktgen]
   pktgen_thread_worker+0x12c/0xaa8 [pktgen]
   kthread+0x124/0x130

With the series applied, the splat is gone.

Nit: in 1/2, the same buffer is called "ptr" in ibmveth_allocate_tx_ltb()
and "ltb" in ibmveth_start_xmit().

> 
> Changes in v2:
> - 1/2: wake the TX queues under netif_tx_lock_bh(), and map a new
>   long-term buffer before publishing its pointer (Sashiko)
> - 2/2: say the bug was found during review and was not reproduced
> 
> v1: https://lore.kernel.org/netdev/20261119000235.15622-1-mmc@linux.ibm.com/
> 
> [1] https://lore.kernel.org/netdev/20261109235556.60604-1-mmc@linux.ibm.com/

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
