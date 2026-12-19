Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671865;
	b=FioiLUlexZCGP78i/qUFtI+JcggdmxTMEpJQxCH0k+Zwv7vRAhZEJJVsWvvDLQcfhd+a
	 gLS3xD9QuCqRpZn6poihNgADWAy4kLkFuXdj+rKMwnPWV7NDvNhlB9E8A0r4ySfzgEUyW
	 jOZle8cHI17jVeMqw5e3d0pqgfIw/KEQFG+h5KmwL/+yRBmHAaGOoQoKwLnTyUeTwKZDO
	 xUJ6SnSMuTiBfM2j+9edGKRWAKFtfBiQNPcY0HvUMvvWiaZh6x/Py9WKtym3h+0Rdv2+v
	 /vL8vjJiqeQ6KAmVveSN5VP9agP0yXE+TdnYVLp5V1gUe/PVSQUzKlXmgzLEW3Ju97g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
	b=Tj9/nlFwNY6XBulDretbcOGVsN4M64uCXNfzax9idJJ376JPJJGEpsa3jg07Bxu4a5nQ
	 hNirKPT4dZRLkRNDlNriTsKhnB7G3wgRPY3KqTODkorRL8Lp++uoNu+V0af4ify7ayi5F
	 cTCWnu+yzUOV+vKCfMdVkht4dMv6kv0dzcF2kGjiruu/avdT0mSKeIxx8vGdIFMqtI3Xt
	 N6rCGb4quinanw27a8N6LR298QeXiAfjkHz95rXfzQArj3cK1MvP5cVnyCABDoZTvo2v/
	 wIRH5o4E4NNbyU/1SeXIO3bSBWMsGcmhccKwQUClVPUj30/ZFTUZMtBoXsLaTkC67Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ljFQdv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211FB606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ljFQdv0
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-680a868fa49so130745d50.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:17:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671864; cv=none;
        d=google.com; s=arc-20260327;
        b=kRwz0dzG1VLUo49paY2zMt0LdJFQgZjjzQL64pDz9eQOqVf+ksNTEUkSKR4hFKxUQq
         X4yZ9kAU7KwT3HsvLfSko3qfQyqueVyah8A9VJYZ3Kz7MwmmH8h6mdFeMJcjVYps9zvu
         ebEYRQioNvk2LI603PWNm0sOKGJ10+La1IW059gpHnAEkSBUb9V4S+r/cBxPMwtYCwYr
         rKDW4ah6vrG0iioMWfyFUm4rBdhpnA18eLkYEFCyUszfhY0M7v1aurLEMOaHavS7et5T
         YZ6bhBC/3YE2tdkqQz3m4KyZFkKnUIutQVmM98oUOqOjk7/szKASEjHk6OsWN7ZWrfLE
         Rh/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        fh=quL3gn3chwaaHd6m6M5IcSfx6rVe31qbx8U2bGK9FQA=;
        b=drvDzDxSzVKzUnnMx1XcZp1MTdRfR4MDbQbCjJMZc0UyveBkGq2A3GqJ5PosXnx22a
         SJp7+48Z7vzgMR25ecfBXbGuV32b2zKFWakpbKu0sAyBVb0sCIW0zBCgJSu+zMJu5tLl
         qb5VTSgceD4x7B7/J4UIZeK45LwGK7wpVnVdY8N/RkG9t+ACpqKWEE+HkLnrLqK8ZZQz
         82z3nGJYPl6NX6X3VuUd5mpkqKCuh6RdW3TlI1ukKzRXG7sGrwozbCjn2DImHtPptSTp
         7FFfspCivifVzgRNATGDA0E2eUN1ctvPjoIEQxvCp3YZdbsREZAZPG+VxX1rvkdTXCEA
         5S3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671864; x=1798276664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        b=0ljFQdv0dLYVqHLHysXJiahkTnkn2mWORB1o4/62PnP76GgmrOZxORyTneBYTQ0qpX
         KIyqZEnVcRdZDY3Ii8Xlgh/Ws27E37udfghR3/LxUuo7z53sIvtiXJTKtq7QMCUtKq61
         wOXe+850Mjdan68ZLGxn1pyeN2lENns7brVL+FPmMxymAfIQJjMaw5eJypWaciWN3Vqs
         TlPbtLApSIoTQrTuBPVy3mDc5reyEpxaj6gWXwSUT6+tl5wuFFhMBjLqytBdnJlzRdcy
         hwXmcl1x+U880g/f7soX1po62R7ptSIdLRnZTFzHTW8e5Z35CmvkTEdVd11vN5VZk19G
         wbeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671864; x=1798276664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        b=1NHIdv60tmIj7LB/r8+/AKkctqL+JJbQnwNi1zzlL83VieZfnYcvODp982DDrRtKry
         su6GMyDUUqgTNPJZVB90rc4clHbhhdLJy5ta4InBKd0g0PXOp1E2J29uCvz7lgmoQ+A5
         6uZHiEomK5NFW4FO2gNq69l7qWbX+tSUyO5VLvyFJfwoU+1Cj4Ie8DzqMflfvKmkrQmL
         GNpDKtw0trpRtZsHoL0M1NR9/iwkDf71UbHTVczitL0qE3uvzZQCSPen8qRiUwLvQfFE
         gkIVKzVdn8Q1+FwcOQzngYObkI1Y3Hn8e6INh6Wqws7FKbr4h73dBNAwDulnloTpz3X9
         4PnQ==
X-Forwarded-Encrypted: i=1; AL+hErEedbXJJgjXKu/uNOJKDucoXwpmQr3Zm7VJwUodWpHWEqkccVE8iTHfpILoTCFgwV7AVfTJbu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoCstAhRJ+4Je9LczNAhN9Z8cypM0qiZEOiVCSvcdZD8NFhNS+
	TpCpr+uOZKRK1IMQsNSNL2gZMH+goTA5ktA9E4IU1Z7TBdz7f1hy1Ribhr2GpxBiK4G6r5XzX+K
	WcauMI1fcEOSp7ztab6LP50JcxJO54OA=
X-Gm-Gg: AZFdTZecY3Cfclj+dQ3I9RrwzuSbT8/F6bKGwJ1bCNzSeK1PKvbkk1t9zMcz7Va6T32
	6URstAmbum2WDrwBjA4xQxrm9VU12tqC9XdN2+TkLimsnLZ2BIHPg3l72OgKHPjSaCv9vOjOln7
	NUY0lyXNsRB7KVYTtaN90NdAKTNqnXUCCuNIFOyz4htDPsG4XBoxZg+L11pukro0RW2MdgAkaf5
	T4LKCNxVCPAkpMcesWSRnePYZmBXSzDnbi8ktVVTIDqnzh5sGEeXohnzasc5Yl9r1FWeEj4DXkM
	344epWV/pVphGVM1y6Q2BEdvub1hdDy/MmzBelcjzztUFMoN66pPZJox4VQwvMGFR3wyFy7nBrO
	i07izmv3Ow05YB0UuVk/eRUuPKo0AOY0wPbN6Fe5afeR1jN1vslwTp7wsvbI=
X-Received: by 2002:a05:690c:4992:b0:8b7:c59f:3b41 with SMTP id
 00721157ae682-8b8e33a5572mr4988027b3.11.1797671864286; Sat, 19 Dec 2026
 01:17:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044056.3893997-1-l1za0.sec@gmail.com> <179765548534.382735.11766589879776284597@kernel.org>
In-Reply-To: <179765548534.382735.11766589879776284597@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:31 +0800
X-Gm-Features: Aa3M54oIywXt08Hn2fa5Fqzth-x7G8mGcOdgij0o_4v9ump08q07RlQbfsDtQPk
Message-ID: <CAAwbnpfZA6x5J0JuzBJOkQW-YeLOyNWGHG7WHv7YMX-NVDoQhw@mail.gmail.com>
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
To: netdev-bot+sinfo@kernel.org
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:44=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
