Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002090;
	b=wVY7P9jVdM/UlfYTTvYJDiWL9oz8O8JHCp+rgoIHy+BmNQrKMWPpoUyPn9nMIDW1P8yz
	 0/i0gJVVnbDeIrSI/qK4p0VnO7AJEee1R+7Qz3JicbglynERoLff39pEEXycK5SKjmHj0
	 /psBuijWeRKeaX6Fo6pGuGpDWQJzyUiSfd50fqXXgjeXyCpmOA77MEtqlZJehL/xWTzLk
	 QRkwibxp5X8/t2xK447TWMRdDeEIQHNGjEQGNp3TFFkDv8tcnBRrfuPQocZ3VoRMMqQNg
	 SW5EZPzKXvuzz+PjzgEHKFMuacEfa1e4Klcjr7zqlFffZslhSg5OkTsOcPNDR9ZKzBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
	b=JTGOycEXsQMFWX+p+x3wvNm3HZpY1+CiVgqqgqLkHeIdWPGWr+mYyVToxk9daoLj2eH3
	 B5oY+2Xd2J6eoxSHK219lYdhUxfno5Pkssim1Q15gg3fwjIRXyNGu9MyLw9RpbX4s+FwO
	 6D8jUxlitI8IU2pNvBx4gZsFExAV6r5uJE4lvrDR1ViNJKAOGDuMtKt9T44pDORDpGfxv
	 s1hJz7MsOPwYTH1opi5chOdL0AMuuTZFtUtMSe5QKeaSJCDA4fUM2C2gd6EwUBlaapqDt
	 1IHCBBrI+z9i3nOOINY86fTc7qobaDdzvgwAWZ3nU8nCs63ri1gUUDrD6TRQmY3BF/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWZlGeIZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6BB606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWZlGeIZ
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso7167737b3.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002089; cv=none;
        d=google.com; s=arc-20260327;
        b=ZklL0fmJk8ue5rHyFFDsO//GOHdxZPEWG7blnxF0kZy3NXII8Msfl7aYeQkhgav9UC
         j+n0lv5cyHXiwqS+5+0pCKV9OLHriqeawh72CvPlWoEqp93jLa+D7iwUecL6JAxeP87S
         DjbbZ66ghdrrNy2lw9Jg86PjoTAt02tohLmQ+xmkUAUseSsfyO4+AbP2qYUt2D4P3kXj
         GpYCoCLoj0o2FRMBx/2M5UCoA6SN/VohLsgKS3HdG1ASP8SuWeaQuV5MWP2GHBVPMslX
         SPHCtgRiAengkJksjOAn/AdLtEMDo37sZJVqZz2WzPUBRZO1+H/JJGxr+3/yW+bCjZ6S
         fvRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
        fh=GNU3oBp0bC+JinAFxgWZmIjpZ4RHklULyH+dq3gNPYw=;
        b=a+ZSBEzIAnMCGgxah/4KkUiuMbNpEfmWaks1dWmKO0um8aV1v58zznYYchAEjI0DJu
         DNpjaOknpYZDcBRkxvT0ymFudWKjWgGf0QUv44RSDB4UQkwWtIGdK9fPr3LOabxxqDOS
         vU96LQwZYIgr/RMWfPZ8MYWt1YoMwhxejbdvJt+OsvKSN8/hudVGD+iNiAMzYAiUOZUc
         PvVMbdSgfPuLPv1tqKmmDBeE+uP/wjoYDBGeI2cZwDhVEVrrzKEx74ftI10cJX1O92bE
         8PgkXakF4qYRUqxBPQaTmMwFIHIx4UkndX8mrycgEVQCV9zdDkudPaK5jo/mmeIrp6t5
         dEHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002089; x=1797606889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
        b=HWZlGeIZIwF3fVo43fdOdJdHU/tSHhyU5Oa6MtOBj/oU6dlvrsGr00uS0VtEy1tfDl
         IUFUAw3O1PaQ5aHJsPVURIi9BchqngB2VfFUJ0YV0B/Aq7u3hTpJ8TP3RXKufGVa12GP
         4TwrKOND2Go2yS5fnUJ/N/SVfbFZP7Jdc5w1kTxRzpP70UTISFYAJ9oLPsP8UCND5m92
         YV1QA6faXZg2qFyRUlE2Qr+F0SdHBSP1MpK6PJiD49dQBGOj7JoWUXdn3cOx11jFRSUD
         YRlQXZX6BUWgnASkdtAHsLZqBvWznTMLcv9u7rXrL0ufwMq5V2k3CakJH3LgfAD2J+BZ
         xztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002089; x=1797606889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
        b=HOQludKjnot2VrUTGBWNUA5UT32d+BfzxWIyfLwP1Y0KKDvl55JlMMyOSro6Wx8w7g
         70KtmcsUn/sqbQt9T4TxuiNMLhLfPUMujwhjNyRNt64zulfTSTANQxpQ9iR6f1N4C7J/
         HhQPczW/oFR3Z1yzQeiKS4Avkt1XcScw550s0Tr4jcfud5OERE1cB36oSPfXqmxE7nDa
         Uvd6spQe8xhCP1J1cWeCz1wQ+a5Mfj4qPRNLqw+xLwNpUP9bkr+9FDCwl1i7c/ntfp0o
         fu8BX/FTyhCSGR9s4LD3x3LH2lzQK0t2eQY5qMJlfAkuZspoUpNymrW6sNR1rGdjFb4Y
         Nw9A==
X-Forwarded-Encrypted: i=1; AL+hErGqJpiMDyLMJn3av5GMN83iTu/aiwCcKjP3mBqsOx55zCElVzuutSVsUXqVRSObmajx84cqE8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7uONKEDmYvVkceL/Nh0tQ6CXuo9wUaJjFhtcanUyF590JQxC4
	vB278m7koc7bB3jsKYO6bIYV8J1BSFG7hEx5KePrc8lQw8Xl6n+G8VWV/jUvEbZ+Z3OCsvRkkqp
	Jc3GlItxZjfQeL55QuEkBunRvUB6IpJ8=
X-Gm-Gg: AZFdTZd1T7VwvaMSnV2q7VDhFhMxTpMdKGHzuT7uMu0/8IU12nCS6z9WnnjNNZAXPPE
	2RJ2pJpVcFTo0EZkL/enejZWwEllblPDN0Zn1vPUszK+35j5vdjZdI8FETJAgkZxqVXEXPDHAzH
	W9UxCxeBoafLV7BXT2F3zQnUGAmIXLH3RnWvwvry+2P81wtkgvr/wzAMYBdQ4xlBiiJUT2eYzyS
	uqblmtR4/PtQLz9J3T7fRw1XNdwkKQU/lb0Z0zCTV5uOeMjmulgAdnKb24zqH0jACSedI5E+XPG
	Wh6+9TUfkhrk+T3OMVyRVfUqTtg3HNC8Mf2M4lKoaXBE6+k5C4kdu9pXgNRdRsENffNYWg+WU3u
	6th/FxU8SPDnPZEvG9aAOOhLtxZ2R16nnobESNcTU4DTN1yZ/nbc8gSCyiwLHv1SbB/S1WBgOHI
	wh6gr0h3dsUoMlhjJcp7yMYiFVap0JUjL/BztLVG90aeHXQG0NAyQziQjT
X-Received: by 2002:a05:690c:7283:b0:8b7:6073:212b with SMTP id
 00721157ae682-8b76073322emr16907127b3.29.1797002089286; Fri, 11 Dec 2026
 07:14:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209172216.3169356-1-luiz.dentz@gmail.com> <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
In-Reply-To: <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 10:14:36 -0500
X-Gm-Features: Aa3M54q0g8ietqouDtPQEg0e8s3gy9w2s1tOqa0X-1K5B2ndqb21fB4Bfg7R8TI
Message-ID: <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Fri, Dec 11, 2026 at 6:23=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
> > The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91f=
af60:
> >
> >    Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereferenc=
e (2026-11-24 11:54:40 -0500)
> >
> > are available in the Git repository at:
> >
> >    git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-ne=
xt.git tags/for-net-next-2026-12-09
> >
> > for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845=
:
> >
> >    Bluetooth: L2CAP: Keep credits from completing security upgrades (20=
26-12-09 12:11:10 -0500)
> >
> > ----------------------------------------------------------------
> This conflicts WRT the current net-next; my resolution would be as follow
> Could you please double check it?
>
> Thanks!
>
> Paolo
> ---
> diff --cc drivers/bluetooth/hci_qca.c
> index 158f294c1890,f695fe3c70e7..492db07b967b
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct serd
>         struct hci_dev *hdev;
>         const struct qca_device_data *data;
>         int err;
> -       bool power_ctrl_enabled =3D true;
> +       bool bt_en_available =3D true;
>
>   -     qcadev =3D devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KERNEL=
);
>   +     qcadev =3D devm_kzalloc_obj(&serdev->dev, *qcadev);
>         if (!qcadev)
>                 return -ENOMEM;

Hmm, I don't have this change in either the bluetooth-next or
bluetooth branches. Did something land on net-next directly? Anyway
the changes above looks correct, we do have bt_en_available and
power_ctrl_enabled has been removed, it is the devm_kzalloc_obj that
seems to be new.

--=20
Luiz Augusto von Dentz
