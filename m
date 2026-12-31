Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709714;
	b=FI68bF+819jwE/m29EEPlIlTh7WMYI0Jmc8ublryhkEpXS6R4HeyawM8SZNDnfrvikRb
	 E7uN3VpQwYJYjjaWHSCdEshbJ8chCc4FF2VixXYsS0uoBP26BqP4RqnBNtLFkTgzBsu5D
	 AikBcve63SI5jJ46J3S+SvioyxvHpmZ2dG/IQpAgm2p3ygFoPjm45e+1CxqP/5Fqy0XvK
	 UY/CNZRKqJnHaDyGKIJKgwSqEKA/pg3Jd+vt5FaZD8pz8DxkAJrQkFn/3VTpru/fGw0ui
	 XTx/HFy1om7Oxp+04wIhjCzsPPQQJ9t+9e5dWsWvySAgawrbu7PEhyG7zr04H0s4V0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tp/7HWEf43d+zpqybrW0JgF94oDyMGqicsbg4deiWI=;
	b=bxDXLDitqoWOKp1J91+al0Zies0vmM7QQU9VroBiVVzInA8xfHEfPsmA+6WROWoH83R+
	 dWuPwdiCFcbLXvyKP+ISVxHMDmcGwHPU+O8cxjB3dNwGAABoio6L9nwCsiYED5c5tETX6
	 Q6jjbtGpFvP6P/37cagUBBerrTRwWpZfiz+I5tETTfQHxYFPP1kjBhjGHXLp0luiSvv9K
	 sOQFQBFtj0hzwRw7Pd1DflL+ChUgMd/cQzCNWlUj1obHprNMHCqQ7+FUXVtzVjFXha+IV
	 Mksmaz3k8DQJ7cv3T6cs1ltVn/pII6k9xFDdVSSiO14A+khEqGaLT8kArxMiVi3+GNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjWUZWkV;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529E9606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 529E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjWUZWkV
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so13884213eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709713; x=1799314513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tp/7HWEf43d+zpqybrW0JgF94oDyMGqicsbg4deiWI=;
        b=JjWUZWkV1U3ZAlttl8LldthE/UbFRmK1gCfEpNaZXJp8Q2Y1x0gQfpUbVchxwNKPQW
         4IdaLsjohQoVsT87G5wWzZwEgjj+jNywbI0sckoj3qnx0h5uhBtAgmX5MU++O2gxplX1
         0Aldzus4OChtLR4w9ZvU+0xmQrCGNzfHEEh50I1nsAhfkGQfHaX+eisYDc60QaJM/Ucm
         kVJtsA8IzRyyicFzGUz0ywKQr2qEfDDxXjSltP9iwUw4jRPM1p+wMvfu7/B1GxgzAVVK
         kbEP7R0bO3AIVjfEGUFze+X6v7b8iKXvza+GQj6bUhNFYYxcAm+FNwAPwwCacABobHp7
         +A8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709713; x=1799314513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tp/7HWEf43d+zpqybrW0JgF94oDyMGqicsbg4deiWI=;
        b=f5LtCT2mWRSBu8F1D9+2HEpCM5H4c1Vnc0t6MnHVkRbnL8T//q6UKZImIx2KKoEnS+
         2m/xtJYkeRTtveRN5cCC0TNWyEV36gQTW6NeLK0y784vi+m2IvT5W91RzOWOru/7E7wG
         1rdeDiILAhhiMC1hi4NCHXlrIUCwzj+MNHs+ltesDU3v8RXN/6V6ZqJ90etaDcIbbQ0Z
         yaUyBHN2lVTNh1t7SNY8k/fgEKp6VWDDykax4WsAIU3ZCHh2It5zZm4kGFkoOxvlvBmP
         Id8CaDG9A9p2DOeNgDlaJAwVNO76IaMbLmZ9CtFcUwljJNy5hyx0/MwmuHO9qxhADB9y
         0O/Q==
X-Forwarded-Encrypted: i=1; AL+hErFEEADLdzmleoZaHyFw2Xi8u6ZJ2Qo6pxxqWC3wv2otWd8dHjNHK67zSjnKuzctMq6n2ryFl88=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm3TODWNXM1G+zLr2rr0cVACFEu8D+0FEgpHsXPjvnCNAuk3Fs
	mywJECIJyr2jJL7zXw7rterjKdbYEeg62rV7w64Nc8g9TdX5LB7eMZj7
X-Gm-Gg: AZFdTZehn9kgaVy5NKZuMP+foK16q12pKU0Q3jgcNCrZ1UyjWcZSBqdiUNXBeN5cDGM
	ivJQo5E6RRHTAROmeAITlcprRkH5exYSxvuRoKBwwLyEGDqeEZBY1gNBVXZnQAoiC3ExTSBgDgq
	H2lWEGxRDC559mtnb0p8O/9rM0ENZT/DxnIdaKdlvhZM3L1RAH4Fw31q7xZpA8+2Zo4Vtf8J4V/
	5i3Egy6Mco/93HcbT0CEEr770k9ntVhOVrF2LY5EGaKFmnW2Y+RaE7egvpePe8DcQeA5wGrm9SP
	D4W2ORjRgSG9Lxr52z2m81kVC6uB0OsU7gRqZOhR/bsfVxhWsFEWr54w55d9B4nOisG1mfn8K/X
	xjd4BeBqNC8fifuoh3pkn4ZOUZtV/TTep2XG0mHatRXA1a+csq5jtCMIVeUHVM1EspEP/k9NOqi
	Gzsd9dXgIKR4Uz3K8xwd3rpSOnDx1Pxiis4nJ8E9OVPCSH4Mkx1wKIa+4yTLG5U4IThboNrV+sL
	xybumAIuO8tdWBFaiD22A0xy38Unrzs0VWJ32FNydHeianWgmS2GgfafCMHHFzYqwaaDyruR/wS
	DqAfryn/mP68j+xOpFroOw8ab09QfXRnL/lqQe9/RpstbpMjFXYXjYnkCMyvkA4O
X-Received: by 2002:a05:7300:3b1a:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38d7240d562mr9985295eec.3.1798709713376;
        Thu, 31 Dec 2026 01:35:13 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm48225251eec.19.2026.12.31.01.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:13 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: james@jamessawyer.co.uk
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stephen@networkplumber.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
Subject: Re: [PATCH net 2/2] net/sched: cls_flow: fix reading of the VLAN tag
Date: Thu, 31 Dec 2026 09:35:03 +0000
Message-ID: <20261231093503.198131-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk> <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi James,

Tested together with 1/2, on net (32e1a4804), arm64 under QEMU with
KASAN and PROVE_LOCKING, over veth and tun. flow map key vlan-tag,
packets classified as VLAN 2 out of 20 sent per case:

  txvlan on                                        before   after
    accelerated tag, real vlan device (control)        20      20
    tag in payload, protocol 0x8100                     0      20
    tag-shaped bytes, protocol 0x88b5 (control)          0       0
    16-byte frame (too short)                            0       0
    17-byte frame (too short)                            0       0
    18-byte frame (full tag)                             0      20

  txvlan off                                       before   after
    accelerated tag, real vlan device                    0      20
    tag in payload, protocol 0x8100 (control)           20      20
    tag-shaped bytes, protocol 0x88b5                   20       0
    16-byte frame (too short)                           20       0
    17-byte frame (too short)                           20       0
    18-byte frame (full tag, control)                   20      20

  tun, untagged, txvlan on (control)                     0       0
  tun, untagged, txvlan off                             20       0

This is a fuller picture than just the length check: vlan_get_tag()
branches on NETIF_F_HW_VLAN_CTAG_TX, so with txvlan on the base kernel
only ever consults the accelerated tag and ignores payload bytes
entirely (correct for the real-tag row, but it also means a genuine
payload tag is missed, row "tag in payload, protocol 0x8100" above).
With txvlan off, the base kernel reads payload bytes unconditionally,
with no length or protocol check, which is where the real bugs are:
wrong protocol and short frames both wrongly match. tcf_vlan_get_tag()
removes the txvlan branch entirely, so it now checks the accelerated
tag first and falls back to a length- and protocol-checked payload read
regardless of txvlan, fixing both sides. The tun row confirms the same
mechanism applies to devices with no Ethernet header at all.

Not covered: the KMSAN report itself (this machine has no x86/s390 to
run KMSAN on).

Non-blocking: 2/2 needs 1/2's tcf_vlan_get_tag() to compile, and the two
carry different Fixes: tags, so it may be worth telling stable that 2/2
depends on 1/2.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
