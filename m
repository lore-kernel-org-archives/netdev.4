Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796962414;
	b=kJrWJiVVihvkrxqqmLYzHqvRrXeXaH5rAnuoSX+Qx9vuYwUc288uM+LMRiAXpWPmEPj5
	 l/ga6l8SqlcAwuucUN1oMzrI5kXBssK2bOw6Ywgk1sb5pbb0cPMldbTa3wV6BAlgyamiD
	 Xtl/CeQcIXDjqQ6vr3UkxYa7Np4bovxcfzKzonUZmUHUbrNcGXJE4EPMrkjfVeH1kifEh
	 5l8+Ulfbg4rkKhwMv+gM7wnDBKr4b5v2BBOk2g97Q0sjVcgXA1wqltxpmSav5gEe164U4
	 vPt9pYjJHu/o24l32m0i/BvkAodM9B/+aZDyetpu+uljst4llL3MS3e1xVvM5/PNEug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
	b=bfPdU5lJzOI7lZFiNXZWjh+ABaN1EDE1SO+KeViQqY8RzCynYVuCcQPLe/eXVjN+tLIx
	 OdHmTdaD2sO+DNXKDrtLZ7Ulqyq9R2V3HjKSoGp15KqTSZ8SAIquNA7t9oyvJlbc1HREO
	 tyu18nUNapEcjp8EQ3/0QpP1gctxWGJ+MjuAG3k/iNnO+4iP+HlrdJ6I2s1cWBlnjZ5jO
	 4tAaRQLeHFiDWz65TprRmZFeelRBsjhPlASF3RNGm7L4Ewgxg6KS9FQ/Ms/9mOhrWgRxE
	 ggXeAgQXepe9Jaoqgg+IJtJucLEkB2lVqClOYJBIj1UhLI3Ari+INVCWOBHOlxu1edw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9RVlFHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3AF606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9RVlFHi
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5364042eecfso6169081cf.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796962413; cv=none;
        d=google.com; s=arc-20260327;
        b=HnhohgphqfR7aTQLEwNX29qiGQzQBkRevLgy9exFrd8Knr/a30nSjwDxtdTpGfBveb
         mzjqIYPrmBmoL5l5GnVp/CXLkNr4E+N/MusWpsJmsMUJk6DHBrom74Nwc2H6cU30z8sB
         L/cAbrvHEv7PPyMUNzogsaVVF/gy5N9aS1d1tqKJqReEfguAxg/Ki/4tEOP/TFe/DQAa
         U9TTfA2izBOjsy4Rm3IKIt1753A9qJm+KQJoPUc5ySChHp9iVBuI7OBQ8GrAWUIdmg45
         ac39uX4iQcZjZ199IIfTf9zPNelITh3t0t5uCGfQlN9nKYEQRruO54sb/sKinpHTSJaN
         GCSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
        fh=Icr8PgLRXbd3D4nrrbXRTh7AD0ArGtyNAUFT5ki+aSw=;
        b=O7ybtYBimo+Svi9EEPW7kYZSWrDVFiX7HLsjAfTysW+rlIHTKN0lnyXYQFUJc9veZZ
         Hi9QaeFqAe9mePhy4+m9jAxHmZFs6xEOxzA5e6YSbnYsmtp9RLob5BLbD/dMmD7SLPvo
         9nZpHJZVKhw5ixqxUuDkwIpO7G4Ax4JGcTvlW2CyV+Cxqd1ImvHdaibhTqY4ov2u9CFv
         EHspUKBY5zmAvOvSPSGBDDeTJjXIlqQBR3XMi1bTLQMupDONfbsBg8w6udDq4R7XSF0v
         mugSZ8GP3rBDDpbt809Zme1s+G2Br37PXl4SRjz++euHOYLRvinT5cAhtHdiv1/hdZW/
         y5ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962413; x=1797567213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
        b=n9RVlFHiyMOscrq4Tv5KLujblI15lIaUIJvRzuJ4mgbYXIFcgWwlqmH8NjdGbXFDG8
         PBMH9iRHD/6tGqFMy6qv7H4H37ykTArKRfdqxW7eguf9WJ/ireCR96UzUmXGwSGX8KbM
         ps/Gh+XApjIWjcnbpO6zCw7loOV9QIA7fCIRwc6QVZUKrAWnT4R5AfAF51fM9UfRzXD4
         yvd8zq2igJZmQNQiVxtYLlfHQdVyRywRGkQ+/81pucKRqX5z/vyKHDl+e6KnjIic29T+
         94a+/tsOYFSx5xFDB3wpvxUf5Vaknzj2jllzxhj8pBQb2mu1+ZOFQTl+IfL7Qstz+Cxu
         QW1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962413; x=1797567213;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
        b=zvORrxClg5m5kPvZS2w9cBAMhs96G9sqAfJ92yRkm4wuWUdUorG40gm3aNE2qECTiw
         KauNxy/Tg2kvZ+spEbnGO0rkuadm7nNztbLaHpHwPELuAsilTwzOZOGxke7E8vOrVW/i
         u2w8/vqun6aAByBnWaSX1wisdGDX7ExG8F0wzBNZpgM2mP+6Ri9Fm4d4c91maMyULwaK
         8whx/uxYGMcqVw2dgFT5rVnGnjXWqT9ULAddOKsUePiDCcoNk4JHhB+rCi1kwUnx3jRK
         tQrSg0v9J09PsR0EmNgld6aKRX4CHrFEojvKn0sqMot8uqsVoRgogM3USKIvcme1FUpc
         wJKQ==
X-Forwarded-Encrypted: i=1; AL+hErFYkcaYC9ghgr6OCa1y2Dw0RGwPoG0iuTZ1LbiY/vWcGkSYI24ptyPaoHOle1GFHTfNBHjvJc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8mmx8NwH7wuSRE1SWhHul4fX8bxFoSSHML9nS2PoOC2Aly58n
	prUsS3K+Vl/e2QySPq/4zrUX04oXxugb6PE5DJg5RsAEITgEa+Al4CJO6IAmRd77A0MurdPRq7/
	jb0fYPrNQYoeSRtkQCoWm4u585ZYHd0I=
X-Gm-Gg: AZFdTZdJcOkAqoX1stM2ealzf5aYVDLg4VbEwAxfXl0ZQ3wrMXsankpUUnlOhZtKO1I
	ib4YwsyFeYfdMf0qTw9eGZgMwGkDze4jmQAmR86gsezLqLO7GxExN7bRHB+GiG0lg8PIEDCL3ti
	AiQMWLZXdUXKqejY3NZFWRoam0sQoaSb0t5EkVZ1rUf9DbKeWdleNaYO49wZ04GJY6kpJz32If3
	/NAATzm7ovA60R22/gzKt2V54AdeWTvBVcnqo7DWjNNdeeVf97hd2eK6UyWEMXU7qEI1EguYCxz
	M/1Z2t6AjXAUAXl002fw1pTysGxjtbFZOJMGvX10IF9DOA4rF7/8fA66ZTrOCm4tHwkAJo6emo8
	r4W9VtklWMWixM4HcSw8IhCsmFJHq8ppy9nY3nlh6bfZC2PC2UaDLuqqkGiet2jOSn7Vx
X-Received: by 2002:a05:622a:1393:b0:536:7220:1d37 with SMTP id
 d75a77b69052e-55e99106befmr29245191cf.55.1796962412887; Thu, 10 Dec 2026
 20:13:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179682523132.1752600.56310336593378823@gmail.com> <179682561290.3307.18334123472131415324@kernel.org>
In-Reply-To: <179682561290.3307.18334123472131415324@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Fri, 11 Dec 2026 12:13:20 +0800
X-Gm-Features: Aa3M54qefiH_SRM35DlUO4pBa1AK9T6FdxM_0I3LqlOmbZ3JNdW-itPqiGZqD4g
Message-ID: <CAAi4Z-eFyCzNO7KGGB0_YiKFvnOax5a=RoUMYQ0RXOSUhYv=Tg@mail.gmail.com>
Subject: Re: [PATCH iwl-net] ixgbe: report active DA cables as direct attach
 in ethtool
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Cc: donald.c.skidmore@intel.com, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
ixgbe_identify_sfp_module_generic() and
ixgbe_identify_qsfp_module_generic() set ixgbe_sfp_type_da_act_lmt_core0/1
for active limiting DA cables, but the sfp_type switch in
ixgbe_get_link_ksettings() does not list them, so they fall to the
default branch and are reported as PORT_OTHER.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. The effect is limited to
the port type shown by ethtool; the link itself works.

- Testing: compile-tested only. It was not tested on real hardware.

Thanks,
Alex


<netdev-bot+sinfo@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=889=E6=97=A5=
=E5=91=A8=E4=B8=89 22:13=E5=86=99=E9=81=93=EF=BC=9A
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
