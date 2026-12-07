Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678518;
	b=27cFW/kkWFOKUAb8ugIVUCvTNHrlvW0h9K0Q9FzBEA/Y9dwQs07sxaHvUSNEL/Zr4XK9
	 KXVEg43ynMDxKenLIC7b2sp2mDrxg1bgHrN8AUUO0sDN7SSL/iWZ34FUU0Q8wBEXUDCvw
	 mIzv8PcssU2I+RaMjQDAxl5hwRDZhNrPJm0JXKU/mGxTQ5rpiEn3cJg+88r+4ikIA6qLV
	 rbX+awmgf8stt5oki1Wfi6VjVCVSHgrjZV+FCUJJ8q8FXflRKkbwCX0gv6QIJozV6aD4u
	 V+l6NQHxe1B/OHq7I6lkROhDf9C7m4dW4uV1b8XQ++aV8NxkKWMATYXBsCagK2IedDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
	b=uf/tGy5lIAVZImQNkBCgzTXsF8yVIP9+kK800AVNB6KrlxTTxjxBGh3TIUUqlArQFutw
	 yVqdW30ltWS2d3wss/AROFTZEQ1kwe/V/I4NVX/5Tumtzbhpi2VhzMb85dXyxQ1K3OcZj
	 MzZlCHG3yvX4bxvrTHTqe84+8/JHoFs5/fPw3tEvocs+H2jeV/5Zsr4lKFb5poGwlY6Qp
	 xAngmUnMcK5DoufecKk7pu3yaOg/9ngCCJJSvRC181Gba+BYilqnMrN5HUDCm8edbe76+
	 gQyDtzI6aYTri4C+5ZdB0M/+HBlLBehSiIp7Qi4lsPOSBT8nTKRZMmtt6ABRuY/PsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Gt06NAqn;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADCD606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADCD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Gt06NAqn
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so5005497a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796678515; x=1797283315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=Gt06NAqnvCr8WaXyNzj439BZQd/IFSv6Ouo6J5xhPisuZWeukL+W1vADIxHUNbaaOe
         v1nZAUAOh5M3SERZgg2tuWIJU5/v8xeIeUbpBgOFprqD6wta0mgouWtO/N/kX1N0emD4
         JEMZ/N4TzH+cc09YNTuWqPdiVb37r2Z/sxjN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678515; x=1797283315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=yFCvChkTCr4NHJCmRnX3oIYiEByJTQ5jQrHvyzAWifbd1pc8QGJKsczwrYiCGuPlei
         cgz72gnEmgisJpSK6qRKKqH/q/zBXcUsg1eqrU1/HAaUMKl4ozsbrWl2NI8DGLEDAm35
         IJQwtuXKneFpJEMi3VatXt/PIa2CiBXKsxOwWZ0zt2FFwzFdkCMekO3AvAWKN4rZiMAM
         ztnpw4IIZju4c3P4DR6DrzqZP513026RWWpwZfGfbwtrxVrT4v3zq/EpZOnWnhJNPdWy
         26lQQ7Sb576I73KMmzizuunsrt3iulHR0T1YwwNoXBLZaYIviSj1uAKVsJ1PJkZlXhjZ
         pemA==
X-Forwarded-Encrypted: i=1; AL+hErE8VySpqXDOJwlu/vzE0U5ZkljnJi6ewwH0ul9WXDlHGo9FSM1N1X12rfCXiiy5UUKugONVYrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHRm1fMRLbzM3/d0axpDspuXbONjI5XCxM60ixIbGrTCQCvSqL
	hLijJ2nl2MlxUfd2BvBQjThxErzL7Fetn7iY1hYuicsBSAIO1PBcWCAfj5wmzIODG4jjfeMRjLx
	Vn4XHDd0=
X-Gm-Gg: AZFdTZfZnmzPqRpSZ9w/lNkwc+KmS//mu939ZcPPCyO0Qu0hS0kwkf79x0zZt2WC4yw
	3huqiWB9jNYVzw4aCYXd5nhx+sD1jeBnlLJhmWtdxgxUxln6AUNucbMLdY8ViIHE5OgsmNhlBbE
	1ptDkPFGlEMCKMPcbtGNaVQgXbpUSSaqejcVoHmSiNkoz4eYhoXMqJApFF2n7r4h5rRQPBEoy4J
	ijXsXFWM6CzXnmXF3tMCdWbVIRSqUxiGE0bCFXk+rFC7DWB1/FOAuS0qo+odtqWlJWViWeBfmMm
	+Rn9KxORBROQvB/j/6agGiKu+eemocvZW6c8ovKKndU/slMQoajArj1Y9/PmecYpog3vaVE15BP
	CD/Ht0Npouc5FPG05p9RlRCzkiHZCPC89V6+CAKAGcOU8ZMlYx08VsPVFGiVfPE/QDOwGJbm0Nm
	0JfIlRAiY08opO9x5A1PV73arlff0xi4o7P0YO10ZA2qD1GuOY3p8xHTg6UGL9gyun4TpMOjmpq
	KP0O8tXuph89fANsS579i27F6FUl+uiVeU3kkGzfbX9M/YK791NFZNFL9IAOEZh5n+yegtGDvag
	6P2uzJ6JCxGEjxnEQE2K4r0qoeb9566Iy1COTdH7Hg+YAjpxOH5DA2kJhspXyMmxc3mTGMtMS38
	GjA==
X-Received: by 2002:a05:6402:5418:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6bcc1c0f264mr7032731a12.43.1796678515341;
        Mon, 07 Dec 2026 13:21:55 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3592701a12.34.2026.12.07.13.21.54
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:21:54 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5545be03b2so318721866b.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:21:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3IpWS8cNyd1WuDQOIXs6FBjZFtv56mJXGymjYD62c0A9Hk/gsiuJJt/T32+CaJeWBWqpy+u8=@vger.kernel.org
X-Received: by 2002:a17:907:9282:b0:c55:4874:e8f2 with SMTP id
 a640c23a62f3a-c554874eab7mr406991366b.15.1796678514393; Mon, 07 Dec 2026
 13:21:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 13:21:38 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
X-Gm-Features: Aa3M54rxts77YmihJ1oOBuzdQuMchRGzOTRn1IpkXnB4o_Z0NlFCcEuxCWhI_B0
Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

This looks interesting, but does bpf really have to have this
disgusting pattern where you have typeless initializers?

It's not the 80's any more. We use proper types. Why can't bpf structs do it?

Having to cast to 'void *' is a sign o fa design problem. Could
whatever design that forces this be improved on?

            Linus

On Mon, 7 Dec 2026 at 13:00, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> +SEC(".struct_ops.link")
> +struct bpf_nic_ops driver = {
> +       .device         = "none",       /* the loader sets it */
> +       .probe          = (void *)igb_probe,
> +       .remove         = (void *)igb_remove,
> +       .open           = (void *)igb_open,
> +       .close          = (void *)igb_close,
> +       .configure      = (void *)igb_configure,
> +       .service        = (void *)igb_service,
> +       .xmit           = (void *)igb_xmit,
> +       .tx_flush       = (void *)igb_tx_flush,
> +       .poll           = (void *)igb_poll,
> +       .irq_enable     = (void *)igb_irq_enable,
> +};
