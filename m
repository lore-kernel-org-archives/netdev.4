Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040173;
	b=vR7AZrcXyibd0NPcvDA1NxKp0hy2hZIO5cJKngrqs5kktKYFZS7X3ZvCYz7NlYScxX3k
	 iU+COryWfEPt4GPddHoRlp/NsSltnwLBL3bRisO8XRVf+FCdLgjRbit0za9hggMQaMMLU
	 KWXTKocb49SmjasAFvX9s/Z6tFGvhP89E06oSli8ARNfwMuiMfCuIWNFUubshBbGj1sAN
	 1wIYYSmR/lKI6pTpDF3Wiz9qBw6swlU8nLcrmny/CPZi892xDRcqhpYuwtuaXR66yTfQS
	 HuxHJZVk09AvS/zrhuGgE8pohmb6KT9GQRqNYTBzm8FTjURd1yMiD1axaBPIHYEWmlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
	b=3HJuA4kGgaoaQW6/itMc9GQ59fvFKy2uj1uNjsDxjfGiq/SrspU76465WwEOJIe6QjkU
	 WnOkwQ9s0r8YAjx1kWs1dPsGM5Ou7P1gemWF1Hi0iqE0NqJ5LEPd9RSgtsOvlaIv8cDio
	 Uopysx3Chs/yW2x1zDDEwqGGga6Sxw+uNU5fbqtWpTMrAPCK+qLJ8MFL0GINADcXOqnCF
	 rKtKnyMQDH+KmdF4veWAHuzNjwpWjxpmg59jf7C/hIcHqU/nVcOgW4aIQut0IJLl0i6hA
	 PJI38kId34oFISZm1smMI3HuIQbjkZAZ6gv6gnO6fe1Ve7vnu6EH8wFLK+6CE3w40DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="moJ8f/gu";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E603606A337
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E603606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moJ8f/gu
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso1055335a91.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040172; x=1798644972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=moJ8f/guMO2N3dPisEd2lIbI/5NMlieI3qHaByzDofRIeiKi4Zf4S8K4nWRMvJMbVA
         yhNwVK3t1dzM/uJEDfXBclEB4CvhWobrFvMPU1ZKbq9z7z6cq5PAdMhHBWTf2DQExx+b
         NVV7Tbu6RwPSjo9UG5dbVMecM22dYzWmgB0GVN+8R3dMd0DlsMl1JY3Y4/FGNOEvl+4f
         bcaUj1NTvIem0aTBpPSYNp3Fy3iHnjMHz5qZsQ6ycGM5tJE/Iao9rEsi3CrxBTly4JRK
         a1+SGtPvmwBs8HB7bttHf8IhRL8Qv7Fn4z217Og4uuPzAmimnokIIBIl9jCBoAZTb96w
         VzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040172; x=1798644972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=Hmr6h/gtKsS0AVlSJFJP9nS2rnllhETiId4BsnMWcOiK139fS6hxO3BwSEqlvV9VxN
         cNJ3+clbz0/UfeWczw+sz6/oVhFdv/C1I/QD9NYKD7/06Q9hJr2NEdrzs93kB7zWcNhM
         Z4EHJnkCnupnWBQyLjKTtVPU4k1Tzf0kEW98Q/TmDVesyHfhvLcYpdm9MbMAi7IDRkF8
         jsJ3f6VnpwbmoI3VjgOSfYTgqCgghvY3t4RYkW8fExInbUkrqZmyLL2tM68hhvLpCNL6
         Kqzf7O6aetSUKehwiMthC7GePNVK2hb6ZWLseN/J7ug9ZFqdgomfRBXKThWQPyOidIps
         DxCQ==
X-Forwarded-Encrypted: i=1; AL+hErE2RL8HBIfDnmy+vcZD6z8hJwfoy00IR7K8fsQCyjT+jociHdX40kd22wJ2Ge0+T/5eCykLzQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfiynInZ/lWgfegAq+CmtsAJjNedh4HdbQb9gty1X3TC0e1KA+
	irX2IzpjZLxVsE/7P8J2HYBf90gtj3Yy6HJsBlIirfhYLXzKj5pvDCSQ
X-Gm-Gg: AZFdTZe21DRRTm07OThnkbxDq9nAd7W7Xm3twV6rTQA3OXVhVvMxMwKeCvAY9SXVi97
	7UHdjToVj/KMNxIjusRxs8c5W8H2xBG/OBPaWC6nXJ0QDGqLDG4d6xZllyuwIZUvBLToU+cg8RQ
	orKCq6ESSadmRChQiouaxocHclZMVK3qh7/5b6wcjCYKUuTdqo91FdqwvW3kg0r84mMEwBwCaW+
	PHcB9V7DVVcEg8RTpyy62q0CqCm5zNxIRP50sXtLT8fyjoShRqooXrQBUrM4nsBF6puiX4otwYy
	7FmVdZ3qg/Xtq9sZtPDOlcg9SwMfoaSUbyUZiJWlWCP9tzLqyVhKbWs7RQamixYcpWC7TwlafWm
	ikUKd+rlkY9K/JjxkWcq7M0w11ysxfdijdobFvo+l0QwHwuCVJfrYzbinO4SyWyb9iTWCjJ8HQY
	/o6ssDlc1uqOFvQe4W4BmRo9Usi7iRT3uETgKVnEVVfdCL9fmMdF3qtZ0l9U+kQerqrTW/s8O0l
	1m23hvSUEYLLzNPMUHAnOdt/kfWyQ/XPqk/ze25BYPMF5GOSqQ9LD3j/3//1arbw4GJvNOQWTJV
	YUriCW0GKYxbWTrBFtebbThv0H9xSu10kGOvUYGkeDpa298vJNlU3FUi
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr4388062a91.43.1798040171652;
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
Received: from thinkbook14g7-arch.lan ([2408:823c:2e13:bc80::333])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm18131618a91.17.2026.12.23.07.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
From: Liu Changjie <liuchangjie1228@gmail.com>
To: hal.feng@starfivetech.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mkl@pengutronix.de,
	mailhol.vincent@wanadoo.fr,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	p.zabel@pengutronix.de,
	palmer@dabbelt.com,
	paul.walmsley@sifive.com,
	aou@eecs.berkeley.edu,
	emil.renner.berthing@canonical.com,
	william.qiu@starfivetech.com,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Date: Wed, 23 Dec 2026 23:35:50 +0800
Message-ID: <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20240922145151.130999-1-hal.feng@starfivetech.com>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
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

Hi Hal,

On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> Note that the CAN FD license for JH7110 has expired, so JH7110 only
> supports CAN CC now.

Which license expired, and when? Does that affect the use of CAN FD on
JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
upstream driver?

The JH7110 datasheet revision history [1] mentions partial CAN FD
support. Are there any hardware limitations or errata affecting CAN FD
or bit rate switching (BRS)?

I tested a modified version of the v2 driver on a VisionFive 2 using a
test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
channels of a ZLG USBCANFD-200U.

Both controllers sent and received CAN FD frames at a nominal bit rate
of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
BRS on and off, the receiver reported the correct flag in both
directions. I didn't measure bit widths on the wire.

All 200,000 frames matched across five concurrent tests, including one
with both data bit rates set to 4 Mbit/s.

Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
Writing TSNEXT and TSONE separately fixed the stall in my driver.

Are you or William working on v3? If so, I can test it. If not, may I
pick up the series, address the review comments and post v3 to
linux-can? I'd retain William's authorship and limit JH7110 support to
Classical CAN until these questions are resolved.

[1] https://doc-en.rvspace.org/JH7110/PDF/JH7110_DS.pdf#page=3

Best regards,
Liu Changjie
