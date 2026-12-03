Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287707;
	b=BvLN0PhU26Zoen1GALiVSfGCIxOLB+zExyqJBxMdnX1iNopr6rZ63J10mNOKrDrz6mUI
	 UXJT8NrB1RQU0GK/CT3/HoYL8SVh2C5x/Abx5ubBWvPNvESsLwoVJbgjF69hv9SkSLZzK
	 x0l6poF8djFdHMKqgLdyiPwjFq1SvgQm/H9Z7IsVVGMXJjPouMrWjSgp/WrLT+mOoCt5E
	 URIMLyfyghRzKcjWNKII6w54x5wT+KSQCHS1uMoCW3arsxevZcHHKiXJmeSXJinJciU1c
	 Rj5VidqMkza59z5YdhlLYAsipa/HVGvgI41BsCnFK+r6dygAYoPQot9Am/6YoSWwyIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
	b=hUHZuGqztJW31k209Q6lnf5j1h5AibFGlKKBjJv1sP2Gkoy3QCLreHuGpuWNLaqr5mre
	 vjWm+XTH/OMjF3BfvMDIa3ytl2TA5ViNRq/WKN/dnfzt0kIarzb2XJhk6XiLD6mN8SYU0
	 f70Wlmws2bMmdEk0qOJXvtE7ZR6z4sgUmBLC2AuD9cN9shHMe0qiUXsZuGrpdT5RXurxg
	 EHY+YbzRTORol6FN23XtpwI7+rm6dl16we2XkP8fTakIxiueh6cx/GPsvtQ2zkAqta9f3
	 RNLp7wyYX4f+A5Y0PNxXSjc4yNItwP6pe0iNaVP3rZggZZ4zyyielYg5hpq57iENlSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8z8qaCv;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7AC606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8z8qaCv
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso5486789b3a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796287706; x=1796892506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
        b=G8z8qaCvxHBvNkJ5CJfQNIjchkoy+IQzav3gVtIMX5pbx4/0jsC1gAuM+0CR4qmkrT
         Nud1MJdCcNIeH3f3w65dCP8P4RoWcE8G92J6wL/Qf38HVVjTYh0GyH3Wt7kHwh7z+miK
         1Q3fjjUpNIagI9YanWJeEV8//o80LdrYvBFgj2KhREmUrt9veDIrW8ffCH7EAeNBQatj
         oGey47Ss0wUx/wJtcDfxPtS1TrlrKI0o79S80UFP/hm/zLmWankDdcddhv7SC8MOy/D9
         5BNdTtj/9QI2OEsWvc38swwbbDxOMwawgHZHEthcgnJXAb8V5awE5qpUxLgH95QM5LlA
         wcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287706; x=1796892506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
        b=jlVEInyhyeWQiGlXmNwBqGVXRAn7ag3YVU2X5rTOAtoAy6OWvIjZb0Zihvnn+j75Gp
         DigU4H0t1dWcLv3LozDzDDT68W8yyE74CiuCyFpss0vuMbF+htA6vpEjdIyDH0EUZFLY
         h9p2zLdurihGH1Er55ZzjG9huVqxNfk8VbBm8fUvUJ6U6iW+0lUpbUcdfaQsw47ZgqG6
         0kOGYBZBrK3MDxGy6oyRBRKnRKtfy/GR3v58vV6vyEhbj+bIV3zqKoEeyw2zYQrUdLxx
         H0NyNnxkLwmaiL5x6fj8sGl/FMFptcdpZC3Q7q9/aOTV8UVuzLRwpv14ao9RzPxbtlmM
         kbOQ==
X-Forwarded-Encrypted: i=1; AL+hErHc7wV4jwu9nTXNbCNiZHmeBqdH3Wd5x2So9bMO5FK2swkjiapoNVKpOuE6G+X2JFCqchrWVWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fkknltLt76HvWZmXxJD5TE15oTBImSuOr1sVpiX0ZgXHPyK2S
	3zk3WhRJ26cZLlGbJSPo4PwKfBMew45frQQFvQA5Ub3fblB7IGfVWJ6mRrxObjax9g==
X-Gm-Gg: AZFdTZd1lFREdmo8X84YS6DD1q/PTuDqzHZkzAa8c0KXLsBnuMgCVxuEIkNrDdEo8Xl
	AN9qw2yF36jC2K4B60P12C0s91n0hN9Rq0nj5dUSrarLp8kBjBwc0Q+ZnCIIy152xXsUeWZDqp6
	FL8f/VaDxR+dDxx5fZLeSiaE1JpAJjeX8tN6YafRiaNT2FvZGe7Oxi/xY/5lqmrrmhLs+3iMLfJ
	c+5+NxzRizm12A8iCCIev0IrmjLnVyjpoClOSfZue4nidn1sCSARFps4/Ftb3vut9NMXLC/3/CJ
	BPm6JENMejQFyDKIk6zgq5wqcHUmUzkYKZpQeE1my93JZcLexlIKJ8zVCB47/xdmLDWjY5qbHYz
	wTTpdLB2YbXbrrRexYp7WtraKCA4TFAAG4WquFhvoIU7YK4gkufyaIRpCmNcxBUd/WtD4geVQwv
	P5MnsvanOVpLaQg1SnBlkYPLYarQ8nXopdKm1hLqcW7oc3DMO8pQ/CasOdENLJmO8La5gGp9+rJ
	R/2Kbq1YDwk+xZnEKwd61SGuxvy/+C8qL4ub8R+MbVtrdpHI/5h9ZhVNMc86dU8aiZiWwfRvCBs
	KiT1HEUZZ8/G25OGs5tTmS+IIP7+OmxVRO8P8QXx9hZXYOnutDXC17+2Gq/nhfn/2n0d7XuGvNO
	Gl/rPJa9mqz7kppx8CtE=
X-Received: by 2002:a05:6a20:430d:b0:3ef:ee8a:5201 with SMTP id adf61e73a8af0-4014a276b2amr46356764637.4.1796287706375;
        Thu, 03 Dec 2026 00:48:26 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14786418a12.20.2026.12.03.00.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:48:25 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Thu,  3 Dec 2026 15:48:19 +0700
Message-ID: <20261203084819.3973284-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179628657335.3146.8324183269390775648@kernel.org>
References: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com> <179628657335.3146.8324183269390775648@kernel.org>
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

On Thu, 03 Dec 2026 08:29:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does the FPGA-to-EMAC interface gate also need to be opened when
> f2h_ptp_aux_trig is set?
[...]
> Take an Agilex 5 board with an RGMII or RMII PHY, no
> altr,f2h_ptp_ref_clk, and altr,f2h-ptp-aux-trig set.

The DE25-Nano is such a board. There fpgaintf_en_3 reads 0 through
/dev/mem, and events from the fabric still arrive. So no, fpgaintf_en_3
does not need to be set.

James
