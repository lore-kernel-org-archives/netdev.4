Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517528;
	b=u2kgmKBYog3x1X7eG1r6RlpMA5UxHvSNW0SyqGTcZ4CdtpVp/AFtBrvhLhOo/gOgmtd6
	 sETBf54KjY8s11xMMyUsSL+ke6XoRhzYlGvs0N0McdEdKFG5i7roMyU3btm3dUgRvsPXI
	 qpEbUuuWiGs6jddMPLJ+5/xNTNka9ogJNdnzT3o5M/60UuLQ2D8xyEJbH933ZBuqDvwL/
	 BCNjEp02B/myQDPUhl9N5cEQztj2j2U/J4TR52lNdZp93DxTaUh1qeDWGut22lV0DzhJm
	 WSuARgDGfLIRrGaKnjqZXPRG6DZ0O3JbvvThlbAHYU2W0bXFtw7s9yJHGkngC0DInjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
	b=Ch9cCoB6L9p82Mv8gRHv35Sc+QKw2mErbbsy6fbnvLK8X7V+xzzhdwT0xCVfpjBtGQfZ
	 rwGHv6sHZiPBjcVNOlk3E3LgTmIqiZZwmV2+aUkhpZ+65gtUKAvGsEZI8LWBRXErGmtuV
	 Z6ptwi4SXTUxZnLDppSW0P3qMYplhL434Qjhw2P5CM17NFiZEuOv9Eg5XwMLCaxwuzPfF
	 Zga+UxirKF86V+sbJUHRq3XRm1jy0qHtxrDQo5Ft0L+TtEm3EY4WR2evjwSB5qZJOYdvJ
	 mNVM4XCtcEpGL3SRpRR0HmmU17Sgv2hbM+ROMFXS7J6mEjYZkl0T8VhhBVQ6emTQ+xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhAC9fwZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D36606A333
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D36606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhAC9fwZ
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923e8083cc7so6098546d6.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517527; cv=none;
        d=google.com; s=arc-20260327;
        b=fHZjrR6Ys5pl8sZzB+etRfgv+vrdLYIfv08ZUkh2rE5KUMRe7lm8HJRy9vin/7/Lk5
         jNlQBAk8fJovlHpB94n7uzDhiBp707o9Y29M6/boXq8aGCNi2LrhWG+Oyr8LtTNlAgU3
         ZBohHulzbGKfUAU9nkgQ//mvhezUjqptfqsCtbxK1IDYId6I03qeJTnkUQ60Kyi/udXq
         nXnriWDS4ShDwWRZ7AM7VsLb018YxfTFROsOwxZql0FHp8wY0O8b2lzDgJW1WWdlHTPk
         34FubgiC+pXJWXbVXADnElx0EUw3LlAKkBe2/9siT8A0yaqYiOCBBJk3tbJ8sI+klWfc
         dXHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
        fh=hTsKILVZ/bIngemdMH3+FYxZnWlNGMhcU3/iblonI44=;
        b=oRoPfhSdGo2XZhxV3IlYFXan15cBdjOpbuHqDIbdR6nK64/ws18ZiIuy1meLBCvI1H
         Qngca0/eSbT49Phuz7ToRwqOmXlHyeZ5ZvoEx2YoAI7ufLhA9w2U0F174rtyqloQIHH5
         BBv3UthhrCZ4/UWHSBHScLQuxUTZIxkXxp7ZZaTb8C8nDnvfKvyWnC/YivOG4yR/grOB
         98b0jzqkGH7xtPQUtbPa/iqUWw1Id3+nTQSAty3Wj1uuZkanyGoOyn4oCZeJ7CO+Dibe
         z1aCTYV02ype41yCy/74ic+G4nPOlt7rAF18iYe65Yv17h3FhBvZwGpuQeBf4v6QQxBH
         qr3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517527; x=1798122327; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
        b=nhAC9fwZLegPF3IZJh+cjMRbRJHwgVV3yMTxCuaIr40DavMZQRiWoKw0ekIBlHekjj
         qAeRl+qnunKI51QYPSCHFSxjwEdgRBWeElaHx0OC80h/eV0cso21VOv+Er39zf47aDHC
         OssvlbVILO9F9Lbs9E63V66NmEUIiNczQWpXmo7FoQFrRFWxZHiK1HNCdo9WKuIz2aMz
         E/YdXpYAW7OYBU/3uxSK6ZecFtmuSaW0rBgRdXzbLyG/oHcdHgWBj3qDxi/SWZBHUVbh
         wiqoTf0MvzK39r9PAXFZgfMJ7WfbrpBHNm8e92+HnbyxXPyzhHiMAsge33yqo+sfcQlT
         Ut1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517527; x=1798122327;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
        b=seImRfsdet6flUn9rSNTYuWxKB7804pA2Z1AgE5WvY7y5uBgs+QxhyY0mjp2GCMLjg
         eRONc9ZDgvci7PXW1I05J4rlWxLndbXRChKnJUlE6FM+Bd/Y/OHMrQRRssQTaf3V/fSO
         MZxy8d0x9IRI7roKgpOE7jLpsRFFlylo/7cHGG1S6cWcfyyQ5jUVry3VMoh3DUdFlco9
         MYCYq0Y8bBEzHo5UtAtlljIXiGqhJSYhGrihlq2enxDUOO/utvBEUkdFNMawWcfEAXLZ
         XgVQkDkuDo3KXJ8D4ZNOaZPC5KhDTsuYUN8yTTacxsfbVFjf+d4+RxOh690RQaYo4d/q
         GnoA==
X-Forwarded-Encrypted: i=1; AL+hErFcHmUxv9B1IgbZWlMzKHV0jS+2iFaB8/t6JSUz/Ppdy6xGrlO4aR5vuPilKfDurE5Jk/fV+fU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Gk/XCVp9PXsCvJE7y+FlIBoy41A6sgpgJqV6XwQ8otnT5pdj
	ORpxBG/XbkPoBI1Uim7TmYwChhPgBEKcsNAcRmrTLg4isEPEd7MTKVvMfZolUmYatzy7CpuWZ6f
	H0KLZohr7kUqbL8vFAKjySnIuHlwGezRwwI0iy2aDeuu7
X-Gm-Gg: AZFdTZeiR1nW25GRX03FR9lK+b1/Mm2JMO2x0iPa3Bd8U1COIiEHCuKyzodUoOqzWk5
	BX64ztg7bGEQPtmFQg08qlEnvlH19k1KDB4httlhK32tcvrMB/EAzT9iVkEafhOEd8yNmeQiTAW
	MVy5YrEmNyOyoS1LmSuUSMQXliRQ5zA/c48RZroEaaMP0IX8eG8LZD7LSu3bKaQbXoD67bMjehI
	97YWxlkbV7KUKRbR/PZHO44v2rLWqGe2dTqD1uAYHZnXvHXnRVUTaurH2pHiG7wXYnax/MaXxoa
	d8CXiW4Oo/EFJF/fni3/3NJqwT8sCEEvOH7I38FbC730KOT1ClyMqdeyisu0egSz1g6mSlx8YOx
	p6z3Vyl29I+kSm9FktwkJ/1oHmj4sU3PIwzTdnsyX8GK17a0Oto1TUywOBA==
X-Received: by 2002:a05:6214:4a83:b0:923:f572:a1d6 with SMTP id
 6a1803df08f44-924535ec33cmr35455566d6.39.1797517527012; Thu, 17 Dec 2026
 06:25:27 -0800 (PST)
Received: from 738551468764 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:25:25 -0800
Received: from 738551468764 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:25:21 -0800
From: Dmitry Sergeevich <desmitry@gmail.com>
In-Reply-To: <9c83aad1-0c60-4d42-8f68-b7787ea1cf23@ya.ru>
References: <1c3f0582-4c92-41b3-a3db-5158661d4e1a@ya.ru> <701e5678-a992-45be-9be3-df68dfe14705@suse.com>
 <45655b89-14db-4cae-b92f-118b7cbd8586@ya.ru> <CAB6ZMDxrpiidWWaRKa4C1B5rOVJCR9b1oT0YjhB-=V-GCuoyow@mail.gmail.com>
 <9c83aad1-0c60-4d42-8f68-b7787ea1cf23@ya.ru>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:25:25 -0800
X-Gm-Features: Aa3M54rOfVDMTnigl_-CrLVbstqEpdPkR2Z8z1IVIG4dT_r3BZji0MwjBlNJT6A
Message-ID: <CAB6ZMDyXAwq9cnS3tfwyp07AnUL2-ijkX4WGCWCqu35+SLsNXQ@mail.gmail.com>
Subject: Re: cdc_ncm doesn't detect link unless ethtool is run (ASIX AX88179B)
To: WGH <da-wgh@ya.ru>, Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026, WGH wrote:
> $ cat /sys/bus/usb/devices/4-1.2/power/control
> auto
> $ cat /sys/bus/usb/devices/4-1.2/power/runtime_status
> suspended
> $ ethtool enp6s0f4u1u2c3 > /dev/null 2>&1
> ## link also goes up
> $ cat /sys/bus/usb/devices/4-1.2/power/runtime_status
> active

Hi,

Thanks for checking. So it is the same on both machines: the adapter
is runtime suspended while there is no carrier, and the link comes up
once something resumes it.

Oliver, which fix would you prefer: usbnet holding a runtime PM
reference while the interface is up without a carrier, or disabling
autosuspend for this chip only? I can test a patch on my hardware.

Disclosure: an AI assistant (Claude Opus 5.5 in Claude Code) wrote
this mail. I approved the text.

Dmitry
