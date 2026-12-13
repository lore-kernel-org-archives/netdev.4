Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203077;
	b=xPZ3Cn1/Ep1gGLqyO6XysEP9EkK7HrAd/PPYZ71T5jVptgy/HTb8nawmiw9CcnEscAb0
	 /M4x8hJBQ+g+QiT0C5obPVe/paxQONWUOE9sDSHoXeJ7j/tgUun/Weg+DZlYZEhZwR4CK
	 iSKpLqMk7Tgqmfknm75yaUa+PVv9jlfcK30lNMVlhv6sX3skjyfLj3D0WMM3kTviaWafK
	 GZ9J9Wnrd40rl3Kefd9SUHKTQiMeTJZW+NAT9DiBzz6BDg5Yora9klBuciPUn9A8j+61/
	 qyLDWTVGwIePcx/BDN0oRDQNkCRnLDEJVrzjxX7IWU7hfZ4JgmUULQrlp83yZinL0Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
	b=XsLuHMRXx7zgVJuWqmmHur1qD3Rv2Rd95CgIj1FNnHRYHJGlXe/O5EuVTSGWx48ilF1O
	 c3zxTD/9xRaz9LJNZO7WnVulsvSOe9XNKY6RLttfrjCQQkRmKBLGbp+DPHAiSVnfWdjmx
	 1zs+FR4wAfaZM0fdWKLMTv7RLnyt0v3PrU2Gwq50eERUHGcJLt7KYeVy3foI47FOQFI01
	 BHxdVPgfXfDB8qpFNnIphpvR+119nUpKbfxDMUIqRmp19W3ODJCt1cxyKMDcSM/eOPGSb
	 wJRgQlw2AIdPDm2aGh40BP/+n1QBWXyQuWMmnDTy4SIgGNiopo7FchBAbNE5Yue4PCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273E4606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273E4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so7026985e9.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203075; x=1797807875; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=Cem9NVCGLWX03L+JlmMI7yTxuYmMjW1IkQmxaBb0ay4cElGZ86f2g6FBVDEEZaF6TV
         cFtiec+EVnUAIL2KwXtKhaJoNQp0QxakqXtT4FVcGOnOLespljijMnBmoj4Cbj5sjH/L
         OP8Xl3NIDx5Bc90sD+ke6wyv6UXqyROODlnI/mrtHLaPGc11vt19gXJBZ+0zybBQbcDR
         7f8du1rV27hfN1/rZgzWXG5l/hq2UaXcRhYGtEcsRerviuH70bXnA1+k9SkChIBauKoQ
         1KyzxWCgBHsZOhFslo4oZSJ876DSmsyOXLje5Sb4EVFfbg9fJrFtKT3bWIBAVXUWACkw
         D+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203075; x=1797807875;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=UEHzMTAPyiOE0Xp8pCq88FgEdh5UpoO3XthCWNUlj1vRFLUpRAHZgDNGfe8qcA/ulR
         9lux8CKVh/ePqKavoCuRPxSYK9TOnkDTuuCTGDvWK1TF2x9Y59QRTW9YRDxh6Xp1gEU0
         9AxwKckjkIHi3DQVbyERrfIKWbCa4QOPNvzHdhLG4aSSBkOiZgd14MSvwFZKdDcHcf6z
         MElHYCrmIuCMNFuJKer4isUxW3vnxF3faSsC8nopX3iXVsuSA92W6YzxpZf5h4HRpaj3
         VNcguGNRHbnNpU4jBbpKbhuCEg5sGo0waga6eAXGDvGBUihUfrTR/6MbUXfVge9iM4WS
         jOHA==
X-Forwarded-Encrypted: i=1; AL+hErGYCWjChfvMCtdZdiOFtB5sFNKAb1hkUcV0sBujW1I7ul7bG2gKVh7SIPib+gEuTP+SF9gPnp0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SVE+BpO21TRxX5y3hL9DT0+fXAWDUvBJbyrH2n6AFLct9SxQ7
	a2pJm+0IedeCvK9FD+VxcdhPLdxwywtxlBJ5f8TTeOiV7eMZCYNTmZ7K
X-Gm-Gg: AZFdTZcRkgPh/cWrOhIPBFRnVeGPzTFapr0Gpvj0h0sTnVeTsuT4vT15O6e6jCaxEZ/
	8Ry8UeaEugqtE4C1WHSLzZSALf4sSu73F1GwE2O+70SG+iXZhYOQjbHhbsjSBsJDf5gk52qcp9c
	9hJy5vnWnMNkPWSTRFWRQQfrzt36jOCatEcDeUgTSRoV1MhLtHHrTEDKTCzv67s1ygbDbWa4/vN
	WSU0zmfXnU3bTrTi89GPNhIl1dE9pIgICTSMlJgx+B8gNSKyV2wGsTcnz7/ujtEjKorIWmFtJj0
	JIi0lIO4a3jqsSYy3kxXrRQYzI99PFtxBBtlXXFzylkV4d03R052rqxeE5sBfisN0UPvCJxK/Yg
	olKkafc+yuBVEUdFvezctHt+h6U7JfflY34G3heOWcD+kv1j3LanHb2xTQxt0mVaYOvKQ5OLMgY
	rTNBOx1P90Cw4nUPUSfs4+/M2JF1vUogKqstzFNmCH2xehLHsuLWpfn8/Uce6DjYHBdui/51beG
	UGR5zqKE9ZNvDrnlE9qtU/o8Fjhh8VYM6lCfc2snPbuaqoxOaBFWb0VFUZBb+SRYD90ZLiWPh+w
	B35ahswN9sKml+dx7QTEgLs791AQaDWG6L9S/zG5qWNL1zpt0UhJmUxxn6pRBHS/Zp9QMX4=
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr87882735e9.16.1797203075264;
        Sun, 13 Dec 2026 15:04:35 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm264575385e9.1.2026.12.13.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:04:34 -0800 (PST)
Message-ID: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Vitor Soares <ivitro@gmail.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	 <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Andy Shevchenko
 <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Wolfram Sang	 <wsa+renesas@sang-engineering.com>, Meagan Lloyd	
 <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
 Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares
 <vitor.soares@toradex.com>, Oleksandr Shulzhenko	
 <oleksandr.shulzhenko.viktorovych@intel.com>, Bart Van Assche	
 <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jorge
 Marques	 <jorge.marques@analog.com>, =?UTF-8?Q?Przemys=C5=82aw?= Gaj
 <pgaj@cadence.com>,  Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston	
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy
 Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, 	netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Date: Sun, 13 Dec 2026 23:04:32 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sam,

Thanks for picking this up and carrying it this far.

On Tue, 2026-12-08 at 00:27 +0000, Sam Agazaryan wrote:
> Note to Vitor: the original i3ctransfer commit in i3c-tools has no
> Signed-off-by. If you're OK with it, could you reply with your
> Signed-off-by or Acked-by for patch 4?
>=20

Sure, for patch 4:

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
new UAPI, most of the code), and I have not reviewed this version. I
think it should go out under your authorship (From:). Keeping my
Co-developed-by and Signed-off-by is fine with me.

Best regards,
Vitor Soares
