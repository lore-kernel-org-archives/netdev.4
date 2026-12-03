Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301708;
	b=eFLLspQFwWxcaO28Z0KJ/l3U8YRdqdok2GZjPco1IdClfZ8LqmKfpurlicGofElkvmpc
	 ck47iSuu+h939A9CBg50/rqx2eGt7WPUdcj1kXLyyF7LZur/BCUnPa/6EZLrKsA9Iu9RW
	 7nQq+AIfWmr+ITSs0FnvhNYcDx4gs1WsKu0dvU8BT2VZntg5dXPN1CN+OxA7SmvCA8R4N
	 zUWExonEZ/pYK6SpShAxvsiJPQnEPRpnxF363Mu7yRMwqcdkc16nrBpe3YiI+QGoiHABN
	 W+qY9ChAy+XANGOvFX/Qv8reVbIJbafERzE+6qXR0GwK03XtJztgNdmlkN0L8vY1WGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qg8Xxdc2vjL1yOgI64jjYW4H+o6wdVuqC877RawNie8=;
	b=1xGcZWXh9LasqL+8Fud0WJ67C/smsjOkuwiNtUh8ZjPJJBFEL5vTr66gqx8njnqRb59j
	 O8+5nl3VqoDHGTaahAlPMxzCbFFVszuFWgIN4jY9iBNp1NaXrHF3hS7fDI+5yh49ZhbYJ
	 POuv5L8rmBh3r6EhP3faNvT7YpB7ht9D1kQ9ktgHd5e1QQKG60DgjuBW8Q20ZFr83I0e/
	 ZDt1wNY8GEJR1EN22iN8jJ71NzZ+DW0vztGFg5PGxCzhSPZ/E2X0gBxU/GsY4rQL/Rsfb
	 9CikhPKekJ3TDUCUlFRcZQzrZkKDFdh52LGS9/qha+t/nWsLYe5ef19E3H11pdtriPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNO9yJ2J;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BE6606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNO9yJ2J
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so3657962a12.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301706; x=1796906506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qg8Xxdc2vjL1yOgI64jjYW4H+o6wdVuqC877RawNie8=;
        b=PNO9yJ2JxXRQYVS29wbBoPSeK/R9GolazUPlHJ6j4W+I3BxPZJjV8LW5K0TMtD2i6b
         7LKGXnawPx9CJpQPxSh3E2Zja2EMvV+tQ4Tp5KwVpGlXj+gCp57pN812Vu++1g4Cr80G
         XMNp44qD3CR+8tga1vOi4Fn8rcBdEZ3NIz4JTyhiz5cPKF0QuX36HG5hjcvEGmLD52zo
         LCrLlAakZDpJ/bUIUg1kwo0aEy21euA0zh7wIGFz2qxFSok7CXQipK18CG942JBZccSY
         AXCXiir2JHL73sAhUbe9NwC+5B6bu8EJLd+dyaxv1QA7qXtz1D4BCN6fWRUwElNzvDSJ
         LvaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301706; x=1796906506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qg8Xxdc2vjL1yOgI64jjYW4H+o6wdVuqC877RawNie8=;
        b=YpcGae8NM6kywCMUyP4bF3wOUPXENu9McaY1PdL1cdjZaPD5ROV6M8RNWGe4gcSMLr
         4A0cN5cTtJI1a2nQcmB4p6Bl5eRWicsMXbV1pdVxMEugNT5osAJVrTkP0hJYp4SF5UMN
         XObvNGxRtFeE9IQnilYJRsMVZX68RMlB3w35aIS0AmKJwS3vXUj4gwzFwoCDh+1szvoE
         r+49b0EZ271AiOlVDYH3FH1ooML2iWYAxly1sYllZJLfvGbNCdx43PG6mVX7r9Q5NtGc
         Z0wp9kfiMy8V+lLxuSivNWfdQaOYIEY93XUMGc65rmRXSCLOec3gt9RiyNOYqY7pS+Wv
         xh3w==
X-Gm-Message-State: APuU4Z/S0VG30uytqbbr9MNl541Mrpz1OcaDcs56XwHvSTVJk53dSGLw
	8YsbBOjO9fe628fNo1NN95+2pMt5pkbat9vKGhqGFIx+8BPyLoUZxjiE
X-Gm-Gg: AZFdTZf2jhpG36WBKYYelp6wCJbtEPZwUdKOrmasM8a0YXUz5yCH0Wwd2kNLDrBVdp0
	H5zimAcUtbyzx3V7hgtK+hUeZaEod6or4nK4wSejUyeFF0MHDk/9JERtctWcC6ZqlwYgleIG/Xq
	8i9gg7NNiAEqMuRmx2Gs8emqy8k54gtbvmWtQrwHvdzyM6UTmntEZVfz/JC6AqGbw+jGaWF+3pr
	Vr1gq0umZDC1c+cHKIzSV+a+eUTJv375PIt07DW1E7fSkmK7PWinA+cbyHdQLNIkVS9yCn1bM9A
	Q0KWxNOwV8USjhHALDEFjulrr7NiZHs0jCA5KtxLG2DjGDHBL9R/oZA0LgNDYEwMlSCqmgj8PT8
	/LkMT32TM2JWB6DtQRoxGZPLWGn1NDiz5Ja+WoyaVxE3NHX8b+e1Et8brTSFUtTNwiHKt6xfase
	qOiaX9VlgBOlldGETgLcXqaUz5fRCnEsuzKpZaV/d3YFVJTQu5nhcCPoPPgonwXNefrjoh7DPT4
	vXBtraYlFGk3rA3Yjpy0Im8TdNqW4N09+717YXaRevk8h+6y3QS2VqIbwr4IHyfJuCukvErMJI6
	sZycPE0fj0gARovXZ/ncKOQ5nyJ5U3Fsqrbh6gZPHHyiYjiz+XZcOlc=
X-Received: by 2002:a05:6402:c6d0:20b0:6bc:4863:5712 with SMTP id 4fb4d7f45d1cf-6bc48635bd6mr4411508a12.21.1796301705580;
        Thu, 03 Dec 2026 04:41:45 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1687063a12.10.2026.12.03.04.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:41:44 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used
Date: Thu,  3 Dec 2026 13:39:41 +0100
Message-ID: <20261203123941.216702-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1035afed-85d9-4a23-9a60-894a51e472a6@broadcom.com>
References: <1035afed-85d9-4a23-9a60-894a51e472a6@broadcom.com>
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

Hi Florian,

> Just a nit, and only if Sashiko requires you to respin: there is a 
> disabled encoding with the value 0b11 which would be more appropriate 
> for a disabled port than leave it to GPHY4, but that would be a 
> potential behavioral change, potentially a subsequent change?

Agreed. Writing 0b11 would change the crossbar setting, which this fix
leaves alone when port 7 has no mode, so I would keep it out of this
fix; it can be a separate change for net-next.

Thanks for the review.

Kordian
