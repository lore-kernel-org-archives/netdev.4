Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926071;
	b=JFNjFJV4fXoAjA2HeVVUpN8W9Kx+qwPdxVmCuQHYMkWuhZBVnigmkzCYOachPvb5G9dC
	 xHnRN3RrvFUPo5Y4k5GUnBQbyQrLZ37uhkx0H2axl0ADlBVGLxvDB1f/KBcxU8j4l/kpU
	 t4+ynr42T4w+GWinb5kcb0B5b3S9Cwy+VF3uWC8hjZk7YvMDev0tPpUfPeBtz3aQRY86r
	 4FQ8+p/b2rMf9Goh92YUhku01Nmh6yFgc5GNRw5eGVyTCxbZJN910zLju5oSreoheeal/
	 XPSqo5QIUllv+ClgOIqhb3cd7SzZEXvIJL5bQJdq6eVUoOZKorgfKE47psoDt/IOGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926071;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Subject:Date:X-OQ-MSGID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g/5yirkMGtzZ8sUyONA2TV7Y7zeKX8fvM9FbmT72HSw=;
	b=GnSrX+Axd/YK4FTUKID1u/yLwpCHdOK0JXr+dfW/UCrLCn/pFCX8sJihXoq5lBaU7/O6
	 YP/9QXEtR30nliEZUcRizXG/YGni6HrO0BVPgvQTmaTeWIJKx3gTG16mI9GOZ3HtiTBc+
	 h70pZkShz+ZtmP5U17tPQu33GNab/1CQW74WjCRHxd2yBqghVEUmw+rHnPFJzvxsqj0bb
	 4y/9m/7qiW1hZy2vMYZvwJnsn5274Yq/BwmLOjwlwIOWn8Ph7cHXZnGfry1sIclYviCF8
	 BdVGmWWTQBRJXj30Spb0A+Q+BhWBIGSUvDQJI9lTryEUahCYd3qZpDKygOFjrd65WVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=D2CLtNwR;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D614A606A330
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D614A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=D2CLtNwR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795926066; bh=g/5yirkMGtzZ8sUyONA2TV7Y7zeKX8fvM9FbmT72HSw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=D2CLtNwR4t1owqAfgTMYRNEHpSSg+AfW8+/bL1d4LBvaPTmFVIT0OfOPXDzvSlsGT
	 RE2no4vpXqZJoG72yiZaQSPxYA2AGa0qorLy039flw55Bnr+N1PjYWLHUPzea/8wZK
	 V3nrFmfx2wUYLzkEUIu+nNw3O8mP142xkOHzkVlE=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 5440887C; Sun, 29 Nov 2026 12:21:04 +0800
X-QQ-mid: xmsmtpt1795926064t9vz6ci0h
Message-ID: <tencent_6CF4590A65F6AE8EA87E8A1475A3DB29C907@qq.com>
X-QQ-XMAILINFO: MR7w4hg+gyTS8c+8/qjT3mu2cht2FjStSUADi2L9FE/O5G0ai+UPcXclin8U24
	 cg3c28AzM6RNcniOzdIGEIZw2FgxncvbubcdhQ4Wk3PpD5WvFJOkzAo4zbxAbei3250HWBXsVpV3
	 SeUNQPfRdUWOC5os8zTF0hYV1aT+xiRQLFGVx2zbFxKRj7/NFAbbJ/mwKJRsUQeVCUxsNsnG+MMm
	 HFRG6k3m7bMET/ppzNSdFdFaLKhXoCgeZQN76dZBgTgYCEiM9aOsB6TccZLua57cMXvgpyBAkBXJ
	 JMgPJrcXKXXLaerj2FLt2pY8mzk/Pe1B6qSKq3alkjumVPysfPrLWJGfJxbipkcSIDwapsqNdkRo
	 WHj45UEzZNWeEX1NYDz7sAmbWEDPPQDhthIyOZGEJmN8+rBGNy+SV/XtRqDLLvyOI0uld3ImOpke
	 iaxqu2VBM1tIGJJDhr2+afnvrdcZEvKPWqaDTMNLTNwHp2tq68oibtpHY0SrPr6gdWmdVuaEX+jZ
	 u++RyT7Ptb/5FbMq326ngD40gQCKRQIBJ3hU9kCR7zX6Sk1lCzxLcyNW2j6drHxPCrf2DtADy4lz
	 OLxIxwderE1eE0NIr6R91xjMln+Q6eLQlWDzVhT0spf2Q+cDwNk93l7FJ32Vxc5UxdgOPazPq/Q+
	 KvJGPkSHaVdRJMZUrdoEt0ZRgz0+ezeTjCO62vo0lpFkmNZKwPyydh3c1xqTJ8cft80rLuOKypb1
	 cgh/ejgBHXHmLsdWRDEUypM/zTMVGp9ueJ6o2f6Ebb/qfy4wR68FmvJxhxX1qM4dGbguw63htidk
	 v6KfARzTaq4VJHNOgqP1/R/0tB2WiS+RlYKFUBZvmuHm/6P3DSHuGClxmyZ2U4bqTE/sR2W+xPuu
	 vaaZ4FcTh+1rSQI1Dz8xkHiM3g3/n2IrFD9hXrf8Seaov5dwEY0TjAIx0YVs66Roy2xfwbA/7y74
	 UZV6JXkWL6DelTD7yVb66/G8YjR2j2zxC9utcy82L8RLMWlM6EE++7cn+pCsBdxjK+A+vB6skgZU
	 BntwZiiDkhj5jaNhR5lY4rOdOABgMwL5U3TjWkAg==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ti: netcp: fix device node leak in init_slave()
Date: Sun, 29 Nov 2026 12:21:03 +0800
X-OQ-MSGID: <20261129042103.778-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <179588543886.3294.17228955311638730970@kernel.org>
References: <179588543886.3294.17228955311638730970@kernel.org>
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

The missing of_node_put() was discovered by a static analysis scan
and then confirmed by reading the driver source. It was not triggered
at runtime, and there is no stack trace or kernel message.

The change was not tested on real hardware.

Thanks,
Yuwei Chen

