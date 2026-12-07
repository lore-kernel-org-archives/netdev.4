Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608462;
	b=3yFAmNqUWf8uiD11E3gQ9/2ahBEYvkqwOWcTmEIrSI3Auuh5fDuXrExpCEMU+wkMyG4n
	 7rhvOYcKlmkLXiduKGp+ha29JPaE+ADtBgVRCeyn+TK9CqkxEqS0TCnP1xOVBTXKH7OGF
	 CgV1XwXwaC5yn5T4TDvJaShxnNbGBmHnDUN7J04PXfPY/otg+Zyn3j5QYdUWiOOPy1wUN
	 plQWNT1xIgWP8r5G/QqKiOzjhaDWhJMca59tw9AWqp6UO3jLkwZXGg2kOd5sHRrZfkTS0
	 44IoUPuju/xC4EbaiZ4gHMsWNIzRueeBRZFWIrfMKcjoYcqIUKaktvl510jebrJ2gOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
	b=iO3jFMtIWKlLnpnjI/9w55DJk27NYG4R9c+a5y3X4TnuFP8nIDdvWFyd+nosndjh1Osr
	 dmC/4EKBtKDTqGwauHpPfXY+uwMfwKrvdsB0ooMs1m2cOtaxDt/11XkPrCEIum9lHDxtY
	 8Djeg8NQyVv1x+796KhEUKZiDxDJRFSBefGc5ek/Z58gsSNWQLLMLa74uthQBXjJw5cR+
	 EuCr+8dmY/QWF2Z3uqK1icOnkeSwKrUcgL5K+hq1vbF6Zq8BxbFviyvtdx9C/VGUUEqvl
	 LERmUgQbM0qtTYVq3OW6TKZW1Rsqha7yN72NPbz+rqJvHgeCspk6A7a6oJwULPBbkyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYYmcL3f;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3004F606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 01:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3004F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYYmcL3f
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so18609875e9.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 17:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608461; x=1797213261; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
        b=vYYmcL3fXyS8w1ycpR7vnuXLp26WyO7y16lugF+r88NNT3+RhPWO+Vd5Tnz/3hYR7z
         XKNXeL1678ezjFSUjCGqfiwZM4gLTnLZTqntNp8UsifeiMUbJIk30G43zDVghQr9JgzJ
         5XtLWCCKvWyE+l88K0fvu6OmP6YLXWbEAlgWeDKwm1T9g4ZiOC1MaCxKgE+0U25Mvh31
         qdqVopx1KdO6mPPpILZnxD8SBefuPZl1Peu33tlN66CDlvQx0mFk7RHsnXhAj8o1/WzW
         0L02LCPrT+SPDVqTbOk0Jx5e7AUfgSX79za6hy0a+j+5cafLfSYRqosqe5MOn+zkeAFr
         /H1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608461; x=1797213261;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
        b=MgNzbCPQVqyFi6FC4s/L+kug47hJ8Twbu8OolDFX0livU7haeb3H6fPHrokg60cLxv
         2Odiii2n/IRmVinY57sa9RC993vrooCTg8eRlkE/Ou3T9BKHnj3Hh6jEVksiO1s+8t+v
         iO5Ij0VWmh9cq7WSFLGPCC+sWyzzlKI882yRYTlBicwz/CR+dw05ATARJ7g81Q5F9veo
         vaksjOA1bJ2QfyS1uvYhjtTClWmLYLVsRc5Nv7q2Tbak2mmrJ8aDSezWDzNCZN9BG9UC
         SnKr8+wko4FM8HxyHSh/Kx2Hih2gLO+KYoCN9xg0+lMN6lujSej/z7QGcjGpFO3s3rPG
         23dw==
X-Forwarded-Encrypted: i=1; AL+hErHnP9dSoyp9DtXCVt3fEIW/xAbNOP57ZjnuhTBxiIPrL03qI9PG3IR/SLz/deBVYJAOQPEk2ko=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Oz3ud2B/meVXLDt1vgw5npg55YXs7HB87iAfZ9kFeK2k3kxyk
	oUGxLrTLFTXuui79YxfssKihkeZA2z1oIlx8i/309qWy2zlE8WxmiwJV
X-Gm-Gg: AZFdTZdKm/pJNYICK2GJa6YQgZ/6C+W8TUfariVIliN3l8F2FmOFKCWxYnWTO++H8rM
	U6IQYD1yI9BOwUy0drew8dAYFYwhGFV8cg4YpkOwLOQ7RpX4IbBDmo0dwYDR9mBWbPEi9TtX4En
	7YDjVBF2IUA7b+kASzIvQxBPZDbiw4dhkml4pLPwkKA5zux4Hu9U89ZrfwImNtCF73TWLnBV70s
	s2RcbzNXdwq8x4VLnMLsDjU+bWmh8tVB2jr+CjHT7DaUGp/BJs/ZkaG3ey34jngpVo8L/unEawM
	Yj3r6sxTXghwRp/OmGZjSz7YRjk8XnS3TLnDEsgxnTmb4wsPhkF7e6TEyplepLAX00fiTiiL1BT
	++P6MBe5fOPYNzNxUq43wjO8DAqaZG43GZvfomtVJOp1WHqvKrOIe2U6a8M+/V464IOZCjjpxdq
	HejIZzz+25u8DZNfUtyqGhs8QydTk59SO3w4M038iivqKdpvjtnbmSosqP194M+yHph21gqY6Zu
	WuI9a/K3JGN9mZFYlF4uO4Cpqw28ndlGFzkJizsGh9uSEaAkAND3k9OjQBWTHpgZFgv8mkt1y1S
	ZBbg4vb7g8NhjpR0015AJddAg5UkutpTAwOHJp1n9LAVI+39JwF3uoAoFcUlY/rcCdi2K+ZStB5
	TJEfMJfJ3OKFhQSY=
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr145052125e9.30.1796608460566;
        Sun, 06 Dec 2026 17:54:20 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm251505245e9.11.2026.12.06.17.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:54:20 -0800 (PST)
Message-ID: <6b1611cc.444c8bd2.3cfe43.745e@mx.google.com>
X-Google-Original-Message-ID: <axYRyHTeNbkWrDgZ@Ansuel-XPS.>
Date: Mon, 7 Dec 2026 02:54:16 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Qingfang Deng <dqfext@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration
 logic for AN7583
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <20261207013537.329845-8-ansuelsmth@gmail.com>
 <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>

On Mon, Dec 07, 2026 at 09:51:03AM +0800, Qingfang Deng wrote:
> On Mon, Dec 7, 2026 at 9:36 AM Christian Marangi <ansuelsmth@gmail.com> wrote:
> >
> > Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> > requires dedicated calibration and tuneup to make EEE correctly work.
> >
> > Airoha AN7583 differ from AN7581 by having a dedicated table for
> > calibration and additional EEE logic tuneup.
> >
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
> >  drivers/net/phy/mediatek/mtk.h           |   1 +
> >  2 files changed, 229 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/mediatek/airoha-ge-soc.c
> > index 86d675cf80bd..e50eb2957a17 100644
> > --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> > +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> > @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] = {
> >          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30,  28,  27,  25
> >  };
> >
> > +/*
> > + * 2 chip revision
> > + * TXMR or discrete
> > + * 2 MDI type
> > + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> > + * 4 PHY
> > + */
> > +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE_MAX][CALIB_CONST_TYPE_MAX][4] = {
> 
> Nit: You can constify all the arrays, if they are not modified at runtime.
> 

Totally but that adds up to the extra long define ahahah...

-- 
	Ansuel
