Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041058;
	b=D3OQjfcTFg9NuGY0FddXaHG8KGJGqaN2SVIi6JKpYlIISh7YBocl6AW/q1YOdgXzesZX
	 CFwcRzswSGzIex2gdrzz2m7kf/XN3JZXgIEEIOBX2w8MacsbGoST23Aop7cvIxNbt66aA
	 8qYx01/4OhncvPvlEXoSsq4Yzl34cFd8Oaa/x9mRG2bHf1IUrQxpo6AMkHb1DWVd3fgV5
	 wYdfbrfl64GmIAdMfWy07sp93blHQpGMJRKiGCUboUxEI5wLcDirrsuG4kuzsu0dazdR0
	 zOD27e/ejxHjMiu8IBz/alGpGaVgAlb2euWGPckC8zuSs3cg+7TDcELUaZxLkjqQ+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
	b=lwdiy4DLH4xCkxOGLBh6bnhXNRtQ761/oWjKi/cqdiHlQ9xMaCAPuXCkdtHtKovZHZWs
	 HmkF3FFhpOjU5KhstIZzclQR2KlB4WwUNzrbF0Zbl6QyeC1U6QWi7D/jlecM+DDMdmLDw
	 T45Z0m/q3hmlIV6OVulZGQxUJScf+foYqihieEcnjntOSWEmsH029e5kwlSshqg1gdWA0
	 I/1/UF88RJ0Zj7why8rmCJeI+Ff7uHMk1IRndKqYWXQe96pWV6UjVxVRu30wy83RwQsde
	 o10F4Npmc9xumIKT7aB8YVGqR3WpLZ7VhMRyyaxOFWG6EL7doxeRYTv7aSCczZHiqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXCrZkE1;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4B2606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXCrZkE1
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so666476b3a.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041057; x=1797645857; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=rXCrZkE1ZZWMBmGDc5f1747lwsFPthxY6Q/d7ivm03ANJSYCMlIcPNf6SmfZhQXUgq
         aEbcQWQkoXMUm4bFKdVJpNPj0fACWkH390xCazTCjA+6kXF93VoujqagGhqOM5RUaHZ3
         Fazk2GfV3nk2sApS37h05sY2oRdD216ytJy95nDEC++i8Si2foC1FVTNla7H3+RzA4a8
         x7W9sQeZVTEc6WGNsyhKIYyFLnktvg/M3ZN18kCcVoERHdLFs1Xu6gwvdS33su5cqkB8
         ojQJv4zE6EIILQTfv+3EgTOnUa1WpMO6peH93a0KchKikWmmWImbx1tlHQEPk+k9pFrG
         6zcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041057; x=1797645857;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=xGVy7Nfc1QXyb+476Mi/o4zc7aKAGBGkfX65K3i6ETnp+5xPs/4RVs9QWwgY5z4okZ
         10YFw3975F+G4J6s8QC1IkUKJ065Qdxj+tC8luk5RVovDpgq5+gv5GLIa6HdkRKLXRsd
         g7QxDqn7xyUcoZuvsgXIqpAXcFy/jM670fvldv/qICVuZra4bQzOwmWlVV+AEpwEfkUE
         1JALNqRjF8ioAM/2lLukVNUiO9YViAxAznlm+LiFrdDS/YQQy3AXSOjTRaqnvLq6tMcA
         TtVMtjUuc1T7AZcTeWcgN7O/g4ZmX6phFAm6s5K+4Du3vLSYsv/33tTyonsy/1eKLy+w
         vY/Q==
X-Forwarded-Encrypted: i=1; AL+hErFmKr/T7G/QTWxzc1SWvUDwVDmb1GX3hBXZ1FlPk4/V3BRIt8b62q9lHaCGiH4hBMVGLQ9zQXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKv+Oguehg3/149gmuaFe9UnwJUNyVbKJy3jMNxWZrvOMA1gMg
	D70GzxvsgoGW+JjVW5pBz2j2fCTuIh8/0XTVQQRdwKUN999DIR3WnP57
X-Gm-Gg: AZFdTZflLRxvV480utYH7QBqR4Y5wy9V8BreYIMc/RZ5kBAhHUqFuseubceTiSk9M+H
	T3IqXoDRI1wDBvjqeIYPL9uO7KWvAGj7MSOVVSzAOSWpoecDhlP+k5j0d0cA1igCgkHQq3rnX8N
	TEuZizRfSX0rTQmyK6Ka8h5gYcRVZODebrgfewc7nM56Pj7sysD57FFhfK1ZVqNsnsO/N3dNsR5
	AIMR1lEyQaiT9v1dZ48tzevF16vLCoX8DLxWjAFXLbDhBmd5xMDYdKXdtd1lP0sGkxNNFTaBZtw
	jCGYSz7J0unviwzqSmGP+7Sc/MV1QzLRjTscwIQGg/5Iv9HK3hiRL5vxBnR80uP+t5jAAwpVYcC
	VOY1MFQOtCkc2Ly3kZYgwFoacMPBWW5FE2/L2edxSOhisTiWaZXtkiLcxOA1lMJqbjuYlJ8DGp4
	BnSUx/cydwTpAdCoK2u+f8RdPETLgTbjzq3EnyTsJ51i76uRSetJf++xa4xwSzbRd9X8eW5wXqD
	ai9yRUeBOkzkaO0RwlEWYQ6zUAOI/BZj6RmcPAOM8Sobag8krtjKkwSQooGa3dGTN9+WM72QkwW
	8OI5z3Wx8Dorfxb7fxiCBRa0TcXHn7oEcWiMJqp6fSefDmHJtrYv3UX0ROkcsS5E22f0mSlOI7g
	B/gXnBONAudaQimERT7RfW05fh2Ks4AKna6gBPv8Y1mUj2BRD+QicEx0=
X-Received: by 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr366404a91.24.1797041057132;
        Fri, 11 Dec 2026 18:04:17 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm5992628a91.14.2026.12.11.18.04.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:04:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:04:16 +0000
Message-Id: <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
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

On Fri, Dec 11, 2026 at 03:52 PM Andrew Lunn <andrew@lunn.ch> wrote:
> Do NICs actually crash the kernel or corrupt its memory? You say there
> have been a large number of fixes to drivers, but how many of them are
> memory issues? Driver writers tend to get that right, because it
> generally works, or it fails very quickly in obvious ways. Moving
> frames around is the boring bit which just works.

I gave couple examples from the last few month in my reply to Stan.
More broad over the last 2 years in drivers/net/ethernet:

  the log mentions                               commits
  ---------------------------------------------  -------
  use after free, out of bounds, double free        ~185
  NULL pointer or another oops                      ~190
  lockup or deadlock                                 ~45
  all fixes                                         2136


> I expect the majority of bugs are in the rest of the code, the bits
> not actually dealing with frames. How do you plan to handle that in
> BPF?

It's not about frames. The bugs can be anywhere within the driver
and they're all contained, since the whole driver is bpf,
not just xmit/poll().
probe(), open(), configure() and service() are there too.
They talk to the firmware and set up the queues, steering, etc. 
A NULL pointer there restarts the driver.

> How do you plan to control the medium? Are you going to add a BPF
> binding to phylink?

Not in this series. igb and mlx5_core don't use phylink.
mlx5: the firmware owns the port. service() reads PTYS and calls
bpf_nic_set_link(nic, up, speed).

bpf_nic struct-ops can be extended for a card with an external PHY.
It just wasn't necessary so far.
I suspect phylink, phylib and sfp will stay in C.
bpf_nic will interface to them.

> Driver writers always get flow control wrong. The bugs don't cause
> crashes, the hardware just does not work as expected, the wrong
> packets get dropped on overflow conditions. How will BPF help with
> that?

If you're talking about fw bugs, then bpf_nic doesn't help, of course,
but iommu requirement makes things better, since broken fw
won't be dma-ing across the kernel memory. That's of course
not bpf_nic specific. It's a combination of tools/mechanisms
that bpf_nic adopts to make the whole thing safer.

> How do you plan to interface to ethtool?

The ethtool_ops will be added into bpf_nic, so from kernel
and user space side there won't be any difference.
I have a working prototype, but I wanted to initial series
to be minimal.
