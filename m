Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796743219;
	b=g179XLldd6Mejxe5rJp9Ei83P/K9IKjWP+hCPO+RxRPa3ejG9IK8uRTSPT5smqc+ONxP
	 15DpFuqi+Mu/T6F6kjBf0r3jSabvkM/pfIhSprEHfJDIK6N/dg0tae1cUY7oZRM/+ZM0I
	 Qn3DcAYY4pPkbhyfsJec+Q5eyJvITzBYpybrep9vxeasKsCX0pB0h1lCWQXNsuYhTqVg+
	 WPDqoQUCGUFT/1vwot2JKToDWOAx2cdOjGAvUqSNwov7OqcyJm9NFj16MYXU1NtKId8Wt
	 yNycYuHF2nyyOCqRLp33uEqZUoZ6SeIEYBQ7zTiM8Ultk1VrmkPlkNCAk/KUVPVQh8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
	b=S60p5E5DPnpimOGl/D0FrCkJduuJrW0IlWl0UsgMrTNyA3QxgTiv02+umXL9vBGXLoyW
	 sOPaL+Vw5Y6YXTjwP0DpQ2C5WN6uFz0ld1rrA0lWrWTj6Y5Dv/hmLGbMo1+zycTZDEuQJ
	 wiDKqvN84bb8U7XvnuNdO0p/ZgL9nZEtqxubqNfWssLEx5RewX16FdkL1D5uk5xvMvr8p
	 mKKIKzMM3bLCOXeG5jlSjMF3Q85Ui0icYYLI8siZf8boi9YbPNpbRUA3yuFR5g7zmhj3i
	 TuyL/6UUfSHQ4JEbEZKYYMBTAMojWcE1AzBJlL5I8AJThfilFKAIUl8j14Z4KTPAocg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzinXi2E;
	arc=fail smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04971606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04971606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzinXi2E
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e18369c8so29574617b3.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:20:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743218; cv=none;
        d=google.com; s=arc-20260327;
        b=jXS7z2CN3fEUkezv619UPY8YkP80FMsfgyLj9xnD55z3l6E+0QjBvt1BUXUCfWNQ06
         GEy6vygWPd8/b0EKU83fg5BczJy5v8xn+wlNfNaarIFauAn1eKmJW+01pE5BvK8KwvN6
         mHq9UKIt+AT5Fy2bShuWne3P0jVH+NgTkIqmsLashwwQBh8hC9d00YVZxcPaN/oxnV8H
         HFOgJ0Hjy4IWmWzMDCf+9ku1DdMAK/dmf+qwV8S/pUlFyOBO8tq1RAVZg6Z7W2sECHi6
         OFdymBZ5R/E1nCoj0D389HjSbIiCYtgZo1gpT1ak5qrxfZmK3wWjHG9AE8W1CcMbockR
         7R6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
        fh=iZRBORB5QmHWiL8Ly31utGEY06qZzLWOpvgVm990d+A=;
        b=WKVep8FW/235zLq+zjGoBmDd0ifObZRywPA+bqD3F9P8mNeCHE0JaEwaEmSH5xMoZj
         Jas16KWFUV565mCKiCL6jrds6Dugn2qDGH3A95DuxFLpi8HTkuHz09z2q2rI43dn8HF7
         GK/DJZH3F7vzObxn80TKzv6xG2OTGj4EKkRoamNht36tFLnuvDWg/+JpMuHFDwLcpJpp
         ZIQP3s5JreScGkKmr+/YAogVFzSIIN1Wbudq+YOHQJosLO1Sf9deeMYMvsh6tX1+ujbb
         +k4CwJr1xGSTc4i34KwDnTQHxsHlHn454wOoJ9pQs6u1CQjEt51DXNU5IaO00yuPqSb/
         q6Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743218; x=1797348018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
        b=ZzinXi2EYIbupAggaYh6XCvaL/zz2U5j24YVSQDAMDvNTL5dVF/gtuXpwPJlqHewm/
         4cWgqtZSEhHDXSzc4tdFKqj+68Jk5p7U3MvblSMZxSs7jdbAT6RKet5pmMuLmJXwkIB3
         +9RkkP8TS3v6gp58YG+pC4ftD5NO2v079Y+2YPCcqywTy7GNPUfXQqlseC7zat8WiIW+
         hDZ15rKBJYIVl3XFh2oJGIZaF9+jznscLGDTK9tc/3BJ+lZrNm2Pou+q3TLWaSuF5Z8l
         arnzsXDh68UzUPM8UiyxYyeuFCGlNI+tATtcTToqyGBpFZJUkXMgOjmR0jNol7d+E2uR
         Laww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743218; x=1797348018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
        b=Qqf0a6QUZ3wVztJ7RXKSpP5kfK2mP9DE2anyTxBXF7a01sqSKm9F2dOfXcRe28Xatk
         7CTY2GbZWh7WfciwzFDYOwD4wAIZZVujoyKYjePp+akAzZRUc1zb+VPFUYZDYJvtx9gx
         mZDe4439heJb4JUtJ8x8/uqd1Izgk/GF5Sqn4KVVKZ+FqT/dfutn2A/Iw85mQJDXMdlZ
         XpJUn2c7tYbnfpcHxxkgPBbpg/ScPCrOL7VM1ar6JMBODl/Zx9g78aYQtl7EaxDROKr3
         JOhEqJ3PygUVeysxvov6IX8xoC8wC8blfpAL0EVIto08jz/l/AUTEf/8uk0nutQBdLo0
         F1yg==
X-Forwarded-Encrypted: i=1; AL+hErFbMlm9uKJOxwe4yZtsBg7bpiwOY7/SG+D97V87c8Nwc23PLzdw/6w4ueSOlfPNzxYAE/fOl44=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFD00DbOpb3mSqYCs945adKpQ70M9oWsaTS0qROdM1KGYfeqRy
	3KaFhvYQKlYGVjq6k/HLuvTKzoKWh7Epvq7dUNqzaKFZ5Z2ly8FVp6TR5WTdKPZupIZTREgJUBI
	lV8BUgpR18xzRJ9bqeTgIle8d4UXyfS0PilAi
X-Gm-Gg: AZFdTZeRKFR428BfeEnRjJ4AkWK1UznuhRNox1NJ9vLsnpYUmD2jmB6A32e5wNqWF1G
	R2d2J5VWDm4zC9GXIz2WtrKJk7DUCt4KMvSWiFiYOejZRRdZis8tRSOB2V4rmM8+6GJAviEQ/cc
	EbJz69E3PqnbkdDEy2F3eIc3sshnxE9ikf8LS4537TJqY0SshpXdqB9D+t5YGUaHHxI/1H3sLjS
	lTuwunl8Zfx2xwBMYOEhL1GPETHrGOcE/kvzrgSJo/tgKZ9vCQr4vP8FG+bTNnQXE5zKFllrKOU
	tco2jLoADQ8SS3PCQL8D6Ninw+W9OixiC02xtZulnzJz5zOFiOcBEaoYhBUEJztccUU73DBwX+M
	mXSNlHCQSKqjcGzl0nxK8cOZCuOUfeUOvxN8dmRPNs1Uz7QG2SziLmmwgpFBs6qHIRsfjJkF4KF
	jEpd2VrP1NeYot6j34G9PZv24ova40DCf8FI8F1FDI6iy+3VlOwuNOWCpp
X-Received: by 2002:a05:690c:45c9:b0:8b5:db71:501a with SMTP id
 00721157ae682-8b659dacdddmr52166927b3.1.1796743217831; Tue, 08 Dec 2026
 07:20:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195347.2245531-1-luiz.dentz@gmail.com> <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
In-Reply-To: <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 10:20:05 -0500
X-Gm-Features: Aa3M54pslR97NTH7p4Uw7mX9eyVikyZZHxiEWJb9W39Z0CXafz8gMs75vYNHT3E
Message-ID: <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Tue, Dec 8, 2026 at 3:33=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wrot=
e:
>
> On 12/7/26 20:53, Luiz Augusto von Dentz wrote:
> > The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d96=
0a96:
> >
> >    Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_acc=
ess() (2026-11-20 10:57:23 -0500)
>
> It looks like there is something off? I already pulled 2026-11-30:

I guess this is just because I didn't update my local reference to
net/main, but you can see below it is not included again in the list
of changes.

> https://lore.kernel.org/netdev/179616300850.1032040.11187506973336952408.=
git-patchwork-notify@kernel.org/
>
> but it's included here. I guess git pull will handle that just fine,
> but sounds a bit strange?
>
> Also this is quite large for rc7, is there anything that could be
> postponed to net-next? i.e. lowpan issues present from day 1 and
> triggered at device removal time could be candidates for that.

Yeah, well I included every patch with a Fixes tag. We could drop some
or skip them and include them in the net-next branch, which I should
be sending next.

> Finally 'Assisted-by' tags are not required anymore and should be
> actually be stripped. Definitely not a blocker, to be considered
> only if this is going to be slimmed down.

Well I didn't bother removing them, so the question is: shall we
reject them on the basis that 'Assisted-by' is no longer used? I
believe that can be useful because I can adjust my response depending
on whether the user is using AI tools or not. For example, I can
decide whether to explain Sashiko's findings or just paste the Sashiko
link without further explanation if the user is using AI tools.

> Thanks,
>
> Paolo



--=20
Luiz Augusto von Dentz
