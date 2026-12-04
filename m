Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418377;
	b=h9qlrttrUnJl2BgPMxA9chrkl1IZ8KU1g5Vk5vymKtrHjCqO9/O7sV/n2jBAUurufyhr
	 na7l6Z7/24qlQmaZFtxi8VQkxH+0KarWHdymDuU4F2vC5vttWl5JLylo7AZo0r8JueADX
	 qVsJOG5w45r753hW8dkEUUkQXGgGTe4OLZDDDCadA2EEW8RSbdyV3dT/QB48cP7qPUOyq
	 rwkgngFFXuAaMOb6JljjBAIz6C99ccZT5jsIH6yW+QXwKtnYdhT40xdRvF5sSZ8grl/1D
	 9tZwffmAY5obO+KV7NcUw0avh7G8fVeoPlB/AkNjTb5zKKl/+0tufhTolrcyfiasrBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HpjWrkiVhGt1cbYsy24rpFnrICm096sb99CjPSWTo8=;
	b=2WklRr0VZ7wiSlOzRrooJfGIAspTj1cX8HAkvau+pvk/mkkPUvTCi1uQeNVJ7k5WcD99
	 vYjo2BccJLryGcySY2BCHcIJaI2vbIzvSunzxcdpVdEbJv5oHOwoe0/zYWU2qMyn7Ctd8
	 d4v71VhARwfcSBJgEGnjSDIqe8CV7WZM1URdbwXJTAQzQJS9q+XVYYOeR8vsF2iZqfQji
	 NWYpoby1Pl9WD/1Fbj96gpylN6HezUAM/mwo87tLcKjtCKWEkwMR7fi70vZd73bHMd6+y
	 JB/tKmV6jLaJcmy82HfdXkXji81qQLSXw12/9NENmzEC7YZcO4LNDJ19mKWjzS3uF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ed/bzmXT";
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937D6606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 21:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937D6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed/bzmXT
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3affe51d18aso11905361fa.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 13:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418376; x=1797023176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HpjWrkiVhGt1cbYsy24rpFnrICm096sb99CjPSWTo8=;
        b=Ed/bzmXT/tjvJ7o17lxme20JVRzjkmGJaAwBAYZcwRjC4bz7TCIXmfgULBkj93WQvm
         1VZ8NaVHOmpanJy0/5F/n+7eCavjNnljL46Ld5VYMYpTOAuNAnjtrUGqJVLjIMwIGf2Q
         SDGr1sNHi0LVPinWLpJ54s/D1EgkGmBUVDeYaM4udf2K5Ej/jSUtyYCpF8i3/bVDKbja
         yfj4b5xLvkmvYlg5yT2PvJtfgnj3TfbHOVNu9ORZRHADLegeB+VKP875kHOYmx6r1Gob
         ZWljKfFBhnerarZ9Vha8++KiY+bLcfCXuTPLbznP+eZ8H+WEro56H97BiFRQi33rTaxf
         ZBVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418376; x=1797023176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HpjWrkiVhGt1cbYsy24rpFnrICm096sb99CjPSWTo8=;
        b=KdCnRRryvaW5a/BLqj9jXOg8b3IVX0oxudUqRZ4zbQ+XxRfufTp4ewFWf/1eyS95/U
         sO4KgKGpw+ByjvMegJR1neWmolA8G9EKbHNudjMU2E0L3XD08csFlxBuTIzG2eokvdnK
         dl4fT6QAvYJQNhQIHVGOO/XiTKw5juuudZ4/1WM9XemntzKdoCwnEjOwwPU2czaJsWPE
         ivFvMQ1llKOHQ/gZqVC2MR/22GcbeUG5ub75WYdIYwnBmbfQSL1r9h/3m/kPgHo3lEA0
         Dh4uFRkJwj5E21zKBMUEnmCW1qxzzzR9Com8oINQGYKS48ePbwpMeqVoGYFjnd2VAzH8
         cLGA==
X-Forwarded-Encrypted: i=1; AL+hErGVG0xIMBinczL3StSO8T+hIeh/FqbLpecjHnPnsFzKoqj+GMwIKWl/POGOs3FxKG/CL6EKq7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z82sPdUM6kF9xIZbOE6aE2M6dpMQaQ670xlK0OpMPh39nTiy5Oj
	iUij7avpwQKXO/EgIO19cT+8ReQJRU5qj3J5zypRYgh5WgSB1JWwEpMj
X-Gm-Gg: AZFdTZf3MuLONdcWFX8FUm6nDSgFhuyLPrgra4lUco/AwLef0mzNgJfhu/oPl3p/ET+
	ye7C/JeIZ/RGLH+5t9N/JA0ADDtxkD5mbzSfcRgJME9JpZRX3T0Z8x5erpcSMwW8P+BDo4wInl4
	cq+H1nrqCnKwNGDL/YY7Tfp7V/u4u72Ax/g0UegEiBkZ5Nl/nVZG1mENqEVC7gAomrbPMWn69/+
	uKzqGszYz03kTYBq9IgqxcgJ7SSdeCwMZYMzcam1roWmkoq/tK0BTcJzo1tLObrKT905/t6qFBU
	UEOmH5LpK35xXhbC/DDC/V2UXKZmuEgIfeDLj8W6ZTOjaQVWQoDlOsfQglab2klcmm8E2cSRrT3
	ZQ2Z9mF9e9Wf75934qkFHbNImuPIRH6NKrfqpBuMgAeJRtcVGvsNFTEDEYFGMiuUlojB6aGIW0u
	QS7LsAj/rsb3qywvLQWeyLtlGfyXIG7wrccbXGeQiB0tAuOkgvQcd1rIQqreFye+jcjnjiOwx8Q
	uI7yFL9TtMzvImcpFM4n8vJIw+gHyHCT0HzvhVBImoPcFzkdzvffh7Y2g9eewfQWAKkLX0Z1fFH
	7ak11aBn9TT/t5A7CsrlBKcgUYO95D3NaiXxa1Utvfms6mXl08fq9Wa52V0VIISUTu3lUIfDcTx
	aINXq638n5tj4czoKq1jkY2Tksdj86nUaW4wGdSlorxl1A5NRrbJUFLz1V5b+Li4KKtUHg+VSAJ
	gLlnM1dPxljYACF1jcjG6T1Ru1c6jEL/o=
X-Received: by 2002:a05:651c:1992:b0:3ae:8776:85b0 with SMTP id 38308e7fff4ca-3b003f496damr8594281fa.0.1796418375492;
        Fri, 04 Dec 2026 13:06:15 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb21sm11144921fa.32.2026.12.04.13.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:06:15 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Fri,  4 Dec 2026 23:06:06 +0200
Message-ID: <20261204210606.534656-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179640638895.3146.13536976927342826919@kernel.org>
References: <20261203170532.3598521-1-gabin278@gmail.com> <179640638895.3146.13536976927342826919@kernel.org>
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

On Fri, 04 Dec 2026 17:46:28 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On SMD, a packet held during probe can now be lost, and
>   nothing logs it.

Agreed. Before this patch SMD left such a packet in the FIFO, and
qcom_smd_announce_create() delivered it right after probe, so SMD
doesn't need the hold and only gains this failure case. In v2,
qcom_smd_qrtr_post_held() checks the return value, counts posted and
dropped packets, and warns when a held packet is dropped. The commit
message now says that SMD holds the packet instead of leaving it in
the FIFO.

> - [Medium] While drvdata is NULL, the remote can fill the held queue
>   without limit.

Agreed. In my tests at most 3 packets were held (the modem's HELLO and
two NEW_SERVER). v2 caps the queue at 32 packets. Once it is full,
the callback returns -EAGAIN, so SMD leaves the rest in the FIFO and
GLINK drops them, both as before the patch. The cap also bounds the
time spent posting under the lock. I kept the posting under the lock
so the held packets stay ahead of later ones; the callback already
runs in hard IRQ context on both SMD and GLINK.

pw-bot: cr
