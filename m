Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615332;
	b=x38t97IsaPbv52EBzlGqK95J4NnBZ+PTnqLAePpjfMuriXfIm+lcz8fN5wy8azFy+FFn
	 oA7UN36QmrCykQngBjFKApuBXNbXa3ANq1BURjfcYy+bHPIIsnqjBDQgfbZOIAabiRHop
	 klTddH5KRGmKQlc+Pi2RLaBgDsae4kR4Y0tkeyjrQKEQkfggUT4nmpYGSqiny0BF+WdAb
	 m9ptmclTwzm8eiFSrx09hPnGpiOzxusMhE8X1HwsnT3FDlgKYaHfrT/EhNF9li8cpTy5l
	 hVSvbJ2URin5Vx2+YBA9+dD3KgB3M8t9+JinSK7FQIbFWFSXsHpIaGUmou4hFeuKjHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=SeR7cAVFEU+mE2sh+a7rC/+gpbvA1CbCjUF4B9asV78=;
	b=UGYTxm6n1S3tjiW/lY9jbJGot5uexsLZnApNrBFnzfeTJ4CCtDxaFdDKoPOYnuQNiWQc
	 UffwwJAIp3nCom9E79SN67nWYSm1KOMoh2b1uF6hQJLWKoKwOCYg0ewN81QCmNO8tFQcp
	 DcBMQR1YK+eM5fSlhxvSb2XUYKbCtHdodPPQrysMJ+pSpPieUTRwOPwSTqCqvxhSp+UhB
	 XjithkHUfWihJAZg34XY7o3XllrwpeyAXSCSAGz3qEopEP07K87/J82B1f3CHAR/cTVfr
	 6UrzFm/zeSzG8t3vR40x3toUGt/eR5DL1ppuDWIF0/p4WVVpJfbdd4kkLbJTaNArljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WMXU7/Nm";
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98174606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98174606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WMXU7/Nm
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso57783756d6.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796615331; x=1797220131; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeR7cAVFEU+mE2sh+a7rC/+gpbvA1CbCjUF4B9asV78=;
        b=WMXU7/NmWB75Ejc7/JQeclsIWBDzgtrd80T63vwd0uktFejs3vF30FGEG7D4/SHaxt
         FB3hib1jh2W8V1mpNdMWQZD5fY+AJXodG/e0MGHExy/cZTHbnGAM8VBKAEVI/6ZgsJ1d
         aqrWeZrD5uaPGlAmWSiGqJeYwrPngP3eC/Y6mOSrqSbBLMFJXALezo/vi1pn8/21Az9e
         YFjnRdhnazv5MAOpnDjzXfXTND9MO3xKdLhPpQzm/DO0TqK6hOM76N38bSBAYQI71cUM
         BEbumwBvWhjPuzuLTUdIsNFea7eu+KsBS8tsaaK2qHeWpisUP8POFVaNakDP5Jddlliy
         y+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615331; x=1797220131;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SeR7cAVFEU+mE2sh+a7rC/+gpbvA1CbCjUF4B9asV78=;
        b=FA8daxYSDlrP52Q9xvek/k+T8bhhsvdCLh0j2LXvnZidOpml318gIXZmvMaY2aPNRj
         wDN9/bHK7FlZvgp39ofgr1qpKMJ8c6vK8YjfMJcgXH10ARa2zqbN8aQW6w+5zAWfRBrV
         KOxZ7Epk8zp8RHKmMVD0eWTYrYoIOUBLuTu1wJocsrnWy3jPqgZZG0LkylB0CY2RFG6m
         RMXI5HWhUbFLAza3rJSYS7jkbXLInJVzkXyxomU0n71j+4Y9GnyS9NB25J/3nCxcwsEG
         8BlkFH4eF1NQHbZuzMArp6xMpn/FVRUpRJIZ3AeEvjGT0Lc1dOkoIW1V4kxXI9rnXMZg
         PM+w==
X-Gm-Message-State: AB4q+uH/DUesACkb2Hy0UetmQGCKVSq1mxm4ITOEEqxjpcQJlRaBz9x4
	uITGBhVlLWMrubUaYncXpB3feUhoEY/VS1Xw3ovqzAsuYoG1vnM49u/+DhPrHQ+9dU1TXuAIvBI
	4clPCvk4adA==
X-Received: from qvblg22.prod.google.com ([2002:a05:6214:5496:b0:921:2999:723d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:1d09:b0:921:da51:8a7b
 with SMTP id 6a1803df08f44-921e244fca6mr145354216d6.17.1796615330428; Sun, 06
 Dec 2026 19:48:50 -0800 (PST)
Date: Sun, 06 Dec 2026 22:48:49 -0500
In-Reply-To: <CAODTFJS7tA6YM-Kz1hnT-KJzUp5JGSgXZsApM2emATFPzE9WRw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129134257.2722047-1-montrealtango@gmail.com>
 <179604633086.3146.5693012654455711524@kernel.org> <CAODTFJS7tA6YM-Kz1hnT-KJzUp5JGSgXZsApM2emATFPzE9WRw@mail.gmail.com>
Message-ID: <willemb.25e7fa69a35a@google.com>
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
From: willemb@google.com
To: Vlad Banea <montrealtango@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Vlad Banea wrote:
> > - [Medium] The fix may not close the TX stall it targets.

> You're right that the read is not guaranteed by PCIe ordering alone, and
> I cheecked: with the burst test that shows the stall (19 TX timeouts
> in 31 bursts without the fix):

>    register read (IMR_CLEAR, ISR_VEC_MAP_REG or ChipCmd): 0 in 217 bursts
>    udelay(5) instead of the read:                         1 in 155 bursts

> So the effect is probably timing, and the read has not failed in testing,
> but the numbers do not actually prove that it orders the write-back.

> A fallback that keeps NAPI polling while the descriptor looks owned does
> not work well: at line rate the second look finds a descriptor still in
> flight in most TX polls, so it would busy-poll under load.

> The robust fix is to stop relying on the write-back. The RTL8125 has a
> "TX no-close" mode (TxConfig bit 6) in which the chip reports completion
> through a hardware pointer register (HW_CLO_PTR0, 0x2802) and the driver
> never checks DescOwn. An experimental patch for the RTL8125B gave 0 TX
> timeouts in 93 bursts and passes my other tests. Since vector-map mode is
> only enabled on the RTL8125B by my RSS series, I would propose no-close
> for net-next together with it, and keep this patch as the minimal fix
> for net.

> Javen, does the RTL8127A support the same mode in vector-map operation,
> and would Realtek prefer it there too? I have no RTL8127A to test.

> Vlad

The reply concurs that a single ISR_VEC_MAP_REG read does not guarantee
TX descriptor write-back ordering under PCIe (0/217 vs 1/155 with
udelay(5) does not distinguish ordering from timing, nor does it separate
the un-flushed posted ISR_VEC_MAP_REG clear in rtl8169_interrupt_msix()).

Because rtl8169_interrupt_msix() clears the ISR bit up front and
rtl8169_poll_msix_tx() re-arms without fallback if the second read still
sees DescOwn, the stall remains open if a write-back is issued later.

The commit message and comment still claim the read guarantees
visibility, and recheck triggers on any in-flight descriptor rather than
only dirty_tx == tp->dirty_tx (and is untested on RTL8127A, the only
upstream user of vector-map mode). Please confirm the hardware contract
with Realtek (whether TX no-close mode or a flush after
rtl8169_clear_hw_isr() is the proper fix), fold the sinfo
testing/discovery details into the commit message, and send v3.

pw-bot: cr
