Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743336;
	b=o7IRKHzzLsolpNqsNJLFOXR5vsGcF6verDylwBvbsiOT1ZITStdqhLIXZ3+ZUQEIZ3Y7
	 eAgbr5hsM8tsB2HXy4+gmVw4z8DoXEGkz3grJHMli3fdePIV3Y9eEClsxt52CbVWfL7ht
	 N2MqooGZvlXNGhvxLgzfL0P5y9SVaZmP8NnDBPTGrMFwV7ipl35xbYw0Yd+i+HNNJ5RaI
	 vQjycFy0B8DNmnZJ/Dt7cKaz6tGHQvAaI4kBcIbJCeBg65DpCwJdxsYRccbUxNvPswOLE
	 tv7n9DNsLjdmvWgUUqHj2jh4ykFj3BxKKcOrp8oV7i/uVebvtUqbBysRBRorWDHX5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
	b=nhZbsSR9joDjWhyLCJpTUGppPT6OWpjs9Rgi6RqVzEAaRKKQQww7NGbR43QN4Tf5Ha+7
	 ZNY1zPsWRYAj2GPQx4TdClOWnw97/OMCZWkcKcwAiBrbVSWIFBgYn4GYmwjImUj80ydrF
	 YQGqCp17dMP2R5I8f78oln8MiPw++2nYLJeFLt3TMWUFNPVdyiMnG6ohh8gz80RET5v5Y
	 et8UArwB5Q5c7g1X3pZg7qR5/UxU60z9Ng83CxFLbfhrvVS7qoWWN8+kZy/qMvLU4YHoY
	 VvkOhYaEho/7To2dwH/z/cAqnTIkF+0YhOe55eoH7ciRy8MPoAMDTSQnZPzNuWmAyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R1IhBoX;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E12606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E12606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R1IhBoX
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so33973701fa.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743335; x=1798348135; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=0R1IhBoXHVEYNn7Lwoy17S+gzuPGuatZOOM+x8eDpfWtGorSeggq5OpInBGqk5Hgum
         vTK9qCDoEWIgVcFpyBLlvvNr0emEDlP8bR1a/s00Gg5T8V2uNaa0DG85r3T3ofNREPdV
         khp2fj+eBA3bPJXPhUypToa1gV+3l0XmKqwKZ35cC8419VWK+3adHtpVALRjvqLS9Jfn
         kv++7D2l6Foimd6sOmeAEF3GsyxND9rZeg0bY2Ki3pnUrMj7TfZahnc5t38Bwmy/jNZA
         9Jt1JXZTFxi2v0h7FheFVRV0dqNYRk17X5HRnqTAFZ1gpwVpgV/A7/1fLJxQtQwLjG1n
         5ZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743335; x=1798348135;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=Pckz1lecmwbNl9zyOIzizMCNpJFLlRFF6jLlah6Qf5cfyXTENKXCYgyo8h/3EmHKVH
         PjTfTi37AcHBlxtLpvOwYY84EvuSQ/aijpNlNIdf5ZVrEBDxhOdqGKMWSaX0yxXxk2IU
         GK80r4pPKYTPVu14NPFUxl2G+0ypOxvaPO9EpwbG5HYs70Ofl8MDd5JU+lKvK+UBKB+Q
         3c3JX29Hn6BhisPlWoZnJW/2utIsivIStSE1r0MYKztK4wuTcWFB5W4Hp8KvsDLYRDmy
         bEz94C+U03HKZpwgfEobCCJSo0OYKs+nt0EektueNzLTIR1Y1uN0Y6RLd6x3XYDPdILR
         8jBA==
X-Forwarded-Encrypted: i=1; AL+hErHeTDeDkZFyJd5mm990NBYm5VKPIv2ISByDbJcoa1EO4Sct0nfWKYd8aLj37uDRfP1zjL6bmpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfaFui9bb/bWIU6Gp8tlhNar20bk71mtAWurcLW1Akim6VgrmM
	wNveRpCvVQtMbRQ8jy1HaLDOPPXH/i7E6xdtQ1pHdtSZ4SlMIbn965jB
X-Gm-Gg: AZFdTZcRt08blscmL03/XeNBO+LVRKYcKfpz48JvpDYphsIf29lHOL5Ogz3OVHws/mf
	HBFt1W4q8Q+pMpX1IDsQ+nTr6/Wn5r528xH2hBGvV7qCU6pwAAHuYfptuJEqtKSuflkChUUHxCP
	YQZ7+/FefqlpDTTkqLdvcdIiCPmopElODkqojcEt9gy8g34TCeksJRsPaFGLhSf7fj10eHljFQD
	oAcy7et+2cNHbhJb2X6p+HWACI1vCYFPdt6gr6vS+sSTK3d3ccxvZREfaVBWH9Qoe3b3IX5m5rE
	x6sGLrs/hISscwYwGawwdC0ywKzfALgK/OS8cfSShDVgnso2lLtLvjmNzPFl+S5gJft79SB4OqO
	I2EOCgqvDA+Ax0qJGONAK2PEiJraTYKBkssQqI/lsz3WWA+QhytO3m0oe/0Eytz6C16XYhv9bOG
	GOSuJCb6dVrVrR365mUPuD9JZhnVL687e7vgLPikyQx6FGgP6LCQo6cwOKnrJa/0cjOlCTDs6Ra
	WxNpjCTEBbP2ceIuwtXGRrb6qosEDzNLelV6PeBwg+llkJjO6DuNnEw/PNjNirdP0+foaALYkiM
	a8thUf1DDRsyYx49gXJjZd7b6AObt6dIZ4pFnc4RCT7anUYUcCYDhdgY+57LFrpj7/b+x1AWa2u
	r
X-Received: by 2002:a05:6512:31d0:b0:5c5:7880:4a1e with SMTP id 2adb3069b0e04-5c580a305aemr619869e87.35.1797743334465;
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm729088e87.80.2026.12.19.21.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <179744728053.3136.5983795390339355853@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
 <179744728053.3136.5983795390339355853@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.12360085804332987154@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Is the 16us CS_NE_RX_SETTLE_US deadline a guaranteed hardware bound?

I haven't established that. The delay comes from the vendor driver.
The current draft waits at the tail and can process an earlier frame
when the next descriptor is CPU-owned. I still need confirmation of
what orders the DDR writes against descriptor publication. Neither
cache maintenance nor the traffic tests establish that ordering.

I've switched RX mappings and syncs to DMA_BIDIRECTIONAL. Before
returning a buffer I clear the cache-aligned range covering the
header, data and FCS for a valid single-buffer frame. I clear the
whole mapping on errors and for multi-buffer frames. This addresses
old data on reuse, but doesn't prove that DMA has finished.

> Can one unexpected descriptor permanently disable RX on this port?

When the buffer list is valid, the driver can drop an errored frame
and recycle its buffers. If the list or ring links can't be trusted,
I still stop RX on that port. Advancing the consumer in that case
would risk handing back buffers whose ownership I can't establish.
Recovery currently requires rebinding the device. I saw no split
descriptors over 23 ring wraps on Almond+, but that does not rule
out a split on other traffic patterns.

> What happens if the reset provider doesn't implement the .status op?

Probe fails. The drain sequence needs the state of NI, DMA and QM.
The CS7542 global-controls series supplies all seven resets and
implements .status. I've documented that requirement and replaced
the undefined ARCH_CORTINA_ACCESS dependency with ARM || COMPILE_TEST.

On Almond+ the QCA8337 supplies the RGMII delays on its CPU ports.
The MAC must not add them a second time. I've clarified the fixed-link
example to identify which end supplies the delays.

I've also changed TX to linearize and zero-pad short frames to
ETH_ZLEN before DMA mapping, and documented the 64 MiB no-map region
at 0x1c000000 for the supported 512 MiB memory layout.

get_device() alone cannot preserve DMA translations after unbind.
On teardown, if I can't stop DMA or assert reset, I retain the DMA
buffers. I've excluded IOMMU-mapped devices and limited orphaning to
unshared skbs with known socket write destructors. A persistent
failure still requires a reboot.

Thanks,
Fil
