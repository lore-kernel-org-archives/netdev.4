Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825705;
	b=m4VFE6tHNYL9Pn1twLG43ePGD2KcV9v/a7HKJTu+XvTacgt+mb47Zlae3ipzJByt8xj5
	 bArBarEpsOX7oRHBk/odZVFtc9Z2WqIuYEp1jBakCHk46qVmPcJOoXjsSAlopkvl2SASs
	 TQ3qDDQtO+MNk0o119sG01BkkkUSiTHZ7OIUa3NtROLv5p64ZfN0PrCYu+AQ4O5AVGbMK
	 mn7UxCl6EZ++Cj8dCF0W45UTabpLKV5vILiLHqc4vVyJwp2RsEUT4GQWZCy9mnwShR9ur
	 1fjmN6BYXnjmW84dcE+vOm88Eqpbc1tG/s6yLnY+KeODJTnOoBC9e917pG2hHnVI4Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
	b=3gsXbacaT+MLa+R83My/G/uIpivIfaO/y9Kxpi5x9347JTemp2Lyd+ZQ0etKa6EA1kAe
	 BhSRXKsaXsl9N7tgBUgqm5bRnzw+l5SLb5zmDp7+x4bNQ9s9Rg+Z0ZfbOmWBXFIqSNXOo
	 d0HcnRALvKT1BoRc/l0A5XJSZHwsF3E++4BbJrVor1fC4rCAwD+XUGBVTTzxVaSLw2nA5
	 /HPS9DZHu2DcBRTFeME5fqPjuoN9wOPDLAs4HFvDu6cw+zcvI458FYTUQaKalap4BoGrt
	 F/9DYAJieCfK2PcUp9uuSp6m9iumxNCGMhNYVnaogOh7VZ3wSDuzkZ2qxFEtPMPn7gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=B8s03YCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B5E606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B5E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=B8s03YCq
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c554563b826so201384266b.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:15:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825703; cv=none;
        d=google.com; s=arc-20260327;
        b=EdXRiep6iNP1q4lSlUt9EE3LSsMg1bxjFYDQudd5xfa/vq+R0lP8gyqGGJGZphXiqa
         yCd7t5A1O8VR+hBJ7jghoSISTjD8AOXaPBKbCL3iqZHwSWCwrvj448K5kuYwyT140NMb
         SKu+66FvhMsjh96TrRQaaE2rMco5gAZi8gzkDt3eeWsgzhsNF1Jk5ZrwyY09+Yk3mkSf
         Arwchi6dFvI7mBiXKPG6onBJ0D1b4iiBlPP9r6NYe1V0mvugiIPOk84WHGr0sYwVuili
         LpSJ+2gZQiispagU0SL2SO3xm1603++O4tCqt39IZ0cPjoP/1XKTFfUSiU65kRZdgFW9
         NlvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        fh=2sYNSyOCl4LHQFQWHOsmfut6MMCFE72g7yY/GkO3zj0=;
        b=hdY1c7ybx6pVKUDhaAJgGtLMagYQuNBBwfuHfyvaTpaWeWdRCo9D+5p42xWuKQ/DwJ
         bvaikqJMjrN2CRTyPFogQHlAZsT5ZPQc7Dr3hvy1nNrCCPYUxYAfkD7hRchdfDKJkP/F
         swNkm/lvhwlibCmZsKB/wUMDENxsmTizCY+a2Dpun6IGKLlPi7Hm4uoPuQ+VmerbW1/N
         VeBVr/K6DAGdb2CalMOAzmu/MJuTardG+M0Do9aim5rZ5A3fhJYsAmIT+3wUBW2C9XRM
         2MZ/l9GNfgvIrW8UQLqr1l0XjDnjSTwumGO2wJVxqTp6314gM3dsV/TvedswglIlOHn4
         yqTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796825703; x=1797430503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=B8s03YCq4Nt3pQyed/V46+UoAvBD8wZTttSUu+aMZ/rlOS0cPCnGqYF8tYZJCH+k7h
         slJHeFpCr6gFg70jtrS/TTJ5qFfFuM2eCqguHr3kIsZ3wcgSIJR99ZWtbkNNoENjv6Oe
         xCL57kKkbNLuybeChrz0+aM1Wh/p/jV9PCJxMBx0GMKF/+y/CLKOlHiqx7ZKlKnRcZOK
         mmWJZkmwcRzbzGTL6QY9GG2PXzpb+go7bmGZrf+9YG+MgNhzn9rhnRs8IaSikRGpvEqI
         VQqs0Z4qa3k3qeGJvkrBKo6600hbZI8DX1lpOtgMne+VyALIdyF/5t6LYP+WIpyaJJqR
         yXQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825703; x=1797430503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=GHmY8NiTrVdO4ICxLacD6PImMlPhFwsY9rQBIr1s04MzvjMs/wYfJXw5Fay8v+2vkB
         DbAS7VC0h+B/1XSgzy7dnYpifiL41Fmy4F+FteYjfUW86/UEuJ8Yltc7kyzqcRtVGiAF
         W1jhYBaG36GGY958umF0ujsUaycWJ69fF79po3jV5c+KwX9kCY3Fcxc5DmzD88RQPjd8
         HuUYM31f+2vVbLo7yA2+0rPnWqzGKDJmmXlllnJLURa+Jrzw5zVFGY4sk4GSUF9sU9mF
         wy5XRtuBwTV1zPk2xP8p+ou0wlQEUqb2yfKJYdP+inkBuRN/DpUR7YuKm1HK1h0rfWqz
         0VoA==
X-Forwarded-Encrypted: i=1; AL+hErHk4fc9O5huri8oLDKLb2l+4DQvUmGhLYyxeMT4pdfgetxF8biIZxs8nOCpYyq150sdyeAAVn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JKEkQ4dLWeu4OJ6mtZWGGrFc17iGRGyuuZJbYbmw7VRGRB2Om
	c1COF0ZvEf0JRY24xnCNMuOkTLaGNnpk1MqJwOEP3Uy3MjXxXXFXQ7/nKVzD/3DHNLrdRv8hDgv
	NDQYbJll+dfAse304zzfkerA/sU3ESgAFrimmba5Zlg==
X-Gm-Gg: AZFdTZe0ZgQpIMxVrwbBff0RxgSdhINtkps08IIxqcF6t+P8d26gc7rONYNl8MjgWgu
	5Fokl2uo4ttoDCzBec/cnH7HBfkNJ9LhYcfRGHgwbJ8VyWUfpOAqPDnBfo4KRa9U2S9i9O5J0Kd
	DIlKkKK+57fcLN982KydaSuv2JypoPxoA7U4jdIHEGd7egPPX52Kp+P1M3B/jd40qJXTri7OY3Y
	Qp/JBppEPY2t/QkMQg/t6BUoAGjE/Z8UVjj9NhODf+y4Hb5558q5KTMVYnveTUiQIZCtVBvwww1
	xwhcL0PixT9KdaZuG9imt0PDgEwrGc+HGAU7jj4yXdZgs28f1cgnwxne/hNe/NDTDxJb4+kW3Ey
	KcVkNrJyomDmafqU9YZnKEKoreMLrE3G/QhjEwKkWO5eZciUCEmI7JJPXwxMIvcCMPnMmPg==
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id
 a640c23a62f3a-c55770c5d8bmr300556166b.33.1796825702988; Wed, 09 Dec 2026
 06:15:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net> <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
In-Reply-To: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 9 Dec 2026 18:14:51 +0400
X-Gm-Features: Aa3M54of9sFUxbX1vFMv5s3G_yQtKJwhxCryslZI2wdLY9RW5jTFjwEwmXApaSs
Message-ID: <CAKTNdwF7QKfU34QmBvm9Yendab9U0eoetqfO2KbhX9Uh7op3hA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed, Dec 9, 2026 at 5:52=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/9/26 12:07, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the GMAC stops its
> > receive DMA before kexec hands its memory to the next kernel. Do it in
> > the glue driver, as it lacks a .shutdown callback and nothing else on
> > the platform bus stops the controller: received frames otherwise keep
> > landing in buffers the old kernel had posted, until the next kernel
> > probes the GMAC and resets it.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
>
> I'm wondering if we should generalize that for other platform glues
> in stmmac, this is generic enough to consider putting that into
> stmmac_platform.c. Let's leave the other bus types alone, dwmac-motorcomm
> does its own thing for example, but it's on PCI.
>
> sun8i has a shutdown, it would call the new helper + do its own shutdown
> thing.
>
> Can you implement it that way ?

Sure, let me give it a shot. I can only test the Rockchip part though :)

Best regards,
Alexey
