Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329685;
	b=2phqblpvmVsn5dHD85yt5BhvqBELBaOgp2o43dqvYaFfODSmRUePEcqBikQW1CT7yrTf
	 XAyXOLyjiEjDCOmjQgDRg3VrphuP5ODW+L+Rfu1fd1c0/FJqSiLpZBqT0MfzJ1/qbh6sP
	 rwOgX3QksyNrRovpuu17E4Q8lD9yuDWiYqMVyGkC2nHkdV45Kz9++SDdXHEn6uNQoZBt7
	 onImPTOFMgzx0fJie3qfMd4R+duJjCHg0znL153BgvDfN9M8zF/lefLq8qE1nFJVQ97iu
	 sBllUHF9R4qH/Fl9luNPOhAf1xuyIvAwSSLqF0+eo29bzzsfiXwOFMJD0V1gB1OyquA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
	b=xdh4JzaPMMnhqYo78ZIosO4Oa2NVHEADrTo2TqlBbtR4oD7nyzIEQcGxUBSEWp44oHwK
	 8LgfjerNA7F+cURItuOEp6NQg6rVcHNAyTvT8zdDjND8wE0vAF/f/eJy3gcEKkmqR278F
	 YEcAOzfuitw7N/roB0FgJHMiyZRV+8+zWnA1SM7vbgLwtYwp1bBlqRGGdkjLn4i4mCNSC
	 LxZ2D32ASePLQH8oyMdf/CHjgymM6LsQStKBWMCTDpll6JYiOqEOZM0AfecBSsqFXXZgE
	 zj0i4YUIV1+O2WkgdG6Ia9XHh5yYzH/m3Kg4+m0pOx0fe6Z5Q00J7pQxaJMUEQKaNPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jD2byuXO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34494606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34494606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jD2byuXO
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b335eeb340so6076297b3.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:14:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329684; cv=none;
        d=google.com; s=arc-20260327;
        b=FGJspeCmsUmQj8QRKz6MVfYSaBjoYRSWTpgHqiIonR0O7WHhX3FDE+R8rpLWC2j6+I
         hg5/xHPE2vwY1NiNnni3yyzu2Q1u8WPGkZiFNffKM0Pjzk89IH2EZ1po5rX2nVpyNZgP
         J5XviepDw23EHyGf1GAWix2XXLLkh5ZTNPyXj6ZtNl8Sg6cGmlKhmMcAkfWPXM4sq6yR
         5or5ZUxmLXcLghQ94sLYwecQ06k5ZYySQyL47xFuS2bGt/aOuNEfX2ydqu5FCCDBQN8v
         hmhYCXtZAD46Sai8x9NbY8BeAjgMVUI3uROUkLZO6DRsmJhithYOrbia80eOES4lTKkz
         lJLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=GMxp9hJK1FgmKzKOvUKUE7zY97JIGC5A1lJWQgF6HD863EdaPIbKA+uT7aX2Ycc+LW
         2EpyodWRyo7OzWWddFxnvczbKRaGjqn8aLC5z/H/CAhHkzwDu6uOINUI2jzJNHjpMCTY
         CmFWe0QG6imMZDWFMYAAtH3xZ1KEvXDPFYP8hpLJOfgGyGV9MBZP4lbfmjeHLNiA1D9z
         YEX2WPznFM5qfj5RBB30gk2/JI/aO+ScvHOap9BSjwxRyqLAYBODsuiUxO4W1Q+9kpaC
         DLk/f6AkinyOOd2xkPLLYh28x8cB4LNTpensu21rJ04eGxQdEUZ1TwckHUD3ABoP3ApX
         y5oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329684; x=1797934484; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        b=jD2byuXOI0c9qbXnboNOtRZ/BmOJGu17QuAqw86DAMTG2s0/EJqpOeX+xz0Eu3AQpo
         4NWwSaKkctl7yftR09hHvUo/AIeQ0Tkr3wW4OaQgIbZWdS97G79y2zYjlQw4aOjYCSbK
         V7kR7ypxQUC5o2YJ2uqpOzYb+mWSM2qE6oyukAqWgtJxUZ0B6AsQf++f/0ie3wq43LC/
         aZ8jwtEHw4qzlkd3a33oIEYmKRH4JBCm6JGbtOkNAHfpeOxzGms1TmCgduwJhf05UZI6
         6QuQktt8d1sO1g/XjHJh1q1bNp8aAAF5SbP75+6TZ6QO2l/+xRxDur+Hxic8gwenMfLJ
         EVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329684; x=1797934484;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        b=CBR23Lbhyg6FwkOI5loO7FlK2ts0SlwR1KwpoHTVgRkwkr93RaWMuW9Fvi0hpM0kAQ
         9FMjqAezNpHo9dj1hn7wVM+jDpY3+e+ne2DdgyUEZaay7kDM6SLMCMPwJiisV+5JHeFe
         oMJjs4U0PjVrYbVbMRF4dHOmmk4Ooh/8NN8jXDe4sRg+j/mKUljDDLKgXyDeXZWqf621
         jyuqRao9GO3GSek9J8yTteH5j9mnH8dK6J+ZrMXXcz/8fZ+XPmrjDA2990Jo1V6rNek8
         fSmtQOMjUAe6xEY9lSdUBvuo6nq0OrEUZLQpXyTaY1aw8mCt2hex3ESyicykXrcOozOe
         PiNw==
X-Gm-Message-State: AB4q+uHKTP7EbypGgdbfoan9bgYLb/5oScehzFA/tXEQAQTTH1158aav
	ULXAB86e1VBuB071lPz9KP2JFMjSwK4/HMCvlpoMOZDP2bn48ppvb4qnlZ3t7I8JI49ADLxHKhu
	ryMhChXNi98VieeVuTJVYl0jl5xtZfKU=
X-Gm-Gg: AZFdTZfNy051b7TuBPbNA/AcXyqFFsXr1amTtbKrRFfUerkvA3O5lIHCMIxTFGa/Yy0
	GRZFeewOF3BM6taAteoalT+/G7u6QvR9Tz1WiSSRBBU+kslqef1lRhTVPAmlNKIttVYAkRtSdCZ
	v7xvnetvwRH3T+ENHRL3FFQfzvIEjUMlA3uoBVX/f364NViXkXTizWzuhA9BRFe6M9VrpfF9a+F
	whO/SXwrM42lG7+p+9PkcLv3Mbrz6YFLxtBnU70ddYMw6ofWclAeVOlieBfYCRaoyA8RKLzleAZ
	o4T/pB2BJZXd+Mwt6bAEvV2uFEfA3EWxBx4Vesjcaxi67aecejz/Hu0MK16EMAJMIYgVsUjUI0+
	O9cRvpAQswk1/Qoft8IJn7Dyc48TxRhwzG7Y/I/1npmzVJP7j1e5bm9nZCKoZCqGv0yPvDdCFil
	PP5U/mh01cZ30lTOHMp3dE4u9q6Y3tIO7wbk7wYV497+xrlhApgbsE1woyWXO22KYjpemd2glFf
	IYhMf3PJv0ay+QEXJt63fS2FARV3LlIU+QUYr8Tug==
X-Received: by 2002:a05:690c:6e85:b0:8b5:f36b:e10a with SMTP id
 00721157ae682-8b77767f617mr37886287b3.57.1797329684275; Tue, 15 Dec 2026
 02:14:44 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:43 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:16 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:15 -0800
In-Reply-To: <sashiko-outbox-267508@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-6-a301d5ab45d2@gmail.com> <sashiko-outbox-267508@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:43 -0800
X-Gm-Features: Aa3M54rGZG_26_WqT_R_Ac2HrKDddDc-I0FSwptw3a7qOy_yYHk9H-uBY5ZTSMY
Message-ID: <CAKb52UR2uXUoSd4dKheQk+DANktZjDkBoCa4Mhn4SJsFho_HXg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 6/6] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Should mt7620_get_base_stats() also populate rx/tx packets and bytes?

Thanks for catching the missing base statistics. I added the four
traffic counters using dev_get_tstats64(). A netlink client compared
them to RTM_GETLINK on a WE826-T2, including across a down/up cycle.
I did not run the full stats.py.

> Should checksum_errors be excluded from storage->rx_errors here?

I was wrong about the hardware passing bad packets to the stack
with the checker on. In v5 I traced the marked IPv4 UDP frames at
dev_sw_netstats_rx_add(). All twelve good frames reached that point,
and none of the six bad ones did. GDM1_RX_CERCNT rose by six.

In the updated code I kept the hardware errors in rx_errors, removed
rx-csum-bad and made RXCSUM control the GDM1 checker. With checking
on, three bad frames incremented rx_errors by three and none reached
AF_PACKET. With it off, all three reached AF_PACKET and UDP
InCsumErrors increased by three instead. In both runs the UDP socket
received six good packets and no bad ones.

Thanks,
Gleb
