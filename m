Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926068;
	b=iTHj+i/jQpcexJ+X+Rf2n8bxKLZR4cco8LJurszkUQMHTxulY2ZWVm4qFxjyEKRJ4/mX
	 /hZSSe5foynJkRuhgWSPof/UPsEsv66XUSdUS8yr2SZ7T1GjnTS0jbF5jVnF6T9bMcrk9
	 cmesxDvks1TS9ysGxF4zdWwmqKodhsowwfxieW+kPaTw6il7btr7JZx+ZfPeYGeQezW/R
	 CPiOssTeyj0GzptHS1Rc6nbFPmJ1gLqX5rqXqKOhl/sZKp0TgwM7Y+jLd3wsaBYBSk+Ya
	 v+IzdVOOM96Ynb2TrV0ergSmGWkFoWnVPeuPzfyJI8vl62HBolZUaArLbrtHuIv512w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926068;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g/5yirkMGtzZ8sUyONA2TV7Y7zeKX8fvM9FbmT72HSw=;
	b=UFUDosopqJBh31HAS6+IyWifFJc4H6bNs2cyX7ioMuJtFsUCijZZWorMJEoYAPmSQShf
	 NnPKPUNMwA8WHd6Z9yEnRSHgfqQiH5gsYqiOnBg/Ge7rJxf0P9dIXUQC0nFaiVN/bmXJU
	 cOXkHqItJFk9ypHNuQFyBYKRx9QZ/dRYkkdW/50AxKRkqL1XN3Xr+i6ORlVkLdX+mLtWh
	 hM/PyU1JYIW3Q67dSwcAdrLEcUUiFpjXn6T3FlHveWEZ+nJrmRBIIjxYb0+HIy5t+0L7y
	 NqzS0U++puizLNA5fDzrX2IKM+wUADHJsuAPv9/LBv+BKObI5RPvrKlJnXuL2EMYVvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NGkVCwwn;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A51606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A51606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NGkVCwwn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795926062; bh=g/5yirkMGtzZ8sUyONA2TV7Y7zeKX8fvM9FbmT72HSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGkVCwwnBE/Y1ua4cvqSCDSNmm+qlNv09uGBIhQYOcLW8MRksh4dUfCpO1EULwVmE
	 tbcc3XwcfA0AoL41oJxdAnZ1t21CFOnEqt1M6TtYq0SKnVQwX64fvvagwW86466WN8
	 T8pJ2DSijGWFRWn+W66OJYD1fcwHslc7SSQ7cxBQ=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 5400EC6A; Sun, 29 Nov 2026 12:21:00 +0800
X-QQ-mid: xmsmtpt1795926060tluaz9zmq
Message-ID: <tencent_3C9647B9B4CB2E8A8B6258BDF61641D26305@qq.com>
X-QQ-XMAILINFO: M+DG/l9YxNXYZi0aPifxdqGbu0hI22awtGLJ49Tn9VlnQ+0iWbHRGTFXfrGLPo
	 CIziV1LkPCrLkik1NFR1Xapb8h3yDCdt0OxuXDvvM6/+4Law8bOQT9f/xo0kVG5ExPs443jdycpT
	 iyNPIG/QBpxIuvUANAdG5l9PAJwjGgIxSW6Q7EoJLeQkn6zBSfJ18/YYI+RHSgtO99Jvq3+yDEV/
	 0NK0y8MZxzfKnedWMwrV4hqVoc7rS8H2MabPz6MvTdY6jKoFB1ZyU4xRUvoxyaxfzmsTB5NYTpG5
	 +sQ0q3ybewWnbrjY5d8D4Jsj2kkmne3OKZOiYxzBUvn35WC/dv/ka91IfNrHVclrXTvJqUkzzwwg
	 z1dFZKWE5mPVe3M3xOuBwFioUVgdAzS3UI7/z1eLkhhj0O1YZEVLcD+cd+qGldIPv3kbKGL0zcKx
	 1YvoxBsUQja1LiFkmaKh58GuNvf/BJ6aqmekc3GvQickYEcXYD5HYT7RJktj2Yb/VyzLMPWGqBMD
	 nIgBjnc4uBEmb9aJu6fAdXXsXKYwxYV1K/rPBSeqxSIHiFctpCIJA0iS7e6lMEZ8iIYHac5LB+G6
	 j+zaf4p1jd1BQE2Y7g3eanCefUDbZRxybQADgmLK4l3KFoY+C9xy78P39/BVe/hBKdGv8RVU+B6U
	 lruq5bp3D9ANJpMH1hon8q37NSFw7k0RPL+az1Qa1Di9xMQmSTDXxEdK0nn/nIqq9k6nWdttE7Xj
	 BNLRDqkLnvVJmiqG4KZAmx2otkSWf2r+HO1L6PlWFCaxVbvomFsYkFFB9Vl35CzoXpuxv0LfYmaC
	 aGue5UO893AhnIkLX2jazR62OJk7kRfxe0sKS5aYIQ1/vddytbJIfXzATUg0jSuSMQgY12NZ9xaV
	 Qb6gB/rE1BFfDhoM6TKu1qEksycXL9GoVZUBosZbtQQTLm1GxcZbjQ/xljvrkbhocz3Vu2NWscsY
	 iuPxUstkmCZG+O4Z7oYtxSwbO2bwKY+qKy4JNb22qnS2Ub/ZKdOLpeZNV8lnEJNfPhRx3Hd1hz7l
	 xeTn53Kg==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: ti: icssg-prueth: fix device node leak in prueth_netdev_init()
Date: Sun, 29 Nov 2026 12:20:59 +0800
X-OQ-MSGID: <20261129042059.759-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <179588543188.3294.18422662871369870293@kernel.org>
References: <179588543188.3294.18422662871369870293@kernel.org>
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

