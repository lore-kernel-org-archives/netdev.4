Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785242;
	b=4Vg4WFP2maQZNsWW+1Sw1s5X/x89Ukd3m2C7753zeq+QCWma2ILCEWvX0GW9Jms1tsHY
	 kYKUmG4x7LkfL1JvRtnbmtrpT3lQDh7wYXJmDzAH8W9ETne+Auxs8jDevtUFEIsrPaTHU
	 zoohT2uuVM2vhChnhU1ejh1nDuqK3qHRBvkjfG014Q3vX7jagWjwAHadwrlxcbuuJ1D0J
	 LYPxadDvFYe0wsFuAgEbGxi03/5mcjj7riBfn41qWPiSZpKgZtrZUXXSWiWAeBvG9ckxg
	 nHIVvClGGwUNy6x+DXQrb8ZEyil3GEIhg82PjE3XXhPYHvUvt3letgM/3qY6LDM4sbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
	b=m55/QMW1wgPVwtljT+C10HzYaOcrlxVafLW9OyY9AIN+WYb1696xCROynEAlsxk4jnaK
	 idSd5XukOJrQLnrSplN3o0JOmq/6+WdgF7hAnq5Zx3/pJMG/EWqXlZrCKYlIopRfzh/3x
	 eRKuuXtgeVRdDvXBmwAAFAz/dWqzmHYYm3g45VRPnP6OGKghmuy+FTThBJ3Ju6U8OMm31
	 FuWCxj+EFGrJ+D3WsHqQn+zQe7tZxIFP0QeliE8AbJ97LiB9Mdp4MkSPbR5+MmKXtOLGw
	 TP/HKAvEwgFtC3d1880KNcGJ31U0wf1OLo7kskUC21bOUqKWomcd8VaRy3Y58QsuUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3HdoHP;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47EF606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3HdoHP
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso256911b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785241; x=1797390041; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=rP3HdoHPqra0AbonJ+lv1/Ktp8oTNrqx+cC0odQxYjmXR3k+kuAvXvfv0Rab4rk/r8
         qcchEjk5eWsvD8XtLZQyEszCVvMZ9wt0Cfjy5nijhglNk8EhCOxhBCxJQaS7FN5xVTwm
         0ZSst4MCvIVFG/bWxcMuewVYcBigPlVHj+tVj73xmQPDFP1bkmy9Rl8R8nhIR2vhFXBM
         aheHGra2juxwzy/SUgMcPVDciQuIdcFZOgXZuXBGTAlQtjI25CDOCKjrMQCZtRl2xSWH
         jYkPqKoGsdKzIjJbvK9c1Ti5qDTRbBchIIeRjm0bTSRbU2xCYlvHydTMaJFgblQBvVMV
         742A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785241; x=1797390041;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=2I1G8KMbnB7r2MDebKB+K/ecQX4vIEOA8q5yx2yNR1GOXUXpJmUt/jyopUWVRe4jV/
         bMHzS0oQTy6tqWaRpChhfj/MTtzR9BXbYZjhRC9PTqML4NWOef4SfeOpBbJUwVwMup+v
         b+7TEw9juRIBP5uNY36fjmD4HE/mD5hFDzQ4MhCQ8h1ErnZLFmP0moKSEatkKs/bxwTk
         VbRqhc3pwZ5DWQ1WOuHiicYNOAwW8FXU4/KAzAc9nMO3itwPKJwblR3bABaHw6RwTA0N
         cNNOJHbY/AqM7PGGfPymqu4wE3LBqw3zQ4Jxr/eqVZNTjJ4aj1bdYgAConDDi6LRI3Qm
         xGyQ==
X-Gm-Message-State: AB4q+uEtmAVSvgINwe86k8+BB1Mlk09xySGgA56MiD9Q63viw+jy2wdr
	ng0dzSCOwdzgFrRyC0eP8/eR14IrwWbwvXJL0djfm3/VRpP+isCsgTZ5
X-Gm-Gg: AZFdTZf2rpBOPUrIGlSsLx/zoeQQg1ih+Cth1YaY8nf+4/oyOgF0b0G5lmmtKiLxfkP
	8gihki/uEZJn56BRU7qrkeCaqwQx/cuagfaBBYP4P9eXL2nzfHVaj1RQvRqA+x+CqzLuhg9Ob3O
	I8/WcigO/VG5q27Aq5AZXTXB6KBUkJ5iAtBADtXpt8wg64wCeLbkjqK4H4Bt8IXzFi2f1LPrw2D
	Y7mlvsBck3nWnY6F80T0w9Ap+BaNRF5exzUlIGEY1jzQ8/g+g6M+dGJN1ODoigoMKxghgilgjHq
	0vAubwh2a0AenQQ61flTjL9+Ors0RmKPIO6NHTy/Ao06pcme+iKRqpWQmJD5fdpCjNIa30T1F65
	6ovUPBF08Qr5ueoOQxtW3tQJpT3CqU+34Xo6Xa8Tim8HhDQkxvP94k8QSfSleAG2W9IuOoXlJxB
	6rtjOg/4wNuiU+M+UP/Y4HdnOkBsIAzK5DsdsO2PXZh8TdnWM/FQPja1YPFLj9jOv1+y/yM59Qt
	U40Eu8bMLBVzlRxyl4UBSayXHpilseu4YmxPTQ3RJR21CK6NmzNqCGrvy8JpTmN5syGENlS+MHg
	KTpMeXqt7EFYYron4Z2V3+zvpItdwIUhy7VogCGo2GcB/hTbJG0pkSqpZB/iBULk1Zsm/i+ST8L
	mV40gXp0NhVx7UNd+HUknSA5rVRVkzljZmwQ=
X-Received: by 2002:a17:90b:4e86:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b86f102448mr1904254a91.9.1796785241165;
        Tue, 08 Dec 2026 19:00:41 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1567752a91.14.2026.12.08.19.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:00:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 03:00:39 +0000
Message-Id: <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>
Cc: <netdev@vger.kernel.org>, <linux-pci@vger.kernel.org>,
 <iommu@lists.linux.dev>, <torvalds@linux-foundation.org>,
 <gregkh@linuxfoundation.org>, "Jakub Kicinski" <kuba@kernel.org>,
 <bhelgaas@google.com>, <robin.murphy@arm.com>, "Saeed Mahameed"
 <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch" <mbloch@nvidia.com>
In-Reply-To: <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 03:10 AM Alice Mikityanska <alice.kernel@fastmail.im> wrote:
> I see that the error handling in this implementation is different from
> the mainline driver: instead of tearing down partially open resources
> and reverting the "open channels transaction" to the previous set of
> channels, this driver just bails out (and then the BPF-NIC
> infrastructure resets the NIC?). That's an interesting idea, so...

I made it minimal, so the patch series are readable.
It can be anything.

> Ccing more Mellanox folks to open a discussion of pros and cons of each
> approach (maybe the simpler one is worth adopting in the classic driver
> to reduce the bug surface? maybe the simpler one becomes not viable when
> there are more features in the BPF driver?).

networking folks for long time has this philosophy that
change that fails to apply should cleanly restore the state and keep
things working. I recall few debates from the past where some
people argued strongly that it's impossible or very hard to do
while the other side put the foot down and demanded transactional semantics.
I don't think it has to be such a hard line.
Imo the simpler the better.
For C-based NIC the cost of reset is bad, since netdev goes away,
so I can see an argument toward recovery.
For bpf NIC netdev stays, so simplicity wins. imo

> with the guarantee that the traffic will resume. How would it work with
> this simplified init sequence? Does, for example, the admin's attempt to
> change MTU to an unsupported value cause a full driver reset?

No. The core refuses an MTU above max_mtu and doesn't call the driver.
There is a reset only if the card refuses a smaller one. dev->mtu doesn't
change then, so the driver starts again with the old MTU.

> Would the heavier implementation of the classic driver survive within
> the BPF complexity limits? How many features (hardware offloads,
> different RQ modes, XDP, etc.) from the classic driver can be added to
> the BPF driver before it stops passing the verifier?

The verifier was rewritten twice in the last couple months
Most of the limits are gone, including old dreaded 1M insn complexity limit.
I experimented with 250k lines of BPF C that JITs into ~1Mbyte of x86.
You can write pretty much anything you want with bpf arenas.
