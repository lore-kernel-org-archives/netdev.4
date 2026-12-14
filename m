Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266308;
	b=QWQRbamex/q7Ax4EVoptsMZHYPUCHE5bgacSjTQEr867JGRn3YOgMo4aSkOOWAAiOsn3
	 kmSEWH7yjy3jAbfTeyzQTiusTqxYsd81Ago+5v08mnokaKZi67A25Yz6xL4UkW1HdjKLr
	 qmv8NtaM92ZW4z4ZE3NEIJZ6kN1iioHhq8u9ysIifc6BjkaE/cH73zwvd1CxrizRe7pGa
	 qW9hoaigszfTmhegDSxCTRvS9d9gNO6WGwtl7kBskF1YkC4E9I9xPnaoDQHYq1DDzNZwb
	 1N8EbgE7G9WeYk5jFAbyRXlxS9A/bI0CrfJMuR24f6wPCL9voo5I9QtvcaNmXz1hcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266308;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=iPFZWM8YUQlJs0HDRnoJBSq1piN3M40SB8hebs4bf3A=;
	b=oqC8M2RGUsc27lUhH2G2E2Ud/UT3AkQzPpvJSI+Uho4lvHHGt2l5csBHDxFimlq+LYaW
	 ydztXd2yBd/KNoqanxpfgyFsH/7TjOp+0gNSvaVwcfEpSIxHCwMg1Ua2c6EmKeUZkFoDg
	 NtKgjsw3MkztzQHNarinIwY3ZgJ1BPMuHpDLNW1aFQq5lxiiXQCT7j6jFQxRJgjlP4DRk
	 r2nPWWJ8jeHK89qden8riQ2nyTlfizlgZ39LpkC9dsEo0IYCfvp18w9sHdg8gknYv9r2S
	 xcHiHid+VZlbo5S3Ffb0B5/jk8a1RSbUrNrWrBKOPB6El1m7C2RdN+e3TCd1LKBugkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aQg8yPZY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ameezQWZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F968606A33B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F968606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aQg8yPZY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ameezQWZ
Date: Mon, 14 Dec 2026 17:38:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797266306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iPFZWM8YUQlJs0HDRnoJBSq1piN3M40SB8hebs4bf3A=;
	b=aQg8yPZYByLP+7rWIFbIRDiSGj71bmihim00XF3xAFdLTveicxFBTys/cBuPFIUfNFQVei
	NSx9ztTtGaV768JpIf6vF4jk5DXk7CofYmlbBuRtNqHSqDtUZsYLcCsARiWwGjnv85orF7
	Lbv1R7x7h4rcpAZ1qr+d7hkbjnY35c4Qyz7v5BTftujTMXdmmyRnVi3+YC52QjaHpTbEGg
	ND8sqw92vXIe29afsFyN/vgvScedBIBt5QTUautxtghaJ2GiWzv5qhRsrBPU3h88QbOu0U
	HSgWX6KEzPWxYS7bSFGiIR1uWfOPyMZsS/2RchyXUtD+lvBJ83brhfC22pAV7Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797266306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iPFZWM8YUQlJs0HDRnoJBSq1piN3M40SB8hebs4bf3A=;
	b=ameezQWZuFZIMqsd/DwAm7/72s+lQry4w3DIbNb8jmO+PqNx/m5HH/NgebpF1Y4Aio1ml/
	x1gb+dFpMuvinsBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	M Chetan Kumar <m.chetan.kumar@intel.com>, netdev@vger.kernel.org,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Message-ID: <20261214163824.dlCTbF2I@linutronix.de>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
 <20261213075000.99999-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213075000.99999-1-shanshanzhang711@gmail.com>

On 2026-12-13 17:45:46 [+0800], ShanShanZhang wrote:
> For additional context, the patch came from a static-analysis scan and
> was theoretical; I have no runtime stack trace or kernel log. The tool

Could you please state this in your patches you post from now on?
Initially I assumed you have an imx SoC and fix one bug after the other.
Slowly I learned that you have a tool and scan the tree once you moved
away from the imx.

> Best regards,
> ShanShanZhang

Sebastian
