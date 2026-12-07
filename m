Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680709;
	b=4im6Yq//exvBI9yv7YsTl2HAtK30D2AWRikCLl28i/fyRokN2f6vxQvRDmM5NXw1acCE
	 fiek72duFJWqPJJKnxmAdVmLu/tpJly9L+uqOyjVuxRXGIw9zHkLLMpXfDXgUWJd/g8D8
	 HtpAb0bOo5LeWCeRMabpEaJd+GYO9xoYAJp8ZGaN8OEK+6ZB4SOXqFd57jXlYk09Cn/4G
	 T2eLhM2czXsJqLx6SJ4GXhvi59W9ZnqyzdNTnma96sWu8RAi3u/tAv7+szbmtZcWlAWYf
	 LyufNZ3HxDapZBko0R3XVmXq5Kte5k99eksuC54JBWYn+4YY7kGWgeuZau+zTGx5vzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
	b=zE9dUrf5MT8glM3g7P8klRYZCmYqsP3Ld9EURIp12ryfsQPKQDm6hINeJ/Am47Qad6H9
	 i0KGw5gBrabDq58QwVwZKAqomWxZGVHrGe1G3Wgrt6pLRn63raq21NEY5hSbnKPx6O2Ev
	 r9MrJhtoGiw+U7tTD3WUdizHhzHhuioApS90FR/u37JuIzUg/Gf6MF7mW+scZ10Gz1ZxF
	 vVB3l9AmuZCY0oC5wXXsZsR6DNhrZfuqYS6cPKJBnKOEqM1bbDYnvTL08McTSkhjlulZK
	 YdxGO0JqPVVyDVPrdxg5jdQm3A8HCcg9LbywOOa7Z2gJ4DTOTwNPpa/8NIMqAn/xnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiGg57lY;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D03606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D03606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiGg57lY
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1744636f8f.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680708; x=1797285508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=hiGg57lYi3cTuQUKzYiGFxq1sbVqSL3b8LU+jiGBCv60KPyNcbtS2DOMfplTApDuOm
         slLN0NsfYI5MJ+AnDqSXgw27AkXut5El1uwvZsYZ0Oh+9cOQMOPOc5OD3oAM910X7pcT
         348mhKvaF9XBHQkb2P57xJ+xTeOzvAs5X8PI3qBk17qdBa5QjYjjibfirHiYrTx3VHiJ
         qxM4J57fEbHIEjNuak699b4ne2tPRmNbBBdNlX32lmx9xjmsMWWqaERjIXXWQ0vYTfw9
         x1VXFKeg9CqfYcWZpq0nfBRXvnA4a7SfvP0f5C920AnVDUhlDGoR80/qpfrSSKf3Bw/j
         egdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680708; x=1797285508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=oL0KeFcGr2AkQHpm9nf5oLB7Yn7K/NtCGtFOZbFU7kVnfKD3L63w8cDN+I2pMVUBn5
         Fm/Cbaf8YJmgSDZH40IIfq8h/FAx/NUBAPfU+Fco5i1egeAMMv0+APvueICO1mwlCVeL
         l4qE5WXnqQqHSh9NiwKyQcxVuhicx6LMlJE3qA+1nYEcQEi9u8BX2D75nb+ZOw1i207L
         vd0gMhWIo8mA3bh0A1zdbGM+kr3v+wx5GqfQ/BV2r51ZWG+nWUCo+K+qCFyXVo7edJzV
         5hx2RQRkF3yV3N64rc/yBEo+xqHRIwIwKFegOwTVnAae3rEnqvr9VU9y9gah6mgCSxR3
         QDlQ==
X-Gm-Message-State: AB4q+uHl91FfzWl1cVbRfdHRBoiS7frRbog79nY2qfcr9yt4URVyBIA0
	HW4/ETueVszYnw8iczvHpJqEzlLRAShv8Ds2DVJ2h4m4o4O/5G0GMara
X-Gm-Gg: AZFdTZcEU26/moSGtT5JOJrSHzSotaYrn4ElMCSbmVpREgnsqbVPdcTWqE7v1txyKaw
	JhpCP3Q64oDaL3rOu4juG9b4OMcPTPralyC/fgH2bef6eQ/Uumlv0IEPL7+FAjPAW+JMJWf8qqN
	vl90p4dOP+8sQilRiNOt3nfRxslVl5qlja1R0wa5g7M+3+3rUogdnV2T12+d3QKLnxN2TBPNyQZ
	0AByvyKsBDph7uXIg5muK8msRo8kmrK8GVKkvrpDjQBtuEg45J+dIx93DHbjfeJMLkCNcdv6DrZ
	NP9zXU+zYqZgB34s3Xx/hyt/lmF0og4Zx9flS1ow3sWP1x5Y6DeklBt8plhaHH+bZB/eb8NtStb
	7Aai5qPl5A6Ld/UaOTuYFp5OuDeiDCriZ1ptraxQFFRUp8ULh085o6kb0PZD3+87dU0wke7Utah
	37jY8O8a/jde3Bn79uOaIqzRMC3ikqm+2AqR1gK1kMddf/MdONHmVy6d/8dd0eWe9Z9EnZTMP3p
	vcJeNHznk5guI4RIquJF348G5IFbSUjaNthZlluS/GhdZoOUtiOXtMY+FpJZLm9WHcGioMrWP+0
	13glfqRTiCldMz2DAkETF37tYw==
X-Received: by 2002:a05:6000:4541:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4d1ec44a416mr16953848f8f.48.1796680707804;
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25803014f8f.55.2026.12.07.13.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Mon,  7 Dec 2026 22:58:22 +0100
Message-ID: <20261207215823.61045-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-sagging-clarify-6be52e1684f7@spud>
References: <20261206193516.136771-1-wafgo01@gmail.com> <20261206193516.136771-2-wafgo01@gmail.com> <20261207-sagging-clarify-6be52e1684f7@spud>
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

Hi Conor,

On Mon, Dec 07, 2026 at 08:20:25PM +0000, Conor Dooley wrote:
> Not too keen on the familial compatible here, without any soc-specific
> ones because it seems like they have different features depending on
> device? At least, that's the only logic explanation I can come up with
> for why the number of interrupts varies.

My wording was bad. BCM47622 is a real SoC, and BCM6755 is a variant of
it with the same block (the Broadcom SDK builds the RT-AX56U as a 947622
board). The number of interrupts does not vary, minItems: 2 was only
because the driver uses two. v3 makes all 6 required.

> These descriptions are odd. Why are the inputs to this device named
> after the output port for the controller? Why are they not named after
> their functions, like I assume WoL is?

They have no fixed function. SYSTEMPORT has an internal interrupt router
and software selects which DMA events go to which INTRL2 output. Only
WoL is fixed. In v3 I describe them as "interrupt router output N" and
keep the intrl2-N names. Is this OK for you?

Thanks,
Wadim
