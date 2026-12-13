Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128097;
	b=F129eyLsmkAoB8R8oL3mc9kiDRMntLiRCDYRl0ickco01a40vaTub6sfPhHjVT/5xzxn
	 Rft3QUgl3TuIY8oc0ULq3jjDM7RGglHoxVeP15IMhAnGrZFHS3onf8c7Sd/gyI1bNximZ
	 abM22oHPkt10tVaEPvT0OpB2913yL9RczCKEuqpm+KWTs7/n/MgqPzM+0lLmVGUyQX7Rf
	 tdmbbRlg78UdWb8CTjwuHMrL7ZJ6YsyvT/4QvM8ZrZ525VPeAieZVZSftD/yRtvQ9SBT9
	 lIw4wNdST9ix+ycN1I9Z2frKbjWJjJeYIcHIn5b9VPBG3YWdlB4DTTp4mCPlmFDXOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=s4bOwRl/s4KPnG22RUvvynrCledqpkPVqhwR64l5cfI=;
	b=G3qeCLkFeQjbm3oxCmXhECQ12R2Rlob3pmn7SEM1zPAsQofGLD627w6ihvlDOVCna2w0
	 rP2FW0XXknmoA1hdOadpI3wm7LPuw/aR551k4UItTNgrOPoNgtfyVNnIC3hSWw8o/RgMf
	 aP0bk6A9dK4nGaTswdySBm4doO8Khx3C2I7PaxqPEGZ0TyEd7jbPjPrrs6VinJwg8ktyc
	 wBccARRjado4r3usypacbLj1pvP0eRzSRJ3HKQ63Qz8J3dq5KgZtK9JXJTIix10Dgr/i+
	 H7BTiZY2BFbNDQ6+8Sr6xxWooHooJlg8NtnN+PbTI9aWJewydV4LmMfctL9ece+1YWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggcuJZZY;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65939606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65939606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggcuJZZY
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so68152a12.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128097; x=1797732897; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4bOwRl/s4KPnG22RUvvynrCledqpkPVqhwR64l5cfI=;
        b=ggcuJZZY4LhKksvxRyXkUu079sTzxJx4wDkUwFojVRiudFtc9ssB2x71h29H1EArmz
         FM8tC8YSyLockT4sOxsuU7+qYWxe5FkknMNYhacHGBZNxrCKqrQdaRfLrfMiGp19roX9
         N7CLf1CN9ZhPUt1KLmH3X7OUAaJ1Dua47mrtJm6ceEJzVN/mabfRCmWUNzItXC6XBkJM
         S/5QC2GATs6nx/EzBuzTRnMbUNz+PUj9+y4jpZsvAy4PDUyB663W6x7W3XEqNDDe4151
         Xr9i5vamZ8EJxN5cO34ydhTtZmkfyZt+ba8d3LUe+vCS+na2BVFn1eqfFSKyeVAUil64
         bKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128097; x=1797732897;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4bOwRl/s4KPnG22RUvvynrCledqpkPVqhwR64l5cfI=;
        b=c+TUzkJwYajmAdUh7QgDhsD8Jcdr63EEliAjcvGmgyEeu+E9LxE3VlS3ceVxUIhaab
         Nz3wg95+NSv7sOgFrzJzynw5h5FprJOou7X7rADqsKAVB9TtED65IU/5g3utCIs8G06y
         JvHLhbqNu9UEF8bEDqU2nMSQgyonAv0MUdRn68QZP4f7reSc6DGbtYJCn2EDSl9Ql3S+
         79VTrKpSMBZSKuQFvFpvgFvwE0W1b0MqXM0Qv1dOIuu4HJirL52TttK/iU4hsbJx8Fm+
         2VOt4kYDTNXf3oQQ33bOaX9Zi/VnLyNuRGbli27C5n2GgjXc5uP+Tc+2/PvGqEE0LFxP
         BqVQ==
X-Forwarded-Encrypted: i=1; AL+hErG5dY++7L/+kry/PQoZoGdxP1nQ5/VdYTvlyMBnWoxVIUIBfXAzzbsYv62Qiu2uLczhpzR3mcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wIrcRTbqJEa7B3ZHfQTX27B3B29BsVbT3cvczA0E/4JtOdmsQ
	TGLV5T6Z+InNcT6Rx50K4Ae0xJolWYwZxvMUT2SuH11p4mmtCZqCJOtc
X-Gm-Gg: AZFdTZcoOf5SKa7ZSym17ilNhqRz5/1F8ZUE7mhPw+2vlsLddH0ljXNtrS8xfSzdu06
	9g1Gi8rNVHmlMPtTGomW59icx1k6CPG+7PiqmrL7msSPuw/Kyq484xxcCe+ZmL86Ujp8a5Uk7l1
	Haan+JtPsvmw4Zso3Quyz4dQNdjRFs5CWnMcIZ6M05ReW38dChAU8t2TVN0XYOl4MELfOBI4A6d
	6DmIGGRrxDSEUZ6SzxoyveUF6nOZLhryUpv3R6aJbJILLIGLa5J/ibCgR8aQL1o3qqI6lP87Z5u
	9quXoWrB279ojjCaBwIsbk+Ff6aSa4kyh0hNXDzuxVWRcir4GTflyzro4H1VscDH5gLSBenBhW2
	R9jD1zPmAJ2zXWyqVjz1UBBpetpvRxwrYkPRUezCfRQE4ovsAiVB3tQ9ZClokrwX0c7S2nFHn0u
	pLK8GGqdyV7zS8x8MjAOfIog+/JiLqei9x6HLVfV8tZR1LSP0wjpcdzY0xO/LWGUDL2GKJmXF0T
	g3KcRXu5tPHyOgtY/WYTqmN/lUWwR83daLV6N36VqT33YGn+rXuOCgUaPTGeRO74VfO047RkJqy
	X4nlC3OH5qRDI8mv3ZNljQtK5lT5JrxA959th7siDFb+t7JwqeazYghT1YGUGOVjNomfouD506s
	n+iYPq7isRbdGfvOALC+KDdxcvlyjDeWqeUI=
X-Received: by 2002:a05:6a20:244a:b0:3fa:2a08:8fb3 with SMTP id adf61e73a8af0-42340b2aademr1841712637.17.1797128096526;
        Sat, 12 Dec 2026 18:14:56 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e8fasm239380a12.1.2026.12.12.18.14.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 18:14:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 02:14:55 +0000
Message-Id: <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch> <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com> <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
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

On Sat, Dec 12, 2026 at 08:36 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Without statistics about the bugs, you cannot say you are addressing
> the problem areas. I also don't have statistics, but i do review a
> number of bug fixes, and my gut tells me, they are not in the packet
> path, but everything else.

ok. I crunched the numbers.
You're correct, that 1/6 bugs in the packet path,
and the largest group is setup and teardown.

The point is that bpf_nic covers that too!

A rough split of the same two years, with lockups counted as crashes:

  area                                 fixes  crashes  in this series
  -----------------------------------  -----  -------  ----------------
  probe, open, close, reset, firmware   ~730     ~145  in bpf_nic
  tc, switchdev, IPsec, SR-IOV          ~490     ~100  not yet
  packet path, XDP                      ~350      ~60  bpf_nic except XDP
  ethtool, statistics, debugfs          ~190      ~40  not yet, prototype ready
  PTP                                   ~170      ~30  no plans
  link, PHY, pause                      ~140      ~10  no plans

Obviously bpf_nic by itself cannot prevent logic bugs.
rust-bpf with Verus might be able to.
As I said earlier I'm going to implement drivers with rust-bpf
keeping bpf_nic shim in C as you see it in this set.
Then Verus is a trivial step on top.
And it will reduce logic bugs a lot.

> I do expect phylink to stay in C, but can you provide a good interface
> to it which reduces the number of bugs in the glue code?

I think so, but I'm not an expert in that area and I would need help.
We'll iterate on the design together. What gives me confidence is that existing
layering is clean.
Long ago when we introduced bpf struct-ops for the first time we did
it for TCP congestion control. Why? Because it had clean layering and
established api. bpf_tcp_cc just plugged in.
sched_ext was much harder to do, since layering wasn't well established
and kernel resisted pluggable schedulers.
Here the NIC driver API is rock solid and was there for 20 years or so.
So bpf_nic wasn't hard to do at all. The struct_ops API is no brainer imo.
What I know about phy fits this model. Adding phy struct-ops should be
straight forward too for a person who understand 80% phylink API and 20% of bpf.

> What about the NIC statistics via ethtool? Are there bugs in that
> code? Can your solution avoid them? And the other ethtool calls.

Ok. I did the digging. Few examples:
mlx5 (9a24799e219b), iavf (fecacfc95f19) and macb (72d96e4e24bb)
crash the kernel while dealing with stats.
The last 2 wrote past the end of the ethtool -S buffer.

Once I add struct_ops for ethtool in bpf_nic the driver won't
be able to crrash.

> No, ksetting_set, set_pauseparam. The MAC driver needs to implement
> these cases. And in general, those MAC which use firmware are more
> likely to get it wrong than those which have Linux driving the
> hardware.

I see where you're going. Right, bpf_nic doesn't catch these bugs.
With firmware, a bpf_nic driver can get them wrong just like C driver.

> Also, most MACs don't actually use firmware to drive the hardware,
> Linux does. You happened to pick two which do, but that is not a
> representative set. Maybe get a LAN78xxx based USB-Ethernet dongle,
> and something using stmmac. That will give you a wider range of

Agree that the set is narrow. The goal is to improve security
of NICs that are facing the internet or facing the untrusted workloads.
bpf_nic may or may nor help security of usb-ethernet things.
I didn't investigate.

