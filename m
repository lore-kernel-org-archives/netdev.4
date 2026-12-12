Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079772;
	b=gmH29KZ/WB3351qF3bQLffm2hzikWThqQO69mg6Ag9O8N7W4s1Pxmdy9QryseJQOzVLR
	 9V8TvI1FEYQltcj62JKD9rN37d+hFPrgNq1TuCqDqTcHrnGqfDa0e0HdltJZO7aSMw6hF
	 XijztRURaVDBbnuIejl8oHZ1H/ApI+s9eE1CE9WO19nohYzKp0Q0TL0j24DPQa7dqwZWf
	 6TfI9ygyerDNu/m7kqojovE4DrT2FuZ7D4DvkgFMlvSZidSr0w40khFrGVJQKDIkQ7YmT
	 wNAbmE3pxYi7Nlzao8LCwGRfeFP3sDYeboQvuX3BYr7DwbfnWhI0Fc8NSPHzTflq/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
	b=PzN8yVtip8+N9VmNdRr1B6pyJFSX6K+CdLnf83vgHB0uiVW4Cbhzo5lNWmZ3Hl+lnSZ8
	 tyG1GWYiQb0LCx3WFissoy/cPCv6IMDaO9wT2/6NitIYJJV/zBImHdEpG6TL0bRVnqXIq
	 CUsmnkktXPHoPmn9Qvgme0+coVU1/rhZLQI1fAy8UGGR6xXAOF/frC7jqbEMwKfdc7Kd7
	 EZrN92uzME2+FzM5tFitHbYiTfZ4zJGqFuDtj/7CLz4jEzl+HT6Ljl2g60b31klNUBBJo
	 dmU+PIzR7tIXxmHquU/45UG85orpgArc8jZN+AaIF+wpWLsZpBGxzhSSuyBf5aScXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOec3Vn9;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF4D606A336
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF4D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOec3Vn9
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so341087966b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079770; x=1797684570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
        b=YOec3Vn9T6VPV5hgZ4H1VCa554bk4EzEFJpAOfrHS/RoogccwhotPdk0yKGZwZMGE8
         dcd25II4g3Ryd2orXLFqYON2+tbqnUXcUdksw+WtSJATT8SEUPzhmOQ9/Oot0dI7IFMD
         Iy03jE3A1KlCs26VeSyOKjRy1RCjo2HxAjnaGbPLgIs92Pewcs1Q6l+EpeCcQJmt95Sj
         Zu2nnt5Ugwo33Sxr33wKjXod6l96gY/m2c6dREP0Ep7tp5ZLvDNaQ9dfaq6Xd2KSGxVN
         C3V/f5hleNb32l2gorlL7hYanpwpnuTu9qZQNJIkuesFWsXyoMNv4OLYizjQQhfoPuVO
         0rUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079770; x=1797684570;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
        b=A71qXLkiKwBco8YRE8PsDICradMEsJL5otzdJ2KJVmm5le+0eQEp68gmPhe+XUB8jH
         2JoTPu+CHBaDGeALXZu8pMLKUppdi8KqUqQ49JeRrmPeiwyfNUwCZbb5rkTZ+hhShRUC
         eH/sA2acWX8yHQDKolch/1jyFF8hHhM2HD8iUcN2qIhnVbergf27oSsxq/pld901Lf4H
         nmkmeZ05LkXNGEPj6vdA+Dl0CvNFf19mZBuDCUxVF9RJZbjK55V4gxe7MSvXY05yydCU
         ZQmvG4i90v7JFfhokffdCRf8dUZwLsWEzNCvKWT46Mxyf3GeFI+ptleme73cDETOl9KD
         rtnw==
X-Gm-Message-State: APuU4Z9DIkBrkRKt9TcP6OYNflMxVOTNMbAa0tSfvKzY7eOwExvl7xe+
	RpLhFifsF5LRVcfgaa9XEbRtNHt4ryzdz/PzqMZgwYrlwRTJy1USty34
X-Gm-Gg: AZFdTZdP9U31yFdi/BLk3sz7rrq/oPdJGO+LCEmbx6iJb7pp4Gud/W/lXZxXYAyM9Ze
	ekutioKCnWPmW3+uFlHjEER6aoxCAQlIioJsCG0dpO46ZGY+ZOtWUFkT08VYHmfw2DlUsYwFFGQ
	zwcE0J554XnRQ1DY+0hvnq9XfpoJkyEioQJGpkjOq9PWbjzLQbbdTMhogHQFYuYmpdJOBr7tq16
	0IkQZNw/MypGPbd08ICH216IbnavK4jCadVLphjIMXtQj591QlHq1DaqsLTkE3aUYodXgEqlxFn
	/aRZcGLUrZYBACJq2TFxcHCA7l9zpOxWlyerj6euDKBbpwDZ0whUn8LYdtzhLW+9VRWISIzNKNZ
	Dri0Q/qDDHvJa7fOzpkkHNaXNULmO4O5o9Z+fy5ZxNA5UwLjwV+oHbNo77Gx9vzEiyNwObz/u/z
	vVtFLHId8H6+7ilAByPMvCmfJAJHGWBn9wyW+ypjAB5EOs1o0UrVgE/+62YKlHRfRIH+kh5YY9+
	+gx1zaTUaV9/jOdPfN7fyt4TEu+UDCVnrcnn9yZgPyDVQ25tAb1E5mRNnmwWHL/FlwWr+ge7TiI
	a4ucgphcr6sMQmiloqvltR91GrFv2OScj9JFpT3qWFYtrxOQrT69wC9T2Xr87Tl6+7bDjpavBQ=
	=
X-Received: by 2002:a17:907:394d:b0:c55:9a54:405a with SMTP id a640c23a62f3a-c55f39d70e3mr55266366b.40.1797079770034;
        Sat, 12 Dec 2026 04:49:30 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aad925sm185712366b.53.2026.12.12.04.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Sat, 12 Dec 2026 13:49:25 +0100
Message-ID: <20261212124926.1492672-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-262109@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <sashiko-outbox-262109@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can reg and sts be used uninitialized here if b53_read32() or b53_read16()
> fails?

Yes. In v3 b53_serdes_53134_config() checks the return value of the
DETECT2P5_CTRL read/write and of the status read in the PLL lock loop
and returns the error.

Wadim
