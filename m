Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021220;
	b=xjGJGx43x69KEMbi1XN7Ks27fJmhUcVTAxrXNtCGq09DMXndyE+Hwpwq87prS3+7dRU+
	 DQaBQePfaHExC5nUPT4/BdvjEWBjdmpi5Mp74R79akxEA3mgf9q5Vu/bmBfZn6y5fxIyU
	 9rIxTsd8/LSPo1WqPhK4J85TWd4f/bQIdjBrA7bmlA+lNGO8PaZb9oPT7TR2RpUpc/i/F
	 ptJsDVDOr7RtU2/d8i4JcSzkzhJfJm0mnibNd+JJPAuLRi2T9HsPkC4E0OkrQ1vPCQ5cr
	 j2J5qfRLw2U94fvy/SeyI/+1dmFB8mwmxr/nQUMXali2tP2G386kxPPxneZXPQppjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021220;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=jNRR7ZZ+0Rt/Hzx1+V4npw3qVfl1By6C2CaQQUB6Uhs=;
	b=1WKC92dNcliwTTRzqXYBK33x0M/0yjvrgbc0jiVBf5CRt9gj0iT7Y4/KbAgkMtUAFVib
	 XmqirYoG3tSekB7gM2oYiEXUfMllqK8jZf/xURWqCRgYa8gklBUogHhYrhcW/rs9RvFtc
	 jbZlx6up6wy94qpLplo0TdTtBnNu5g/2tsngLUZYuz4G6J6TXHEFeseT0EanC0qLSWZs5
	 1vOU+RXbQGR2Zu9/kc7GknsDpoCwsfjtbCSemL52EZ3cb2oF0FfbkVLSRH2keZ6wdhkC3
	 Hl6KBpnn+V0CIB8ct62sadCQKA/81+4wvI9BwlAzukfbP3oHnYR04+24j4G6CskAIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9gNL6en;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AE1606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 06:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AE1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9gNL6en
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796021219; x=1827557219;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=jNRR7ZZ+0Rt/Hzx1+V4npw3qVfl1By6C2CaQQUB6Uhs=;
  b=P9gNL6enwO/p6aJBdqEZLmsFCn3d8liL6ehfHuMHMEu2puufTsuiEUxf
   Rj8YEEMOkb7W1GKNVdkffaAXR7kQMP5KhgZrt69Zy2IwMSr2tQebaZuCt
   81AqjAucVquFvl0bRMwFAw0Sv3+ZmtEhqIHxXlcwVJDwj5eoeWYw/26GN
   uiWvECC2cG4mSX35QFvdcq77wQ8QcnHKXLK8M/Nnqc9zrbyZlS0JA6mbQ
   4JyouUnnJuB74EL8K776iujOtobk4FTlrLkJxTMjSu8ccwr/CYbftchw6
   nCAZ9wBg842C9SASJXmw5sQ8+6JY70lWXbusBm1fikSebz3acI5TBRLBH
   Q==;
X-CSE-ConnectionGUID: uLCRhzhkTaOh4P5nkhfIbA==
X-CSE-MsgGUID: X85GbQDgRDaKD07+WRLy4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4888529"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4888529"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 22:46:59 -0800
X-CSE-ConnectionGUID: AkiW7a7bSO+9XFg8TqOWkg==
X-CSE-MsgGUID: /q7je6c2RzmP1+NVTD7itQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12643865"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 29 Nov 2026 22:46:57 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 6FED398; Mon, 30 Nov 2026 07:46:56 +0100 (CET)
Date: Mon, 30 Nov 2026 07:46:56 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, YehezkelShB@gmail.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH v2 1/3] net: thunderbolt: Stop queueing Rx buffers if
 allocation fails
Message-ID: <20261130064656.GH953667@black.igk.intel.com>
References: <20261116142613.876208-2-mika.westerberg@linux.intel.com>
 <179515254314.3136.10991358568283987720@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179515254314.3136.10991358568283987720@kernel.org>

Hi,

On Fri, Nov 20, 2026 at 05:29:03AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] This patch moves NAPI enable/disable into the connection
>   lifecycle, but the new code is not serialized with teardown.
> 

I agree with both findings. Let me spin a new version with them hopefully
fixed.

pw-bot: cr
