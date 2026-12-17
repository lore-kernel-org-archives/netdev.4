Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501660;
	b=ku+ApngIw+OAO0CvXwUqCnl09gHnQfRP9Lu9E1u1Q+Gxrw13Vq1+7SDwubLnNRJwp7Y1
	 tKTyt55RSEO1ySf887A1P+SmDC7eJiuvbvHbZE6lZNXQfVbH7/3YhQlG1KzMkzNRV54AI
	 XmhjSRon8oT+4N+nBBCycyylPGjT2rl7iWtNuhBDeAdgnmLaSNTArtawLLx1j7ZhuGWZ3
	 U8779BxlX1aPXG4T/l4dFlZXt1ZtvMepgmjBkAP6Yfxr85d5XN9o1rMVhEh4Uls8rdBV5
	 5o6JxfhhMjX7R4QeHm76k9UUC451oGmC55n0CFBXQQHZgCAgpU31CSHEqoGCy+OWnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WRYX4oYePkUm+7YJse302uPrl7RCGDQE8jFRobALxA0=;
	b=Uyi5tlmyHxW68ZZ3apubo4Q74rlvriCav08ivAfS2pYh5YwryugE86FCPEwMrh/aafvN
	 UBmdVS8JzMAJTFzLDlFf3coO1QVEzcuP6A8Dk3O/bJFU46qbUxme5dzf04ahC0vxkJH6c
	 4nslbAxDEutYSs4NVQX8iT4IOaC2tiDhv6ckz//nXMcRwrR+bpxx8UckyerFxCHu4WdQ/
	 /1+Bs+NoRk/d6KJGSa6BPXZEBUpl3xBg7r1jvbfw9BrCsiC+7I0FbV6DdEEETLfSRAMys
	 gD+FtUby3gbYxdVYV2SqaCSToMzRKxUkxI3/MPN7HGvshed/wuRD1YC9rgX5upBZoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7xUKYGk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72137606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72137606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7xUKYGk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so4330275e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501659; x=1798106459; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WRYX4oYePkUm+7YJse302uPrl7RCGDQE8jFRobALxA0=;
        b=X7xUKYGkV5ZHaHSfDmysAgSyjAFh2062ZubQuuU4Ul8SxHrC79B4ITCX4uwG2G8GSM
         P1Qeq8cfVytN9jZi1xayWryrTZejf0JEatl1fQ4VtKtpd4pTJvVv54N3EuD3Tt5wtC3z
         CHEacwz/J1tlj9iksi24GU4eduDkfW9JyNwNR7HHd95ljwkSaG67wbCWa/38NTkguJcl
         gtE/NGKbelSY7C3PaSTip4LdrW+OLy3O1k+3v1ytRnur0pAcXdq2quVL4Pwxbaoa/M8n
         Np7ClPL5mvo9vUt5rEbspbXgaOXIMi9IsqnwSRNxVfkcHWurtPr5Lm2cPuLUY5DKBvIm
         0Edg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501659; x=1798106459;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WRYX4oYePkUm+7YJse302uPrl7RCGDQE8jFRobALxA0=;
        b=EdSLDIKns8v8NTysELJDEbXxFAUHFwwTZ8WIHi+UhEqs2YkmfCXT8ll5IGmEKSmH+B
         OCh7GHZwxn5ffymdlKQDl0cNRFi8xfNuJYzTKJWDat5qzkbrUe0WARSLbB/pomqRezpb
         IxNltcj756mKr8VYsxUSDkmyRyk41NOjBlvkd/t8gdA5XaLEsMGuN485BMC27Se7kE5P
         tWlxUmRqdf9v493baXDwAeHIEgrVuIUV/WOszzjD6WbX0ZoEDfrxc3fIPr+nuNK6JWyt
         306hBwEVEwKSUJig1yWoyNs9SsHQTb9zrGDriL3M1fqpYcS+vGmlFrvDJ+oa0cXlQ9wi
         7K1Q==
X-Forwarded-Encrypted: i=1; AL+hErEfeRyZaCL/yqn9yCFWQE1RNgqmQEDoFrUdeydCxq/H4Id3YyEWh1ohwldnsPhUzDUYKV/CH3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7MCb8BfBBr+J0XMfsKOfFYszdaGedyFzFNL93dDf9qpd0V2hu
	x3v0VHFYX3/8tjWTNUlIJB4INdUrZrWw8X2pV8YsMbjq1V4e0fkCF3rBC7l7JDHeEGc=
X-Gm-Gg: AZFdTZcAw9JvlGUiNc7Co1dNaLCIQlxck/mAlPX9EQNlP6CKr+xwswwq1cRds9FToli
	HG/osn7owN0Y1p3VnYkZJunvdFQBTOp1qKTldz6eq44gT/kxnIvohti+Rujb8nAVtLUezvuBWlZ
	+HlX2m8qvzlQqscMumhQeADE26PZTMpTulRp6RaPd2INmygDWo/+WfGQK+FHm2R8fGG2GcmlvsZ
	Eq+9Vz7ptV49WgoFWYGnFSiPTt4sdha/XRO303Lmg7YQr4fv7z5YIQQCNCjk2F189sF/Vlg84sX
	mBizpI761Oki4JGC2dXt1Brzux162pKxI1iV8Su94KmM5IE1zJsuUCeqFIx1vp4FJPXhD/tIS5Z
	ZgRV/CsWddt7BIryRUx0DCFU2XikjGHBtT/JVQdL9eDrFaMB4GHnR/SN/egpDjz+yUcGKEkxmoz
	J5+GlBzhKZ+YG/Q1Bc+ZaZZhSFtx7plztlYGFg6wkqK1CBYThXffYhxumM+B/1aopGmL0+baWCO
	pte7Klk0kPMAtdrsau9cDZHud5LrBJmEdwYFueeKP8/SQXQ8CKZeioOHVqeRyy+61tBbjMMF4kX
	ptVIBHJ7Oa90mrtrTfasf9tBprJ9wfTXxep5RXeoSAYhf1siNJE4PCC1q1CHHw==
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr17319965e9.28.1797501658166;
        Thu, 17 Dec 2026 02:00:58 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm11618124f8f.30.2026.12.17.02.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:00:57 -0800 (PST)
Date: Thu, 17 Dec 2026 11:00:52 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe has finished
Message-ID: <ayOy1PRglNF94bO6@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210112606.345505-1-gabin278@gmail.com>

On Thu, Dec 10, 2026 at 01:26:06PM +0200, Andrey Derkach wrote:
> The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
> and probe sets the driver data only after qrtr_endpoint_register(). A
> packet that arrives in between finds no driver data, and the callback
> returns -EAGAIN. SMD delivers such a packet again later, but GLINK
> ignores the return value, so the packet is lost. GLINK can also drop
> such a packet even earlier; that is fixed in a separate GLINK patch.
> 
> The first packet the modem sends is its QRTR HELLO. If it is lost, our
> name service never tells the modem about TFTP or the service locator.
> The modem then never loads its WLAN firmware and crashes 40 seconds
> later ("fatal error without message"). On two sdm636 phones (Lenovo S5
> Pro, Xiaomi Redmi Note 5 Pro), where udev loads qrtr-smd when the modem
> opens the channel, the HELLO is lost on some boots, here or in GLINK.
> With a 50 ms delay added to probe it is lost here on every boot. When
> qrtr-smd is built in or already loaded, probe runs in the GLINK worker,
> which answers the modem's request for a receive buffer only after probe,
> so nothing can arrive early.
> 
> Keep the packets that arrive during probe in a device resource and pass
> them on once the endpoint is registered. The driver data is set only
> when no held packet is left, so a packet that arrives in the meantime
> is held behind the others, and all of them go out before any packet
> that arrives later. If probe fails or the driver is unbound, the driver
> core frees whatever is still held.
> 
> On SMD such a packet is now held too, instead of being left in the FIFO
> for SMD to deliver again. At most 32 packets are held: usually only the
> remote's HELLO and a few NEW_SERVER messages arrive during probe, and
> with the 50 ms delay no more than 3 were held. Once 32 are held, the
> callback returns -EAGAIN as before, so SMD leaves the packet in its FIFO
> and reads it again after probe, and GLINK drops it. A packet with a
> length of zero or less is not held; it is dropped as an invalid packet.
> 
> Probe passes the held packets on under the lock, with interrupts
> disabled, as the SMD and GLINK interrupt handlers do, and sets the
> driver data in the same section once none is left. If a packet can't be
> passed on for lack of memory, probe drops the lock, sleeps for a moment
> and tries again, as SMD would have done. It sleeps at most 9 times in
> all; after that, a packet that still fails is dropped with a warning.
> While the lock is held nothing new can be held, so probe is done after
> at most 10 rounds of at most 32 packets. A packet that qrtr refuses is
> not tried again, but it is counted as dropped too.
> 
> Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

Can you try this patch instead and see if that also fixes the issue?
https://github.com/stephan-gh/linux/commit/b274fc33d037aead6eba87643ccf7173eed64e90
(you also need the two commits before that in the branch)

I believe it addresses the same issue, but it's a lot simpler and
doesn't require holding packets in a queue. There were some things I
wanted to verify before submitting it and I never got to it sadly. I'm
not 100% sure about the lock ordering there.

Thanks,
Stephan
