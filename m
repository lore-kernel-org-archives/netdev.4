Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834685;
	b=fLZfcPV+sHCxTVFsHTXEuFvwaQqA8ieI4Uv+Xw2kDV0wh0fioXHnwK2nyRr8Gy4+cLCH
	 3gnmf9/NjeZi4nGokOhDXB3va6E43ksuaWByPvXkBUoXft35G0dQq9Kzdv6ezocYSJOQT
	 y3F9wdCHn+oYh5sZlADeTyrANNaMrBR2pSezzW65ILFQeCaaRTmNqCTkkgDtYL5lk9ysQ
	 2TIy9Abp/ZX2MK4zYLCOeC5kN6meCNldPYcCGmpfNnrGBlG1Oc0Mx+M5iH95rPMerRDDn
	 E96tjAGTq5ShutljzlbioLB7cDaiAMbpcA4Iyw+zFPs6jbIeFN2L6gRMA3onDDOiLqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
	b=QOHbiL3nWbrSrC6xKPzpfWiYk4CsYZqH1X4CZXQcn2S1PB9KCI8X6DAZ/PPPKL0q7P29
	 uEJPDDb6yWdQWVScwQGWgHIq+VfUoIztVbHpSn0VILHdCiRthe2fPCBo2beTB7FL2Z4y1
	 u74o8hMnWBmV2Xd7k+QgA+0LjvVkl4vtNjgNFc3XNoIntClf+e5jS68RCYf0TZd55U8UI
	 E2s60DxQ+2WWzWJfPwhk8hgVzLxHINsRfTNCrMNJiM+0PbSQbKURJKYFjx5u1dxDV9+Ij
	 aLQKYEWGuR1i4w/TBBqbUhDAjWOzw66Ddnqmb7zBGzIeVKGb32+V2DzJxO7RcxBumww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Af6WdPOp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E357606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E357606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Af6WdPOp
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-845788309b4so530106a34.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:44:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796834684; cv=none;
        d=google.com; s=arc-20260327;
        b=lE12LuvZWQh3iCxmY5KjfYfDvCw9RAWVeAE5nTXgoA4YM+4k5O2awm9vWmys4NLoOP
         rr6lgHeWT6NjnqOJQgJF/x/2S2RWXlaEFDzOJOwNrZVspOGCnnd9V5sGpGHw+YGf03qw
         3YqjHsNResI6sL0WAmnSireDh9qH39Q5sTT9QIMbpcjHUGRBmJ7hNN2kQ9aOcF7sDbHQ
         QfkD2PIG4vQQ4NIJi/nBeHHfgRpMuMrxpIccdMB/v83EIYJmUtutaCpRgVnVT+orPHzp
         68syeavwjI2BVcX/cFLSB21mr8QaI85XQTJzTdp2vr2vZLar80O+dWkH0ydTibh3zc2R
         hZ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
        fh=JfRSfcMlLbFOqh9wlthpXdKvo+tkF4rIfvr0OVe+4nU=;
        b=cUM9DDzGURAp4pVRNEw67Dgghr/+BPnR30+/DFKy9q+YnQGQaK453N5PB8MRhaiDeo
         BiHZ977PSGdsNEi05amtesngO6Bg06ggXDoHRmMtnOIhh6UG/Y8hzwfRC7qRRz0vpRFz
         gJbMplQ7gG2ZlNvnG7jJZZUCtc+C3/7CUhjA4Nyd1q4+6D6+5+uNG1S7Rq+chHlpmo61
         tF+zSMPUtRYNTrvASPQZfi7yG669vbkePhX8TQmfKofOWEWc0/qz38Xl5fiCaMCTmsGu
         JYwSoETHMBLLT18Cpq8Nj/CWQqFkGfKh8OuXlUx/0A6TYwnxo8O3fMpTjkJ2Zubwgaxq
         VTig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834684; x=1797439484; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
        b=Af6WdPOpd+ap3sahpTMPgk5BYDxFNGqYNU/66M2nn29TRvV6jEQLpGO+XEToZyGiFH
         qiwkK342GUPoLIQElCyMUaTluqKJqqSia/8CFrJ5qAPASlJ7BtupeZ8HZgPuRtZWEfTB
         ZG581ZBDjkSv6Lywx6X+vYVu4tzD9XidEPenMa08QHvXfNsGWYLDXxdbnOdMf/jN7ITM
         7Em3hsE/qQUEAW5ycxE4vdcjT2cZ1ozAuCYgO1giwguOOPd7p/jOrEnIe4M/NIIUfUFo
         CTvcBJnea5KCUfskLRSZ6+JK4ZxWNzu6tv8KHr43iR91Vc7a3qBhR+cnMw50EiE7aLls
         ohEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834684; x=1797439484;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
        b=PMVVhtqqRjGuUdQEa368ZLnXUY4n4WYVUTY66B3CcrdcN3RZFKJOK3t+F0FfWDAhct
         O55pIJyRn43xe0VW/jpBeJJhQODwLbMnOsL/rKzaOaFg2ivLlOOAgEL3Ig9CcJ3VMzUO
         f5j02NhyfyjWHvcfVhJgfdCwiJPP6aYJmb3O/qhjpYhUOgabLM+ngtdet0MEgtD2L1Hr
         CJBzSk4ZinV64o5BJnbZ/0hgRSxAqdVgije3y5GMZwOS+7LzwJ9qcUNKtY73vziMjY/n
         5bqcINveFOaMrBTUKUoaiBW3kwgjeDqqqiYL2+VUQtpAEwcNswdISFDrg6/PXLdoWz7Z
         TNdQ==
X-Forwarded-Encrypted: i=1; AL+hErFdQf7wb860RCpB6GgbGHomRBO7Xvuiqzsstsy19xhPyqNYNmf2gJlaBmSJRziV7IgCPNc7ty0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rLGFOAZpbit9RwRKyVokRAvWE4/Iig7XgD2mG+y73AHAeIYUJ
	/yAu1qtgl1bkM4wQ+cSP6i031kruuHKesgELUN5W1WR27VVtRq25e9B4JSBD2Ykf7NLkYFEKnxk
	PFNgYKMvAVaOymeFNVsc2shw1nzizeutqU4Urx+zo
X-Gm-Gg: AZFdTZfoM3EvtgFInAvVjuiErsZ994xEPx5h+gAo2jAvRp4b9WkizsPlaBq3ZkOfYfi
	FdymHLLoMU+Vv/5O2A5KhRVYo4q4KlSEAnCniX+nsZ9aIClyZ1LsIPOjNPch8SM+zxyhDh0/X43
	g2gjw6SM6qalAQkyzdx4Lfk+C3udKlWoDudy5i+yX8eUrdjiFdmda1LIUjsvjb0i56IeTCA2EJk
	bg4S8LlzsMPK1vGAvuOmS05pp+MxBv/LrkM+zEfv5aswkr4yFgiChBXfaY2csIUyT061v67riuy
	6zxJ0jAH5HuTtVN03B5VAi2IzcW5eiC/KsCrpzfAiJ5+7Is2a8gTPCQ1Wx5/++87glZvNAnWbXe
	DDNz3QOEo2C2Zd9ZlQjHwPz1gVUbYQSwyVSwnVBwf6zZehDNwADJUkXLhVxD7SAwPamfpXJvKQl
	nTh0ML2AMENhOM8c5PtQCaCq7oHMAYnxnA1fo2iq1dSRFFyQOkzSrGpN/U
X-Received: by 2002:a05:6830:2682:b0:829:2af1:a07d with SMTP id
 46e09a7af769-8643c4820a0mr2334455a34.5.1796834683450; Wed, 09 Dec 2026
 08:44:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <179678573172.3307.6641439361327020066@kernel.org>
In-Reply-To: <179678573172.3307.6641439361327020066@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Wed, 9 Dec 2026 11:44:32 -0500
X-Gm-Features: Aa3M54okIi8BEYBz8l3eijldbrVLiT25llUo19e_cw8kHovIONHP_4jKTApFYBA
Message-ID: <CAHYDg1SOV1BxKE09jo0ATzKCCEJAPC=CzDpKqceob0r3cMahRQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	jgg@ziepe.ca, leon@kernel.org, tatyana.e.nikolova@intel.com, 
	emil.s.tantilov@intel.com, jay.bhat@intel.com, joshua.a.hay@intel.com, 
	madhu.chittim@intel.com, mustafa.ismail@intel.com
Content-Type: text/plain; charset="UTF-8"

Hi,

I hit this in production when an unrelated device error caused a CQP
timeout, which then caused irdma to request a reset, resulting in the
IB device being deregistered while in use. This resulted in the IB core
warnings being triggered. After digging into it (manually), the potential
DMA-after-unpin scenario was proven with a focused test (all on GEN3
HW).

I will include this in the cover letter if there is a v2.

Thanks,
Jake
