Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098538;
	b=L/on74ex/hsXt5ephSwbF/6e7ieNPP42UDOPvxLPe8S4rjK5sViYxSZi0MJLJCZubW8M
	 DDaP0oUt4mj+Y+HFsrEImkAQHgS/InwrGqpcGxtB4WGi2bEmvhqNSXCENqAyk71Xre35O
	 cxK4YIkOM7FaaaLKWthkPI1a0EiUoau8HHEe+Jc1hwo9rIpkaZVZ+X/aXj0eMD4SGpraF
	 AqXO4Yql43BKL+XkBRWTcaEXtHQXuLZ32w6ZRcDrgCUuEdfMSaMe5yYETp09NQ6Oypdxg
	 yAtmq1GvWE9bzVPNp8DZUgrBXW9RLd3O5FkEgJLMLq5bAlQlK5B5R6+Jxf4IBb3KvtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=evuOXR2IOzrZnv5HZYqf3c8fY/idKnF7L25qL364axg=;
	b=e3yU9IsGStYHB4nuI5eR94OA36bu7BOVjkzWar7z/e8s7tzl4z2/MP3Bt8aqDUHjVh2K
	 lXyFSLQu+dKxHkhyZxpAx9ZToMTeCl/gfgHqznrq1N1Gxzcl87OOXBKZskGwkL16F3Gnf
	 R1pls+aVapRg9ZlW956y1PGdWxNauuns5Soe1mfSGFx3k78wlJguprmbTERVRueVQ3dok
	 Ui2yZrpaP4ZmyjlaqqS6cuUuVMV7ufpv4VwPHddrWDzyXhuXjkjMDLdG/8ulEQuTrPo5H
	 GSP/NtvVEP9GSaVwq+8zB6+pqYAnQasrRqOSnjC0YTksa9+vR3NTYPfl6rwJYIqv1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08116606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08116606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S2;
	Thu, 24 Dec 2026 15:48:45 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
 edumazet@kernel.org, kuba@kernel.org
Subject: Re: [PATCH] net: ti: cpts: use ordered writel()/readl() inside PTP
 timestamp bracket
References: <179782992659.3852368.2268221009196513587@otcaix.iscas.ac.cn>
 <179806765159.179043.14123306612685962459@kernel.org>
In-Reply-To: <179806765159.179043.14123306612685962459@kernel.org>
Message-ID: <179809852063.2423894.13457389665593317605@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:48:45 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S2
X-Coremail-Antispam: 1UD129KBjvdXoWrAry7uw1UCw43GFWxWry7GFg_yoWxWrbE9r
	n5ta4kJw4qga18KF4kWr45ZrZxGrWDKw17tr4qv3WfX34rXFZ7ur98urnI9rn8ta9rtF18
	Krn8uw45Cw1Y9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb3AYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx
	0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x02
	62kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjxUyahwUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

The review is right to question the cost inside the timestamp window. I
found the accessor pattern by static analysis. I have no measurement
showing an out-of-window timestamp on a CPTS board.

In an arm64 build, the posted change adds dmb oshst and dmb oshld inside
the window. The read-only variant adds only dmb oshld. That comparison
cannot establish the cost on an OMAP device or which accesses need
stronger ordering. I am putting this version on hold pending a hardware
measurement and a review of the register contract.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

