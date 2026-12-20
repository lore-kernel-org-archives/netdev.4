Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743326;
	b=kesj7rbe3ya3GxZNjg/npGmJvU4cVkh+fjvYhuTZrvtbk4XSehybUQxvUfFxjHkPt3jj
	 Mlq7THDRmuTBmo1LW0Ji3uUNzTZ83u/of/U9vXc/vT9JWDhPXIiQheYiKrBE5DpbkdPTp
	 eefwPSk08UrE8q1rxZRCQbbghT4ALGjHTdWStzE91yC5EOw9fTvV2Lpsol+YEmBJ6a8Hh
	 r1WNRXtwjuNg4E443caP9oYTJYHuYuA0/h6xxyyq+WWj049VPr1Qn/zk53GyhJS0a71z0
	 q2LXNNqwVVA/+14aknugzXYmYbCKsuvmMsChh4dRSfYANg6iIxag5j9dh9Bx2U2t9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u5yTVrjGmtIWdIpKordAjwh8yfEz2APsnEZ0k2q+OvU=;
	b=qRIUsN5m4luOnovHPH4ugt4QdPuHXopOP/8GH/vgXsfgxiSOtRc1+2mLp3kJwe9CFnEp
	 kOj9w6aFvbSnzbGHA8R8Rfyiurn3PuGCRJ2ERO2sJiiuvrR/BpXwmXbS8FTUvKunJmNZL
	 d8aDR8xr5HxjxTwaa/MkZvsnPr+cSuZuupQ/BQd9hkECfucLY7KfdBJ9Nx0mIy3ohqjJy
	 11x34XQcXvkYOY2jw7g4G9kbJnQN96bqdh08wubA1U/s8LOzkazCrZnZKAW5M9G+F9j6f
	 vqN+NwTbgXTOLDkJnt1Y1/WiNfhLbSu7izklJOoSSHG78aDUyhOy8186TMGV2NTFOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfZiGiMc;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC01606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC01606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfZiGiMc
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a4128725so2213134e87.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743324; x=1798348124; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5yTVrjGmtIWdIpKordAjwh8yfEz2APsnEZ0k2q+OvU=;
        b=hfZiGiMc46qL0yUw4KvnAQ0Fs3WkyOriF99e93QzgCXk6zpNWg9lUiVXlVkkTAP5bg
         9RRVw/feONX/Vm7fRmnwyGqwBHboEUvlh5iSUHvjCF2JZGvsjcFk9uxrxfLz8jSikQeq
         ybEjsNchIUmkHHssswUtrpMKpU2kcWhHDg2RDhDXhtmUeAhOVsG40IM8khgCwcTQE++S
         cSsXBG1zlrMAhLjr229yEq+cMYyg4pWL7FcG4GBN/CtO92XsEx8zZyjazJB63LUy/2Hi
         cpYsY/XMr954pOVy5V1MN5NPYmA8BfHMVjZQMx9VcgfFA4cPneAp5lDPK/KzrmzbJZFa
         QE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743324; x=1798348124;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5yTVrjGmtIWdIpKordAjwh8yfEz2APsnEZ0k2q+OvU=;
        b=VqKdOF+dNtOqL+K/xkC4B7QT9ghOlpYssRCo5k7LhamhW0Ju4qA44zJpMLpKrCrSo/
         FUYRZAjdqFejFb2ZpA9nx7ilM8c0bF91Ccfh+Q83yG6L2s/gV+25Ii7voG5gRL8LAHrI
         Nb1fa7g7y8kOAJjON99fk0NLs6LPHTx9cKfejs7zDhi+0QfiLybIYytJSvwgG93E1u6m
         nErgLsQNAI3GIPtVq+/zZhE9iDfEkyTm394Je0xmzthUevUcYOCYGWrQacGsULyDirzW
         CHN8mmqHDpTPTiISNm5UkuhC3FEwsDCp8BCr/hnhfa1lDC0x83MzZW/2XMCyEkWlwxI8
         UfZQ==
X-Gm-Message-State: AB4q+uFvx7RC9IetobybRj3JTzm5AIjgDVOGHWIzvkfkIxiYD1BKcDot
	VfcyDU3tpjkEah6SjEU/saORXNe8QOW5gjT/sgIZam1FkeE2HrdRSkOL
X-Gm-Gg: AZFdTZdeSx5lx3Ao4TCfPnGjpV2mSt6Fe6QHnuh66cwVXx1egT0HcAC+h/eUAi4hWOQ
	EDA5VepFzDWvVTfatChT+Zo7Gm3igeNKyIaTuF9SJ/YbPW1Pdx7wWFnQna8j3YC3btzSrAxCHZM
	bSHI7t/XXKA/c8n/M70LWOzsf2V9nFmhdiGLLcmKeGCrsyNhtnzJ1+CaxWtC3DIJX7euy+2gJzd
	hNFlqWXhtl/IMxkQxxicrwYgNYdUb7iEdreVbpG/9UP4TFkFnnqvyWAcn4BQOkVGCL/TOctfcSo
	H2pLl2V9wChToex4SchU5yaN4JpggrWdAm6tfiTbrTSRUetwwN2UfOhGs5yqjETJgC8sdqemovX
	WqVzCBOjdEWFxW0FWA7cbl5blPQBGfAZHvrW02KiqIQzoYVKwqEOc9AgNymUPeDNi2HQ7LCgQOS
	jTGRBef4cViS1VJpJzhQFs9DCnO+3Desqhb95wL9dgfJZtekfo+hMkM8vuWCDLcQ39ElFsbQ0wA
	GcaI1oS31FSECdD13dov/FL9yUN4mIYByXZCmUZ/vt1oHZDrzE/BAw0UDldxVhwdPbwZRnYaeH7
	UK+YZm+2RwCOE+LA/86Vy646f+6GCUVWfO7MjXcNPbAnOQ6bZL/xtOgSAjuAwhqujhaKuuSEsZT
	Y
X-Received: by 2002:a05:6512:124d:b0:5c3:9601:55fd with SMTP id 2adb3069b0e04-5c580a504bamr602619e87.41.1797743324195;
        Sat, 19 Dec 2026 21:08:44 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a7c5sm688532e87.74.2026.12.19.21.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:43 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org
Subject:
 Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <sashiko-outbox-269207@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
 <sashiko-outbox-269207@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.12927310064670094418@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

> Can setting NI_CPUXRAM_PKT_DIS_MASK here block the subsequent
> DMA_LSO_TXQ drain?

I've changed the order locally. I disable CPUXRAM RX first, leave TX
enabled while waiting for the queues to drain, then disable TX.

> Does dma_map_page() with DMA_FROM_DEVICE discard the zeroes written by
> __GFP_ZERO on non-coherent ARMv7?

Yes, I can't rely on those stores reaching RAM with DMA_FROM_DEVICE.
I've switched the mappings and syncs to DMA_BIDIRECTIONAL and clear
the used range before handing the buffer back to the device.

> Can cs_ne_rx_poll() avoid calling ktime_get() on every packet in an
> already-settled batch, as well as twice back-to-back when arming a new
> rx_batch_due?

Yes. The poll loop remembers when the snapshot has settled. Arming
the deadline no longer immediately reads the clock again. On an
ownership retry I reuse the retry deadline for the same snapshot.

> Does calling napi_complete_done() on every 16 us settling break defeat
> GRO and create an hrtimer storm at 1 Gbps?

I've reduced the number of waits. The current code processes a frame
if the following descriptor is already CPU-owned, and waits at the
tail when there is no such successor. This follows the vendor driver.
I still need to establish the DMA completion guarantee and measure
the effect on GRO. A positive-budget poll that makes no RX progress
no longer takes the TX lock to reap completions.

I also moved the pending lists next to rx_lock and now return up to
eight buffers per pool under one lock acquisition. The Kconfig
dependency is now ARM || COMPILE_TEST.

Thanks,
Fil
