Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098538;
	b=olUyeSQGItONnDO1kYAegfpJo8/Iv5jpurRr5pejAqDzHBgMgpKbRkKI0Wo/6ruHteNF
	 O2EC99z3SyKQu0zgve9PDadylCt2M29CO/9GW2GCVx/a9gPbYfgVkklCUUTq2Lwj3zhA5
	 9Hrxz4+NKMhMDRgP9/EBPm1qnIQtJrdVcgXKzDRoheBIihM83e8wO3E//CkJzZylgReDU
	 h6ox5LObzjqgaf5MGymfHQQv5i+q6b7qbDlDRXi23naQ+5HwR0b4zeLGH9Vhw8QJUCUKV
	 JrMFZNJUZwtnQHvxQX5RMNtF+53rH/eHz2Th2/ptQ2yHI1lvCnq0utPpUR/VKiPpL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=EcNBud44w2tpAFNHjKZPhdDPm7pENv6Z8LDt+/V+e+k=;
	b=fPKro8wL4OYRmvg+s91NoY99oRE8ZhrFR+Jisw3jAIe1ZzoR3bBpKwusfe0jfDZavqNN
	 7SZ1XdVkzYUm42lfVtAWpFYJhqsPctKcKgW/LHNDV979HUZEnLmUTrl/WTreWjdKiOIZr
	 Z284Va4hWBgBRL9CRQUTKETJaCLqdLXVe1BAKoF4wVh1ggDKs4FEqQaejBTtz+g/j2Vvh
	 6Shx5EwuuvJ8b2GP99vG0SMuNdygJ9Cy0bLSiAPR5t/2FXNCKO7+Wnt8XGkOUqILYloxy
	 9nRRW2ME7hxASYrFiLsaKHqNQsYTpiHydyxVWg049oI+YqXq6tYAA7APRKuj5tXFsqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9679606A322
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9679606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S7;
	Thu, 24 Dec 2026 15:48:55 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: sd@queasysnail.net, kuba@kernel.org, john.fastabend@gmail.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH] net/tls: replace smp_mb__after_atomic() with smp_rmb() in
 tls_is_tx_sync_sched()
References: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
 <179807846067.179043.16097238123120749195@kernel.org>
In-Reply-To: <179807846067.179043.16097238123120749195@kernel.org>
Message-ID: <179809852462.2423894.10010931447778022205@otcaix.iscas.ac.cn>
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
Date: Thu, 24 Dec 2026 15:48:55 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S7
X-Coremail-Antispam: 1UD129KBjvdXoWrWr1rKr15WF47Ar17Gw1DGFg_yoWxXrXEk3
	s5Xr1UJw48WF12qa1qkFnaqF9FgFW3AFn8Zw4Fvws8Xw1rXF1UW3y8Xr1rur1xJayDtF9I
	gr1I9a4UCFn7CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbHxYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kK
	e7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07boXoxUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

The correct helper is tls_offload_tx_resync_pending(). I found this
through a static check for smp_mb__after_atomic() following a plain load.
I did not establish a runtime failure.

The writer clears TLS_TX_SYNC_SCHED with clear_bit_unlock() after resync.
The driver then checks the flag before reading next_seq. My proposed
smp_rmb() weakens the existing generic full barrier. I am withdrawing this
version. Any follow-up should explain the release/acquire pairing and
check the actual driver paths.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

