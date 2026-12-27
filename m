Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384093;
	b=hEAm7TBC+GSZ887FCIKHVMpfYxGtFjmSxbuJydOo4gPsvKL0+/exGe6+pJwIHKuFluvc
	 Ygmf7pe4OJDvkAzOVshlEdW1+oJhMFzwTFhdCONB9B1AsM4cKxV837QpcZzMUW4jSWwPP
	 E4ZbHUpMB4i+acF0sLsBkZ2H+3d/5k2f/ADosn3+MgyYW8hV9xyErv81Oe1AdJ6GzKwcV
	 mJkLXgOInweoBpwbHCVlDGEo5i4meksPLxRdLouFIziOrJx0HGux3u7PSqXnNePGVIRNj
	 hiT8Vs4qiI0MVhxonjv8IBBXCYH4bOHwAMZJLcXPmoRsqlRXcV6VDy1/18LVPCWvu2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
	b=qiPz1+iSpUUdSOqGaxEzBhffbgY2K0Ie5sfUSozpwUWbKcVaN9YqWA7ZyUTwPNpMGOPl
	 dyc7pIlpJrFyMlSMONQFzWVnCS0QVohuO96qhBIp0JYtIsPAfdxRdiTPr6h8HxteWa53C
	 ktToHcwZ+pf3rDPwaSoW8YMrd312+8FLEhxhGmcfXhw/NQvJPHB9j59Sak4RwNfXcPk9J
	 sRVaZN7R8iwRbP9KLm32pkyM/ewN3Bu2x5mgPWFhy0mS0mL3d9r4uobRdweieDbJkTS6Q
	 yJxLNsc0x9l4A7Sl1fWIt8XGgxVsolTBXC8tQUaDrKrJfWcSNUlPt08GYWqyJ6LJWrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSab12r2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C3C606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSab12r2
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8ed09eaa3so37253377b3.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798384092; cv=none;
        d=google.com; s=arc-20260327;
        b=mDn9k1koIAfm1hxr5zW9SBDNmWhoU6kJwcZ8JdNxNyBAy+pAq6sOw32r7EZxSc+2fI
         owOmqNAKBjKMZCyjIb7V1tlq7WpOPkJeOTHbcPe+VZjC+o24ZQxPEIeSS+/rwQqDSVXt
         hxs6uYcia3ViDixg+xHknXqE24+0yXCSa2JLPQMsJYlIIX4lOr1s1N9T1dTiNVYA0nPp
         hbI8INTOPmfperojSikhLC7BtYVsLPjTLc09i1ee1P35uHXFQbkOWkHjGP7/zdqCb5R9
         Zn8HwCzuPy8Blfs+/XKD+ej4ZTEqARQl6QUjtnESe8POPfBDKwcL8hYEsYj7cvTzIIzg
         p5pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        fh=rvTbnpQgkQp6Ah9rBnC8bMbOWUDwSB5HvYqCZpLrhS0=;
        b=EA2Ovq/iyx/kIPu02r1YOjmzytL2dRahUwRJR13oG0qDB9xFynDiCClO7fssEFVT/C
         uN0IWWr8IEBlqitaYQ2Zg5Xzu19/pVu5nYJxNCnf+0yt1kiUBBnn2D5YO0bRHq89ANNJ
         GEFQ7J17vE/CzXqBYj8BYTN+aGvjJxxW8AdQLGXWoKjFPdtNmB9QxKjWXRacaC1jCMim
         uCQjsDXQh906+Tuj3dxmednbfGYcLL74ny8bVFE0YOGwJo+D7MwcOHA+/ApYod6Nu9Qi
         R3lvGJ39OBwciNf2EFSr7qMIpPumYY/fmp1aT9eswkcXXuJKuRT+qyB9qCSJPMsYX1Xl
         S6hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384092; x=1798988892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        b=hSab12r2rVQszC9I2K40X3NO2hIIcwBaIW00aH8Wi8uWdUCxM+dv6kVXSTt2fWPFwq
         C9x2Emv4/hI2NkdR+yCPsxEj+ELr3/GqrLAXORVURoZT+Q9lWIG69IAi8PwPFLEeIo2Q
         UQrLUgoaug79U5VsW8PwaJLsWRCxhgXBWCDisJOOxVH81eORgWLKWH3jgrx8p3tUfkma
         QAgcRt9qaE2prqbW6EjRWvUuRvnU2cqhjMjggf6Wc6GS8UsHjYbPEKuqHpCy9bx5SDwo
         fwm6ituwmAE4gZ4xNyaOzsAMHvS6ZAb27+/bXufd8DCEolOivD/K35mRB48G6nhIAyto
         P5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384092; x=1798988892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        b=ESmewk8Jq4gMO+p5qztwWkzaZj6TiFpVXxR6a3XPw3PQxCvEze2XLNOujv3YB81MGV
         TWr/aXuMake5fCaygzsgGMlz3dxZmw3akPwqrbUVslJGaVSwYT7WrjgDCJXxgTQoJOo9
         j2j11ijlZx5CSEFsienj7w34MYNk+mK9NhNw8PvPBm0Ix4zTF1x5is9ylMnuRM272CBT
         q+jB4KuplvCZSoqy2xFzYi2lJOgMopoY/fONo2htuyvathZBjWoBo08ywyCfCjw9/B2m
         BcDScrcZt2GGd2I9P2rrdHSAfl9hHYzhDL6y+ZUz5+rjUqzn3TDwIc/m0QJPpioyQRkS
         4bzQ==
X-Forwarded-Encrypted: i=1; AL+hErFvkhyBHc8xK0XQb81loelFYxJ9vxN3rrAvV2mkRGwtlGQk+uySOKaUC9IBE1EKKLgqQ/XjjQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5AVul/Xqoo0RiICAEa5Y5de/4t9a9kg2XM7l4H1iKiCKqNow5
	hvzzn0TgrSLv0vAggfiUE4BIkXDvgRZvV/emqUoZoufHDKCH0O+XQTi27P+Gjrp3biSPFzvmbRl
	ROu5qomclG6cAAQyMtjexquweQYs+q2g=
X-Gm-Gg: AZFdTZeX6/+cNMlsPvkDLVMQChmCCik/GoSJ7jBhN03EyZhEgxyax1Q8m1WQJZ4WnfY
	oYFta5szTNFaiwTN28ydndIlC2YW0XayGtd9pM/o+84IRhe6CzRXj3MNMGr2J3+1attJJajITIc
	dBh4f1vyie7nUTfQI5Q5nlmj9Sp/w69tY1SN+k8QsnqVWXTj0pmzHKwPcXfDnYHaAP7CD0nmKvt
	22vNN3NIBT9p0Ilc35pwryVEyOzHHriMPVpyl7ObClk32IIzmoE/dIkaiT0nsKbkesfq/E9Hr6j
	qSDrjx0FWjrvK4B52JN7kxEFyOsURhdF1M1uRupZfg6M1kcwGh56X7TckMHX8xTgKGVbyDedQwB
	rQtB7zTM7uS0/YLj6D5r1evIZ5pXQs728mU2wAGTuZjHwf+60lJzv6NYEkc6g
X-Received: by 2002:a05:690c:e147:20b0:8b9:318f:b0aa with SMTP id
 00721157ae682-8b9318fb84amr26863627b3.46.1798384092365; Sun, 27 Dec 2026
 07:08:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227082229.4072512-1-congnt264@gmail.com> <179835988453.3287.15715701097308518776@kernel.org>
In-Reply-To: <179835988453.3287.15715701097308518776@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Sun, 27 Dec 2026 22:08:00 +0700
X-Gm-Features: Aa3M54rmGqclefxYYccVQZOr99kEAbzOW9fYdspWVgMpCp1K_gJ8Cg4ZU43Rkgo
Message-ID: <CAJpJ=GsYH=6qY9W4AJm6fzZ4FQq_VbBreC+ScStP=qQF1DWgOQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core
 response handlers
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 3:24=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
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

Both issues were found by manual/LLM-assisted code inspection of
net/nfc/nci/rsp.c.

- Patch 1/2 was reproduced at runtime in QEMU with CONFIG_KMSAN=3Dy and
  CONFIG_NFC_VIRTUAL_NCI=3Dy by sending a truncated 2-byte CORE_RESET_RSP
  (40 00 02 00 10) over /dev/virtual_nci with dynamic debug enabled on
  net/nfc/nci/rsp.c:

  BUG: KMSAN: uninit-value in nci_rsp_packet+0x3d90/0x3ec0
   nci_rsp_packet+0x3d90/0x3ec0
   nci_rx_work+0x21f/0x540
   process_scheduled_works+0x8c8/0x13a0
   worker_thread+0xb92/0x10b0
   kthread+0x318/0x450
   ret_from_fork+0x19d/0x480
   ret_from_fork_asm+0x11/0x20

  Uninit was created at:
   kmem_cache_alloc_node_noprof+0x403/0x830
   kmalloc_reserve+0x1af/0x340
   __alloc_skb+0x445/0xb40
   virtual_ncidev_write+0x65/0x210
   vfs_write+0x2ee/0x8f0

  With Patch 1/2 applied, NFC_CMD_DEV_UP fails cleanly with -EPROTO and
  no KMSAN report is produced.

- Patch 2/2 was found by code inspection and compile-tested (W=3D1); it
  was not triggered at runtime.

Thanks,
Cong
