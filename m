Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185829;
	b=drSpPgJEM/Xl30HXJuvJNri0yZm4eIbfTc6iTDubM2khVTj5r9aG8xiiP1FPRfY0LW+C
	 WSTclmxnJI6oSBQ/3DC0U3mqs257TBRTlYaRW4chEhtbeBI9FR4B0Z0TjJfjSXP/QLwas
	 CvdihwPr0x/0vgw8uzOcJlT3YzJgECnv4awK8Z/hDITSMCCadPdUB6nmdQxaxHqgn3zPq
	 2LlIJp4nRkfRCDE2hODQU2g9HY+2up9VGBC3mECpbTfDZZTGkyxafqeDZaS3ZJIJajPCI
	 MHcdSf/Q5YO/2mEtrNkqzfQjmz6F7YRws6mShVqq9+8Z5H8vUGS/TQ8U27MC/7kdBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
	b=ckS52kzcvKQf+Z/cqxYGXdXn7jFQL9s27MyGxyPLblGZDSrRFWrcNHIW5DkIf5/0/fA9
	 DaBsLKz/XLZjBkFYxUy8HVeys+8YkbyBDDd1TEOhM7MS8OL2eESLr+ZoUdbRfvkMfApQv
	 2BSgXy1xOjqC+xhp2TASr3IlHLajAfUJQf+9Cx0+Fg0qdJ0wbi9Xvo8zctYgSCCbHjmyp
	 jJrmUmBH6mwMqegNunWvRXbgkK2aVbysh4nw/vAixO3RqbL1iyNKbwaP3WanmkO8mUNu1
	 MY1L6Hi1HAS8Ltx0DYl4KktfHekB8HoMqUdC2zTz1WyxtjdpDNO9ELYwBMoyrPejfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adx3otA5;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F31606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adx3otA5
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0621eec70so24479805ad.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185828; x=1797790628; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=Adx3otA5wENAW6zRO+4JMk2R5y93qMD689TiD9Xnrdx07LFTZ7MiJvj5S7ew0XEB4I
         xTVDk3MeXLmy0vSZWzWPFi2++t/wnX3FAFV+A2fyva84TlRPdc/EXJg6BetxXsdEvUxt
         1iqFH9OnbiODqQyv3ZdeikEqSTNUrAGJqKtEOEMlbDzFGkTJ4kvREmQR2Bphx+dY6S0j
         KXdvrbW1fcCcc470hi45/AT4J1JY2lgbWOj2Tjblvy8If8AdJh3rRJAm/eNWiJaUDrfr
         OPE0//s+MBe72a1X+8FsKX7l9cOv7qrgprR6oxm8bbTvVY1OdnqG0IoAfEnbpGr7nIN/
         GQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185828; x=1797790628;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=sff3+Z+mNsGxQSrClsF8TIrACowJ+sXJ2HcrFQeAmzou84PuFW0Xb4o5xJ3ndYlBM6
         VssNuyuNtLP6bJ9w1bgqY/HPccRr4qBm85+JvObRhLCPRhQd3GMe5sBmepOneq4FhxKC
         u631ECMtOpqrfdzLVSnwBaBhQljYndjetB+KxswRWYcLPsYDgKbTrr88yPXT5e0qzfcL
         m4LLLDvDTgo1/6fEfNlcfkHfSo7mB21crx1SbeXLDLgkuE15R+JomMV8i22eSPAdAkw3
         dQ6gozopfjCYscCQVoz3+VTpeMcW5iiMxAc2KqfSFEL/dn3rl8+RBoJUODu2vifzc4Mx
         opOQ==
X-Forwarded-Encrypted: i=1; AL+hErH37F90BPkouOGvy/GmgJAlbsAxoXyFR77K7TC3h4RHSZqzEEf92++E4znmeIW2xcktlMqU0bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdBtRNZqfeOZU0FhHUpS/J01qT5V6syG9Zf7RnSV9ZcotoS7Qz
	vhYToRebz3hisTjltbMhzsRejo6elyMfW0V/+cKONDkNFBgnN3IDvVlU
X-Gm-Gg: AZFdTZd8LhEvUSqi7DfzLLiTc2y6iTYRlnQbswQFBBlHu98mFipLg/nwie1BlnhB7gV
	LYCXoPbV/YInwCEjfy0fGi5QnhR5LaIVAlBv79TOIQRuwCvQAV8IdZuIn1irxBtbdI/Vvk7lnlJ
	HybHGhnD4hNv53reUYW1ooqirwj1ZfPHHmgzx9ZW9hPMpR8hRBss3+UwNbBIE+3LM7gL40g3egM
	73LMFPZO47nQesdWCQ6JrYvQx4hHqeyK8xQMJuP3PClmP6PYlIC5W1bAqSTDvVJ+HCj9XUNw/te
	qB/r4DESD5eUbMwc8BOABlvZJLUHlxDQKFYnbgMIY0Th9cyhLvkgGrWNTFU6Upm4RnX7AKGu2dm
	obwaZjnvNhl0KYHoapBmHWwv9qGCSG5Rlne2etZpjOo8Iwmn0d1gM3v140ePpUpsJWNbh8yvt1L
	zRrvgSLgFEieSJYB9VGpNnqVFrzB8fFAyicAlVJnKKVtsT1owLRPxAJE3w0ikXVy+uPv7KNxSq+
	/07somBfHlEP+4qVna3LgoiDxHu9KiGqCFkDNrI3qk3WUpI6Rw5XgyHgEsrpia0Nkcxe5BJ9AQU
	GITiiS0DTBQcKlFMuVY3WrYfY8bYqKRcFN9lKEY5LItXsovZOHOLWHIcBYk5ch9NkxceAfcNlGp
	RU3IE/+9UkUe5N5lZpACSkMjnl8euS6l0rYU=
X-Received: by 2002:a17:90b:1a8a:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b8e029200emr3918671a91.0.1797185828121;
        Sun, 13 Dec 2026 10:17:08 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm1378083a91.4.2026.12.13.10.17.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:17:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:17:07 +0000
Message-Id: <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch> <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com> <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch> <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com> <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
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

On Sun, Dec 13, 2026 at 06:40 AM Andrew Lunn <andrew@lunn.ch> wrote:
> I don't know data centres too well, but i expect those have enterprise
> grade firewalls protecting them, and a BOFH maintaining those
> firewalls.

A firewall doesn't help. Untrusted workloads run behind it, in VMs and
containers on the same host as the driver.
9a24799e219b: any user could crash the host through mlx5.
2156a29aecff: a VF could make octeontx2 write out of bounds on the host.
No firewall sees either one.

> End systems, devices in SOHO, homes etc, are much more at risk, with
> maybe just NAT protecting them, not much more, from whatever is going
> on on the Internet.

That's an argument for bpf_nic. Nothing in it is specific to data centers.
A PCIe NIC behind an IOMMU in a home PC is no different.

> The point is, you need to show the framework is not specific to one
> class of device. A USB-dongle would show that message passing
> transports including I2C, SPI, etc are possible. These are seen in
> automotive networking.

No. The framework is generic. The ops are what every NIC driver does:
probe, open, close, configure, xmit, poll.
Rings, descriptors and buffers are up to the driver.
igb is programmed through registers, mlx5 through messages to the
firmware. Both run on the same ops.

This series has shim for PCI. USB or SPI would be similar shim and kfuncs.
That's just a bit more code, not a differenet design.

XDP landed with one driver, mlx4. stmmac got it almost five years later.
No USB driver has native XDP to this day.

If you think the design is not generic, it's on you to show why.
Which part of it cannot work for which device?

> stmmac is probably the most used ethernet
> driver, since it is used in so many different embedded system, and
> embedded system outnumber data centre devices.

You asked me to look at where the bugs are. In the last two years mlx5
had 47 fixes that mention a memory bug, ice 22, idpf 16. stmmac had 6.

stmmac behind an IOMMU fits the same design. Without an IOMMU a wrong
address in a descriptor corrupts the kernel, whether the driver is in C,
rust or bpf. That's a limit of the hardware.
