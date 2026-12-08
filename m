Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697579;
	b=mG530SQoCSqWFPxxfPMAHH0AYOiF6rp/TqPWlstu7sA/V9jvsUcQviK1L70k6g0oqrwB
	 P77C4nNkjinUy3e+/6ngD0JjomYyTsXMdgRRKt/pgBQNvmFV5zC5692wdU53w1EFDr6Ax
	 ZhzETrvvgWHzlvDfbKRhEtzugG+DqzHAehqtrjTXSi3q0WwH015N91y0HzAQKclIemaz9
	 eyZ+4Q68IGEkzh8+Q7qjYtYiMws2BwINJI9M+K9ms84EAGMkSjIXANgoyCDF09mDQrARr
	 ORnV4baHoxre5uuHAztIEkSXBpVMtEHkXSbR8PA/eONA+aJ0BBLwbOkn7+vImHz24LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
	b=26/SKxO/i6DAbGUjx5hns0tKCuNoOapP/oLM6s4rSghRa+GIFhcuFj686RmCztdgWqYu
	 2+Vei0ih4lH4S9bfH0Gd4b56cGm0yjPJAKP6gKhSe/jgRbD3KM7W4UgkcB5B44jtRLxvl
	 2obHWg7qGYsEJt5mUvho+Xhx/hAhO54hwJzkvjKQ9ogMqga5s/IGJlidjsov6DFUAXYVM
	 uKEO1cDxsLYgQRntrizkV/+6cL+NsaKnkBOT7dv7dgmvDkXshzyy4zmMFKZHJsM4lwNV/
	 nIWN5QK2blqhAR3vdox4aqt8uL6M4BvERD+gi3+zz1/dcVOFxH0H3lCqIPT9Qx7otbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgQRU1dy;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB16606A339
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB16606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgQRU1dy
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso30011895ad.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697578; x=1797302378; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=EgQRU1dyXmgD0z4398LTRoO0i0HJT14gsrNqfZGDZTpuRZ41bCGbGnJbByNb+KfkvB
         F8zOKllQvsUNxRRYz86ye8R3ePHbY7GoaoL+Dgo/QnRQgnc8oCrM7S0utG24p3dvFnAz
         zb3Vi4nSRhYtU1ic0r9chgPRCYSLC+iK9n/FOsuUonfqwT6rVjB2/26ndMX3V9DyxJwA
         XSjdBR37pW3mTNt0YDmA7evElGV2SuVDHMSNeufKsuoKjU/+7KBz/3Ndve1w+vPw1g6e
         bU8q1R9VlvcX7h3nNZK2AcQxncu88M25ep8/UiN8ZSlMGjyKyoQxAu1TnEkZ498Oj7KW
         TOiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697578; x=1797302378;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=GbfNdXzFubOkZPgOaOA9836dTNY30likETl3UKNFEGNVkTzQ9o186L1m8ydYhHKauN
         T6fOZsXLaTptCS/dYsGiL/FIxtfTkPAhdM4yYBfWl672NZLivJHh7vPU2d9pKX+SoFOZ
         PkSclFFf+wOurUeEB4DDdTe3QdXZ4IEH2BMvDe/9DFzlUsvSlImH9g6jOfATxEIYeKN6
         NXP3UOWsnd+zyuvuXbCEhXNAb2tgSHwwfkqO4gOZRIZm39qd5UUgm43r2Gm8j4sOvLSp
         SqOP8EqmIqT7ATVsFUgyrIJUHSZ6B1NNY/3aB1AETiiNzMJEO6cnub5GqzzTo19A3P7A
         Gzwg==
X-Forwarded-Encrypted: i=1; AL+hErHfPw1qxotp95tw6OLN5/ZtsykGpwV84IbzfRwrnvknr44d5YQ+tZSByxpRC1sQcJN5F6pDakU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbJ7Jvc7JFEGsYrp/QGu4wjn2RUnEkZULQ7ZA8VPSJJvTG1IBp
	qav8VCUuvjJfmBD6pSs8PK8YouQqTqpJgiae9SrPS8oWhZWviYBTraoFdGSFzQ==
X-Gm-Gg: AZFdTZdhYi2NBdpi4pmZZLCDUK+UMdNBR30reiDs3+yPLqv4NVAHqltGK2WulXAxHtP
	u0wrfJmYBAwkdMQGZSWTrG/3htP5AjCJMQ0B9yOSrv8wXPNwk+e9qbt4/j57XvWFI29BGH9lHxW
	41/27EHlRB6BSk40OqmZo+kyBEjUHRgTjWfw8fbfhASrZ0QClf0MW7XPxT3WHZVW0EKFvblD1cb
	UEl4LM9bC8Wo9ugoN7wkNSrTpF8HRqne1HALAw+Sz1+LfDRvvg9BUquMMrzB2P1ca8wU1W7D56a
	s/pOIRr96PtqpEZxZrFjZN/COgXPYXZTeU7ru24rtz4BX9f9lOCb1qhYnxYrMZtzt1F5TLo7Mcj
	nekxucI4/RPCDNvEBFqHx1aJYkHiVRTa5I1k5L/kTFUc/2OrBX2Bfmh61w6KWs50qmsDG5FSFtc
	97eIjDss2CeMbj1omX7KknkH/H75O88QznabVymi2hup/Q29GhLsw5Z0g+J2ZLYRvrauWLAtYcv
	fL4xQedlmPORVakey+Yp+HN5eKTGYjdX/DRBQKvCcBbxyrp1VOAmjU17yEg9Vc4WvAJaD6gVqp3
	YR5CPEOuXptZxRX/YZKhicvlQwaXaOI8UaRxxhv53U7JG3rNwtwmm+U+7bbkxLLTCAsaV8R4yuD
	HPBdvFx1BwuiEihiSwIN5ixJ2Ba4w/NRevvE=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr11252156a91.39.1796697577991;
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm1772838a91.3.2026.12.07.18.39.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 02:39:36 +0000
Message-Id: <DNF04W61TCGH.P1DUPLYG91Y9@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Greg KH" <gregkh@linuxfoundation.org>
In-Reply-To: <2026120844-marlin-abroad-828f@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-5-alexei.starovoitov@gmail.com> <2026120844-marlin-abroad-828f@gregkh>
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

On Mon, Dec 07, 2026 at 04:01 PM Greg KH <gregkh@linuxfoundation.org> wrote:
>> Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
>> of devices, and binds through driver_override.
>
> Ugh, really?  We are trying to get rid of driver_override and want to
> taint when that happens.  Please use a real pci device table, that way
> you get all the proper functionality of autoloading and the like.

I cut autoloading out of v1 to minimize the diff.
I didn't realize driver_override is frowned upon.
Will drop and use real pci table.

Say, vmlinux ships with two drivers: mlx5_core and bpf-mlx5.
The question is which driver takes the card.
xe and i915 had the same problem, so I'm thinking to do what xe did:

  bpf_nic.force_probe=0000:01:00.0       this PCI function
  bpf_nic.force_probe=pci:15b3:a2dc      all devices with this ID
  bpf_nic.force_probe=*                  all devices in the table

It can be a comma separated list with kconfig default.
bpf_nic_probe() will be built into vmlinux and gets to probe the device first:
- if bpf_nic.force_probe -> load bpf_prog
- else -> ENODEV, mlx5_core takes the device

By default the list is empty and mlx5_core takes all devices.

> Otherwise you are attempting to do all of that in userspace and that's
> only going to cause problems in the long term (i.e. look at the mess
> that dpdk and virtio does with overrides...)

I don't quite get the dpdk concern. People used it forever and
will keep using it. The only way linux can compete is to be better:
more flexible, faster, etc.

I doubt bpf-nic will eat dpdk's lunch. There will be user space networking
anyway, but it will make it a lot less appealing.
The key advantage of dpdk is NIC in userpsace, so it doesn't crash the kernel.
That's what bpf_nic is aiming at: safe(r) NIC drivers.
They will be built into vmlinux as light skeleton,
so users get them out of the box and enable with bpf_nic.force_probe.

But the bugs will be found and we need to fix them in minutes without
affecting user space (1 second to replace the bpf_nic is imo amazing
result). This bpf_nic_mlx5 user space binary will do BPF_LINK_UPDATE
to replace bpf progs and won't touch PCI.

dpdk folks might be able to do such 'live NIC upgrade' too one day,
but they don't have it today and that's where good-ol-linux takes the edge.

