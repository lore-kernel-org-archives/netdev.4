Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795949997;
	b=4s3+Fmh9fpL2kycvLiqC39ZGm3lf7QvTql9KMcM1U9WRt1GaM9XKNu9/T2CbN9a4ZpNw
	 P8yDAmKRIvgLDswQu0xlxVUj+W2DMVLvEgXl+BzkEoedVHyafpytSrAfm0TYoq0m7Vhxk
	 jfPBaBWJJsfyKZarF6r7UhqH8DLceb6fbOGm10yyu7GIrvldlIRqOBlvJcErmKJSXB1yN
	 nDwcYMyke20/NVjPhZJJBRo2aD37k1Zfq194tiyFsMv53YvUkjziZ/ms29RB8Jw4FKcUf
	 Zl/rUNRIkRATXqlDGrBq7FId81xdMW3MIm3NDcSB5VbWJvYmb7iB2uf+yQI1nsT6bkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
	b=RiamnV11AnDeZE6h0iihoRTe3VPOSsSNEQWAKqNk/nHx0mytSuylK6FuDaC/G0iJGSG2
	 21bbqZWavpRQHnah5aV7lfmqiPr036esbCUZDorTkwV+PZCBGTjcJO17pDeyPkQOWhXVE
	 EjY+QEkxa1c6XBKDZbpYp2KZmYlEVMEQ+wIZ9TMSWKSsyCxvjjpdO+TDwd+TLSB/QL0po
	 g59jKkp0KXWhOK//aub/jiuzjNSm+jUhKrEZYKHO9Rc1nW/KThZN33P+N3XzUgue0WFgq
	 gWlCWZ8jkR36KP3WMMFjea8gSq+BJt/Hn7TftasnRR5bZoE79Mqfii2K+vUth37HHBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F30E606A32A
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 10:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F30E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3865125e87.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 02:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795949995; cv=none;
        d=google.com; s=arc-20260327;
        b=lYM/gFWir2TlX/VafJGh20ELJF+mXMrT5n+yJXsJhixZiojBceLkcbc21bo/phRC0q
         BIcgc8jQ67+KLRfJaDZGVyT1jL87d+3Rl7+x8c+v3QwgKO5r5rGSIFoQZ/ZDN/mqryTC
         xHTQNBEogjHkx1LJnYkQRvmSVcVziyVO5Ric8EIcYUqB76PvLow1HbkBIfkWGUYyGGNg
         oxvzjoz/j0SZhCX4ht3G1QGDoxZw7Pbkln2WkWoIoq/cHszdFVFX6O7OCMk2DKThsgii
         4IeEzP4gJGhCRoJxulECXERn6/Re9oZ1XXVzJ6J/oTTcW2Q8eWap/h/Dy1EribZ5AwyG
         Rsiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        fh=Rln0wxf+VGExVFlRD7Kllkj8/C7dF/resTOP2WfeBws=;
        b=MXLbP5CUr7zscfSKJfHzmi7U2frOLCzb/ZpbrRsSguK4eOdlnIYux+P3a5bpj/ercw
         n9y/zofe6t5cyl2FDC6FoVRO8frWnsdmvC8b9c7pd8ADcfh2OUo5g+dHDr88Z+f+tJrv
         3fBFPM84/NLSINBvbD6b2IEY/0tEgohDmhjrfAkDZJ6HmjTgDUvPdz0dRA2OozMdT+X4
         ZAy0M+AeFrwkAZN7PBwwMv8POs8u62gwfqNBtwbLmHdu4BHjR/Jo3THl+AnaB/nKfAok
         tDI1C8sObV0reU7Ml+dTTI96oH/2jPIsuyNeMSFttjvcAm80vWDxWK5XTTrxl/SToLiG
         28hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949995; x=1796554795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=ME73REH+EF/cKzC3uvMRRnJfPvRRl79Qxslq/A9dLgMBNr/ZaSTgnndy9ScE2kdbSX
         oY+QQM4bi/SQMbhc/+8TdlBQ/3etP9A0kh8WXD3PiS5wWAl8HKrP1P3mMMX2gDmNsM6g
         NttjhLVJJL8lKF1mkvpOalsrZHPzudmDSVxBBHOZ2M1rwBK1kTryGjLM3jpn6cecbysH
         zdn8qnYy0RqYsgl1Oele2uyBAH6yDFSJVD2Fq7wzqD+M096bu9Dbiio1mZFv9CpwCGr3
         cv4yViN1o9RZRx4ofwRMHDHfNoI/D+PvLnnDlB506Fi/O32nBnqpV09l6I9kqgk7wVU0
         SkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949995; x=1796554795;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=MHDnrzYgoqKR1rHP4YWmNwhrSsJ9XykMZ47jJb/HT1ewG+ITfnxaJvr3ErlxL+XfWr
         QRKb5QacjaHw3lCN2G2q9WTH5gf9FjX8FTPU04Kqmu0IeD7X370qerr8i4Of6h88rQib
         REkCDCNlqpfhngoV3tDAz9yxcLfVopUzePdRBYMSNAIucXUmzIY+pc53ULyJmmT/CNbH
         IRFKtMCM9NWO9vNDHzBE8p8D/swE3YYJ1PNZXHAce7s0w7nWpRPqIrfLi+h1RwkpEJ4J
         wizjwoKsGi/V1gQXRc5DGSqoTKO2uL/+Jn6x+tDLAH9tkjOiFMSOOHhl/gUAK+QzEB2q
         eaTA==
X-Forwarded-Encrypted: i=1; AL+hErET/ahuxgLfQFNyCUCXwS3kVf2xHVcxmfQxQV+3t2tukC+SwCHZOilmNT2yjRhMYZf4mHGqCJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1LuwX4NhEykTHVdVeiOGPe0W9ywntyD6uWa4kDMW0tY8w1NVK
	JwmmykiViBJBrH0+Lop7lMWmXcJY9IM2zaqamdGBfA/6cap0qrmBKtCItCkkejNIHQ14mwJvkJ1
	DOxdyyk+ESfbRQdf7AOHN1alx8d2uxvs=
X-Gm-Gg: AZFdTZe9sjHNd02wxZ7/AzfkyDl16TwznwORJlDQ+jhAAOAGb8IDxi8D6SI4aGk05+e
	0ym9lE9W4akDOGv1nveubQjcx8qQNnT3gwVzR55/fLYBxYKiGzhMM1ngLacgvAbeFHDlHJzLeUc
	TxgA0mBBLY3FabWKTNPHqh3cWpDNB0IP8HT4M6TY50LZHkiZK38Wt6o7bJf6G3cB61cYRo5XEQs
	ReuilHlod9+Phqk96AM5K2WxqCPeT72kS33fINSYQWA3PZOPBRa9iWZa5X61svQgsUCP0KKeO6X
	bWipOnSV2ZSx2dM823wNWQfp+10c1e0XIJqi4LG9SQTGE+1TgYJxInvm0KZGu5vThruqJRRjsA6
	/jzNvwFs0GaiCLxd1boACcvo3O9NjxWY0j20=
X-Received: by 2002:a05:6512:31c3:b0:5c1:465b:ebe3 with SMTP id
 2adb3069b0e04-5c1bc7be4b6mr9631224e87.13.1795949995044; Sun, 29 Nov 2026
 02:59:55 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 29 Nov 2026 10:59:54 +0000
In-Reply-To: <179591300298.3135.15100657932490371907@kernel.org>
References: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com> <179591300298.3135.15100657932490371907@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 29 Nov 2026 10:59:54 +0000
X-Gm-Features: Aa3M54oG2RKMvsnxEIuRNIWKlz17bZ5cGKx8ClcvlIF9t_Z9wy2WwQJAi41dG_Q
Message-ID: <CAPcTEm9e9fB+zR7YLMRk9JuAJU5aSzgq36Mpycu0D=Jx_TVBhw@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: add IPA v4.1 register definitions
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, elder@kernel.org, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:43:22AM +0000, netdev-bot+sashiko@kernel.org wro=
te:
> - [Medium] The new IPA v4.1 table in drivers/net/ipa/reg/ipa_reg-v4.1.c
>   (line 182) puts IDLE_INDICATION_CFG at 0x00000220.
> - [Low] In drivers/net/ipa/reg/ipa_reg-v4.1.c, reg_ipa_tx_cfg_fmask
>   (lines 156-157) defines SSPND_PA_NO_START_STATE =3D BIT(18) and=E2=80=
=A6

Note that this review ran against v1, which was already superseded by v2:
https://lore.kernel.org/r/20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail=
.com

1. IDLE_INDICATION_CFG at 0x00000220 is intentional and matches the IPA v4.=
1
   hardware. In Qualcomm's downstream ipahal_reg.c, [IPA_HW_v3_5] defines
   IPA_IDLE_INDICATION_CFG at 0x00000220, which IPA_HW_v4_0 and IPA_HW_v4_1
   inherit unchanged; the register only moved to 0x00000240 starting in
   [IPA_HW_v4_2] (matching the historical version >=3D IPA_VERSION_4_2 chec=
k in
   upstream ipa_reg.h before the per-version register table split).

2. The remaining points from the v1 review on patches 2/3 and 3/3 (dropping
   the v4.2+ SSPND_PA_NO_* fields in reg_ipa_tx_cfg_fmask, matching
   AP_COMMAND_TX tre_count =3D 256 to event_count, dropping unused modem-ow=
ned
   endpoints, using symbolic resource enums and BIT(BCR_*) flags, and
   cleaning up the header/comments) are already addressed in v2.

Best regards,
Robert
