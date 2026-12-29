Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563265;
	b=azeNZxtb/ZRFCZx+XIdTovr6ZVhT9tq4vAJcp5T9ImSzWwy3QdslUOP7bqe8YAWud+eJ
	 6vut1TpZWweO6pm/jps+tFagBAieqhnhTrTcrAWczlh+EAUQIuf9APkfeBWLNP2yK1doG
	 1gRMDVO4WnMC3Jafkf1WUrh0vecemf784YzuT5bEZ3HNHMg8gP1diTglmo43tGgxccrBm
	 CTtB1pw6avPtJ+1IUKcl3cq139QZZyTZ3DZOpqVB80zTQrG4y4X+f9sXyCw314f+7AOLK
	 +p8eqvIKcSilMmkz54evF+w3CVDWs7AhQrd7TwrxM32sde3XJHPes7dlKVf9JdctEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563265;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mfIFGnQchNkLqs+WZ/zbK1Kuixm9txRKTdRlCcXGjQw=;
	b=3Ni9WJHp7Ou+YJaerqMbzonOI+P3IPWRVk8QbQY2X60WVBcaC9UAkSrplv2w6lSa8f9j
	 YVObUpr0Ce/7QURWrZTHggoA08YFhNT2qYMaLfk/y4+VQzOcrn9c58/nFL7E7ycGoKHrn
	 AaqTXvJEoKJm2Ap26OfWBaVSsuvAvPIFxfRXKCZHR/5fgNzI4EHMqdum4e4klns+zUY8T
	 I0mjjgk2/HMrOjC44edC2Fb0XBk88JtTr50Gy22mbhd50HkumNolKDNvfjAd+EkfBaFi0
	 K9VxYguP3sU2Rpzy/r/PrEFyMgLndyiUbt5VJRliOEHOfoAe5q2NAd7lsLgSMCYU2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jSH4n7jA;
	arc=none smtp.remote-ip=95.215.58.194
Received: from out-194.mta1.migadu.com (out-194.mta1.migadu.com [95.215.58.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB7F606A68F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB7F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jSH4n7jA
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ChVdY24mukUbdPipcIjbyHMtKZ9Xxo9hkwxr5F1OY9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798563262; v=1; x=1799168062;
 b=jSH4n7jA+s68EU/m40eU0pT3+yYmfvVlpoRFz0XacvZyy2OVJR+of4s8RcCMlEXUKbnifPwo
 jcr2oAvIfBO/sRXXTSzX1IssNyg04DyMhxgKB1nu0N1CIdi6Pv/Bk/SsiMBellQ0WKPR6w8g+B8
 VBPmD/TE9rxwO6hiUqn659gw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c27e0399e6e5029;
	Tue, 29 Dec 2026 16:54:21 +0000
X-Mizu-Trace-ID: 9c27e0399e6e5029
X-Migadu-Flow: FLOW_OUT
Message-ID: <c31c9569-0d85-4715-a4e9-03be160f2ae7@linux.dev>
Date: Wed, 30 Dec 2026 00:54:11 +0800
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
Subject: Re: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free during
 XDP reload
To: Jakub Kicinski <kuba@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Ong Boon Leong <boon.leong.ong@intel.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261222053801.145181-1-wen.yang@linux.dev>
 <20261228153013.36f2f2ae@kernel.org>
Content-Language: en-US
From: Wen Yang <wen.yang@linux.dev>
In-Reply-To: <20261228153013.36f2f2ae@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 07:30, Jakub Kicinski wrote:
> On Tue, 22 Dec 2026 13:38:01 +0800 wen.yang@linux.dev wrote:
>> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
>> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
>> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
>> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
>> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
>> dwmac4_setr_addr()/dwxgmac2_set_addr().
> 
> Sashiko reports seems to warrant a v2 (or whatever version this is if
> we count previous attempts).

Thanks.

I'll send v2 shortly, addressing the Sashiko findings: DMA IRQ masking
before free_irq, TX quiesce before hrtimer_cancel, and the same ordering 
in __stmmac_relsease().


--
Best wishes,
Wen
