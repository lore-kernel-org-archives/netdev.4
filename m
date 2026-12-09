Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804065;
	b=OFWVllWMl7vkDyp2tB43waG/ViLsDl/ndlo0K3LIwHLHNhpwnF+YC4CjgdQY7oUHuMfE
	 m7VHo1n5p0ljzMA1m9tgWydlJRY3+YRQPxafOxdTa9S97bfG5Eu/xxK9jq5YtcVJoG9Kp
	 i0OCza3ha70Sn3Gi6FjI2iCi1S4tO6UZhMttNsvnPTWGeAaHvo5gsunPUMPux5sGW4JQ2
	 qtJp0+0qF5Y5Sx3p/fLbPJJDP5rJySP6Cm9vYJ5X6V6nLTe0QkdgedJsFUV+YKRYwO9N5
	 t8IStDWesyPAv+7ViiByjY7+0HRsCCUImfvbvUwrg9M9kv5JnThl7F9GxM+lRPUsv1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
	b=YGyWFdzstapZ8/LiJIa3Zyf020YfFBchI3HLiLJkllQpYuDcp2AqyinsG2bHL7jPs+Df
	 +vWfAyuFVL6TgcyI5r0DuAzE2xIZITTErWvl7smDnUrEVkDUBHHjcuCacrPn7StfU3h6D
	 Dha4S37zwX1PQYJrMTOU6hfnJQht+VoK1JFze+bmRQs6kS5hyG5yK/hjnKTJ7X5DrcBrb
	 2okpkJ4XVeJTeDDpuhMsbNR7jnuOFXoc+LWJthh+yE4c/pywrHToGuv6GLfr84V2YO/9X
	 Zv9cGFTP45oUutdNkau74DK1wK4lTGIWq6RGdyp7nB2/SIpXVAUpedXxiCVCR2ui0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEfGZv4h;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7E2606A338
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB7E2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEfGZv4h
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5272b99fabso75907966b.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804063; x=1797408863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
        b=fEfGZv4hhK+k5wrpWKRqX5qWUk5lC3wkDxDALXQyUmKjimFcSFJwg2RaHnLdvo5SJw
         AAaYXOUJBPSKBv5tigRgHtjCeFXanCV1+Fus2aTH9xpi8qKtltGSXMu1cH/xr8Pa5oSf
         fP9NSbqnxM6bNgjoPjuCbBYG2Wy5pYxkK+/6YD27670aVcV4F+icmwP2zzA+wW3IKQw0
         3ZSSsY6/VpKzvZ683TQv0n9pGqMG7D3mbslViOmOLIeVYs1JbB3yLDSD2/qL+KHBnFxv
         2eUyxE2o4uPHLAyVkDJrHZ/gSuxQRu8hw8c3nEiOKzBJctCXN8+3t3FIz7l/WZztb9PH
         RseA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804063; x=1797408863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
        b=Ut7i4u4Cou+C/CYEZSh6ykyWXuudAouk4ywID7/RuxmeD+Y7SH2VzKye2AJy/o1V52
         X37udlhOq1IsEFgQsFrKWalPdUkTK/pdWLkJELsv3ugF7DdKCEMSUVmAGw416mocs197
         qnEuHTCI6EyKVS6Z25uQSL2q5gqMKgNdEm/M0ad7WUvF4hBpNACRmFwXseObD+BRnrz4
         hkiExQYMAixFO+lr1EV34WFaNWbUSHMOexF8Xz3HlzDR/MfWRzzRcLl/1FdZjxiUrqrY
         woWAemff+5VemHseTFaPyTJU185wZ1pytHZSSewdK/VE3zl4iVxpfGkSQ7voaVdHsAvL
         7rQQ==
X-Gm-Message-State: APuU4Z/ocoLFiG37mDcEHyJTJApTkfdbvlMrZ6kUzdR+WDBeyli9rKIc
	Hv8+I6mfgW2KbmwMEzjI+C15P8PKSuteRykTbkPh9BRwyez6Li6PKE4K
X-Gm-Gg: AZFdTZfvnnC8QbqdPxXSZqeHByVp6nE0twVuhvlmBBH+G2e0Fhuqo8ivZa/D3pyvxsN
	0xSfZJnfMhaqVqeubrz9jqVGWy7gkJ/KEBlZtKtx2TWnGLzz6pMTsrxYZLArlolw6nX4I4AtNeG
	HAUjd7vZENv5j7NbSE5+DCjcM817FJhO/bBAChOcWF3nZXbc1uX7gCZMWNHxPPEgY9URyVM86it
	ruKjt9hxmJkAuYyigFLuUGggRzok3MEvlqmatWyfJ7MKeUBPJ0RNsnYOCLj3pPExTczSIJDcYy1
	cpDofG+RqLPvHopiRUtfmCAAmU/SqDJ7ui/ixWgyNnCBXU3SfCDBcTrkJ1ujI8npaN02csGacKE
	ZrWlsXvMWrqEGp/pOEub85N0rsbTNWBAolgXU79VhuaRrRjrx4Rio+Jluj43Ut8zCoQUxLxjDzJ
	HEYhfK0DwvZCY4aKiQC5OVyBnv/YvUe4oRBcCqEBiNTSm3ND3LuZ5Mbe9TvwxMrwA/KwYd8Frhq
	V5vBGY+8NU7zGCyQO52AHhjZ2w9fRHM3GDl6qUlS1TMgzKq/9sMkzZvJYLpPI0s7aEK2I+q+EcH
	Wv5dytEbVbzVlmRWbV3zqHyhww==
X-Received: by 2002:a17:906:c354:b0:c55:8a17:785 with SMTP id a640c23a62f3a-c55961b1b22mr105986466b.32.1796804063156;
        Wed, 09 Dec 2026 00:14:23 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c1048dsm58099566b.46.2026.12.09.00.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:14:22 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 09:14:10 +0100
Message-ID: <20261209081420.26328-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-5-wafgo01@gmail.com> <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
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

On 12/7/26 14:36, Florian Fainelli wrote:
> I think you can use a few more checks here:
>
> SGMII_STATUS (page 0xe6, offset 0x40) has PLL_LOCK, SPD_2P5G and
> LNK_STAT, but the patch never checks them.

Good idea. In v2 I will poll PLL_LOCK after the PLL sequencer start and
print a warning if it does not lock, or if SPD_2P5G or LNK_STAT is not
set. I don't have the 53134 datasheet, can you tell me the bit positions
of these three bits?

> 0x14 would be port 4's MII registers

Yes. The 53134 has internal PHYs only on ports 0-3, and the vendor driver
(sf2_platform.h, "sequence provided by 53134 AE") programs the IMP
SerDes through this page. The writes do reach the SerDes: without them
there is no traffic after a switch reset. In v2 I will use
B53_PORT_MII_PAGE(4) with a short comment, and the existing defines from
b53_serdes.h (B53_SERDES_BLKADDR, B53_SERDES_MII_REG(),
SERDES_DIGITAL_BLK, FIBER_MODE_1000X ...) instead of magic values, as
Sashiko suggested.

> The datasheet calls this DETECT2P5_CTRL, a 32-bit register, bits 7:0
> DETECT2P5_CTRL_VALUE. There is no "SGMII IMP enable" bit. The patch does
> an 8-bit write of 1, so the macro names are misleading.

OK, I will name it DETECT2P5_CTRL and do a 32-bit read-modify-write of
bits 7:0. The vendor driver writes 1 there without a comment. Do you
know what the value 1 means?

Thanks,
Wadim
