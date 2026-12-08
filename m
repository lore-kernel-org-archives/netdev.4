Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692668;
	b=5EEggYRpUNpkhCR2G3EvdgKsc6zCUSgEuqBdXdeHGv5P4+fLo+MUKmdlFOgjlVQlQdCP
	 GAFCCp6CPljnqMOtnn5oOdzfK6thpX250cAoYrHctjnoR8RLeiA5Hbh80tXmqRE273fvo
	 500+xYdH1sXh2l6vUBTcfQx0kAK5xn94mPc7RVjCexJNFOm6TalP+skWj9YWaURXVV6F7
	 XNM6/6jnWR5hfpuZP8bEQyK+yjPqe0HiWLlZJZcmzvuKZUnzMTnzWk+u0RSS4elharRmG
	 qyvJK9E7LZgaOOplaWTFQN9h0SatGft588Z4EXCIRddje9y+lU7GMkl4vFhuHx7lMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bUTUMzh+3ELNiERTXolEA111ssuFJYrsBzLFmRcJHF0=;
	b=mAvRks4zyN7jo9hc8jH6xjdC+j64CWfhvGsrl3prh/oeuJdCNEEWAtu7uddMzDlmKeV/
	 9gT9nXdMJRi032OwgHtout4KSMwwFWvxJeqmd2ShE1doyP5xN8iLQzwGAC/vOJmJRUSde
	 XWTXCvERD0rZqmM4cDEFM2o9Q0SnRtsS2Cb9qAWhEzKl4uHJGgNM/iAzH9MGtP8YDhrjZ
	 FE1mjED0QfXip1QMmfcrcaohLIBIY/F8LtSNoEWaI+e3fDKIcAgEYuJCBcvo4r9P5CXZg
	 4/9fC7cKcMDnHmp7lrhFk7QFRptNkUJBoYloxFaqwyI2hz2HyClGbt/wR/GJO8r1kGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KBhxF/Sv";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8341606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8341606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBhxF/Sv
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389abda70cbso568018eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692667; x=1797297467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bUTUMzh+3ELNiERTXolEA111ssuFJYrsBzLFmRcJHF0=;
        b=KBhxF/SvOTLRCaN7ExwOqN36Yvj94fJuGor3g27ROLyCYUiY3UTBGg47iSST53bK0v
         +TZSTPya7Uaj0LlsGwgRNIX1Tq/JONffaNNkSCCjC/JsRxaPRJn0HNXKgPZsldV7y950
         dPoACAtpUaD8KzTdfYH0O4SJ2RzftDTvjvVIQoBcXGBHXnDEmpD0Dcsw2kPU5bZfaS7s
         Pm1uA3/NexCsPK0uL2rkba9Hv3LaYHtrVjkXHuOsxuE//c1uO46RZPpy04QWCovrf+bl
         WgMEFHBeVN5HiTlNzoK3V5E+02JrMU6nvPUjHREHDFI78RfvlZa2hLiNv0755PdkCATl
         xPRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692667; x=1797297467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bUTUMzh+3ELNiERTXolEA111ssuFJYrsBzLFmRcJHF0=;
        b=m/2UhlIYILfnADY/IJkiRxgP4EwZzHEyIRuvKUgbr8ToG4Yy33SJx3zEuvjibzV5h6
         os87AX4zArY2g504S8ruPB/w9IvZe2nlJE+1JVKcsHyClNy0e7LJ4YfgYFWcuDfELKlo
         lox2/xQWq5t+6sgqpfgy8tHRI/UhpiOAc5yUhMkjKn7y3pxsuP6kHSlpAIdDfrzpsFWr
         AmSz0BDjAyTPI/xmGcmuVw/SD7wJQaOBGxqMtvHCyBALu6F3n6KLO1TfEVCglierOQeI
         S/0t+B0LVD7StAiB91szH6wheGfKDialJPrIbcf0JHdiWYaDs2CcyjFenD2ozGZ8fvDU
         xXTA==
X-Forwarded-Encrypted: i=1; AL+hErFgPgZX+FLAILnOiHSCP240rb5TRkQN5+7tXbeiCjmriFodGKYcRGxyxapEyGmo6H8j/XmZIVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8PSjwl2IpNrP4BQwYx/dIa5Aw2VdZLFfT1QTN+I86VU21AvqC
	9hDlHeY9Ml4KFHj5u1o/K63PoxzIyMAl1hcqYRDTYuAZgzmeXeHR54h6
X-Gm-Gg: AZFdTZcDxqV0ZAdAIXxOt/pxrCrppzQkdKs2rrGv8MCCY42DsHRzkP9hOhpzQW/SDsv
	gEySprI4dXKIp1jm2T3vN53U8jI8y+0umPqx+4cs+WQp8vU5DPIIU8ICrWncZ1R9puMjwhoeEcg
	DW1tpbNMb6MxPNCIuk6auQnxhALgcxDtTmUP5f9C3BUN9iDhMPZuJqwUjklWW0A+q4fH4gkAIgV
	f3mizvOOXH2v61VTPM10pvTsSuLpUMcvGjpa3bJlW3hyTjyuEpJzCH+DaR1JsDA0idONI1pAQJX
	UIJu04f+sVFjMAXze7b6GaWuyCTF1XPjqVI19SMTay1yNeHAiq/Wcr7Gr0Vja8mrjbndijhqWz4
	MnUWotEOt0yTDRIt94VQKEiKaz9Sa5btzxkeHrQxChyRTfgaf0WC7A96SWTlcQFFB0KZkeOe+Dg
	5Wcn7sFPT38Bkwv1FeFKgjHwF6eqPJieuIXdA3taDpsy6+/kyzH7Lsj68qsABVeIcN1l2wicS+h
	xstrdWZYfKvV637VfSRpE+6fsuK2zj0PjWKc0oshfxOWCaLaS3TcwjUE1UtkgnfXq65PdfdvvdE
	KTqsMqv5218InSivqXUT6PA992uFQp2/yCMDfHXZZBcyJO3/sA==
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr13586537eec.41.1796692666602;
        Mon, 07 Dec 2026 17:17:46 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:67::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm46597917eec.24.2026.12.07.17.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:17:46 -0800 (PST)
Date: Mon, 7 Dec 2026 17:17:43 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Michael Chan <michael.chan@broadcom.com>
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v4] eth: bnxt: split TX buffers that don't fit in a
 single BD
Message-ID: <axdat+Y6F76Tys+Q@gmail.com>
References: <20261207031637.42671-1-narcisav.kernel@gmail.com>
 <CACKFLikvwoVbWqOMhsLyMqHtXwrF7Ra-TguVhU-vwBPkdfUwWQ@mail.gmail.com>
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
In-Reply-To: <CACKFLikvwoVbWqOMhsLyMqHtXwrF7Ra-TguVhU-vwBPkdfUwWQ@mail.gmail.com>

On Mon, Dec 07, 2026 at 10:46:18AM -0800, Michael Chan wrote:
> > v4:
> >  - bring back the TX_MAX_FRAGS check in bnxt_start_xmit(), the skb can
> >    still change after bnxt_features_check() (e.g. a SW VLAN push) and
> >    only xmit sees the final skb (Sashiko)
> >  - update the commit message
> >
> 
> If the check in bnxt_start_xmit() is really needed for a rare case,
> should we linearize the SKB instead of dropping it?  We already have
> the code block to linearize, so we can just add some logic to that
> code block to cover this case.  Thanks.

Thanks Michael, I'll send v5 that linearizes these skbs.

pw-bot: cr
