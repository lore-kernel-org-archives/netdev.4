Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738799;
	b=kzqFpJbVVX251RBafWUTXofg2LDeJMeRR0ST8PGW73RKoJKBq1t/eQmXMMuI9pIs+41J
	 n+fDK/XRhs/UwxRRzxdFajLYIMNDIHRZyz1TKkkCBMpPhV5O193s2PTW5A/UI3QTHMVNM
	 adRyvDJ3/CAU1VMDEaiNMg38ewD2ivJCk2K/0JvoFY3J1j8zoHzGZ16A7IvJ7r/HZ5ISz
	 9KdtNhcXxrlwnA7eoQgR2FvwTQ2IBP4VWX2+6YxN2IhT+0mRleljPmRhcb1DC+OB+Ltzk
	 yBw2sK2T/EtWsWq5ncb0r2bcU+ijN3Ra+vtL5MvubvXt9B4OmbVhoOtkzNLMsFEIoXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
	b=ihx0y6q+Qgdal6215eJnwAk8QkIX1Y9OOpzej9dQpzACfkUFY/ykNQptpZIKqvI5KwfQ
	 F7OXXHTZjE+/aatgIbVqUAqTwV2y6buGlfhIakntizdY32FF6EIi1glqslsq9MP93KynR
	 ElLcERkUwnNifWIfAsuCyeLx4weJ8h5uv3GvbyK+7FSKNg9Q7F5F/pKhKPslij8DOo+gs
	 ggJIXZeuLceA1or1w0MKEAXZ5UGVytQ5IpUizfM4rrjlpG7TrAMKicHo0kH6I8RampTWj
	 5z/B+c1hDdQ6AT14OoIRDuFLoLIWRV4IE1lvZUMh6xdtjSFSm5XVaxMZPq3EJQDVZcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMEYyhrh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7EB606A6AF
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7EB606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMEYyhrh
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so2120455a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796738798; cv=none;
        d=google.com; s=arc-20260327;
        b=rpfBhpqFyKIXlooXu5pV/FHsH0aFXbZD0Al5VIu7Ja8e1HtksznE0TdJsNXfAjB9nW
         ZHfvcQZOf9DV0wJc5K/IYJ7p8QDpfpqyQCzOiRY7NbFTahXzaqiGzX3cI5/UrYEtCoqS
         VCnCdkFrSp9sjqin08/bQZ6XhHkxzsYfCoHYg2xLhwhvzoFysAR8nf/CGVLyGYkF7eiq
         EX3Y9dm+CsOxP2mSh7bV74jccL4qoI7KG9ilXC9ArCb2yoz/c+2maW4tQ+KXlZURRJDX
         /FZ9yZ0wUURCxGwymr0tANQkUdK+u9EMuI2QqGLZ/kqoPY8I53p61OUabWBNmWtQqi5D
         e17A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        fh=k051BuMbL0eiQcKDoV4ozC3ljx9S0sXXG9E0jRvEqbQ=;
        b=V/eC3orT5Z8UtDnpJVTHJX54HM+soGsqFMDhPAvaNjbcdo0M34nUqoydl081V+cvFB
         JFXEO2XX0viTmt1XWW85Y5jg5Yrf6m1OPzwCfQSEIPXG0WudDuu5vDYC1HtZ6UtX0Rm5
         WMTiHi0rMxXsPFa+HV7obks6mXwMHS7Ni+Opm7pSr2s3p0rd4uR3kYRHYxLZ4E+HrHK0
         qIoMRfX556ddndbrV4k7+IEZt6BLd9bPH18yFxsljA8FHB65SH7Xeq048d4toruet+qV
         glDdouPZYczsNGfgkCKebiF/G4ZD4A2ViHRzsr0fD4p2nlEcbTmRkwu7z8PFWkHFpqPS
         GDwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738798; x=1797343598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=FMEYyhrhMT/z1CYdKF3SLwUuCtUIGQddhSGklGSOLK+74JKG8T8r9k/9OodXZJCOsS
         kA+j0ElhAUm4NXIku2/QclBZ0VcECX8nzmcrLjxjXnwrxeJ2Z+d188ZRobiALvKOAP6t
         1I1+If8OitvJ7xN5u5P0VuSvuUt/+TQimwxRtsyLLfqTQoWU5tukqTnYvPcs2q6P3Q2E
         xAS0AoG0LmeKnxmx6CV6HzhuFzBNOKnA9lvVMznU2CaNQ/WEejEfsarQuZiTnH1nZEU3
         wy5Bf8vfokwAP/Dvk3OsNITbRIH+c0EAOY2+7F2l+tr6CRo+l6ddXfti7Sy4xM5ttxyR
         Tp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738798; x=1797343598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=kl+I4opJ6DbmCWCsFD4hh3iSXLl3HokrH/qGuSY9Zy1buQp9aDN3US+iLTVw7xcfgP
         hQhGrhPA2fDJy8QPQp/i1cdTSdZfKwqsgvmVSpVbCiN/nYcUffSlEsD/sUdlKuOl58WQ
         7oUOZSHeEQks6jiDPvN3+TixQJ8Ez368inryi+7ImftA10j+VqS8A9Xe0J5wd48R6EDO
         J2FtKmxROwzXEonOYPvt9oyS8h37cErZHrMsAfT5JjfXkNoxlbH+bHy+OYhfKVfkKOSz
         cYzDGYibCk+IPpyjuefQC3TL+ESQl6e1PqemtnpY1dcFOs91slh3/9xxctJdsqoMCn6n
         b6gg==
X-Forwarded-Encrypted: i=1; AL+hErHgF+h1471BcEbkMK+LekR9fTLWzq8T/KcpA01v011O4rYDs+Q6euzXq4XKtQykRo8s+aMBPrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWMqZQoGIZT2p871mAAtDYgi0mprg51ZNrLzRsHSvD0H1kRs5h
	tNsXTnI0cAmwiROBjKTAJWOdPyK0u7NoSpafc7OT7HZYBBMbh0S6pBuEjYFv9odNLeM57OuPSAv
	YlS24EO3omOIe1iL4JQxFvgza3hS38mQ=
X-Gm-Gg: AZFdTZd/UNDeDYnoHCLbOfnzPrKDh+gBaQ1Er937LqQZwHUuBAMTu7gLs3CkLthqAkd
	Yek6L0JoQImJYNwtFtDhft5e5RH+BuU9HJyRf+yOovayiCpFz3wKcDr12snZMLZqhEI5GAhYe5B
	dq0LNjE1Tiloh5mwqWJOwzBryT4+uhZPJQpDEtzXM5WDlTr3cD8+Xk3JkRGyrQ1D/zA5NGNGM2W
	IgqUSLPl6POgdCLvjLQs0oSh3WD54LgPY8GBYyYkIEgg3hTIS1UwKkw61WCjcO+6Dfbfg3gh0a+
	Dvq0pTScR+m8jJdHFQc0/8kM55FztiGv2NYnYhFWGgsiqmgNxYHTSnUQsUaFkcdGrYAtXFXpa16
	6x4MFF9ZOho0SH4Nro2G6YiuqrC7D+w2XoCnEocqAXw8sSPFYYKXVpcojtWAsgVK9j5XqqJQKSH
	hCzvG5UyWERth/5B/fnQN5/SrMr3nbdEXJbqA2EjYrqOo=
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b5e064cb37mr11932404a91.26.1796738798455; Tue, 08 Dec 2026
 06:06:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com> <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
In-Reply-To: <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
From: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Date: Tue, 8 Dec 2026 15:06:27 +0100
X-Gm-Features: Aa3M54p2e_S8wtR45y9Fo1ZFlQnHUjjkGG2d7KMI3-pbdVBtVcLD3eQRlfJMfTk
Message-ID: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, =?UTF-8?B?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Gregory Clement <gregory.clement@bootlin.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, thomas.petazzoni@bootlin.com, 
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Christophe Leroy <christophe.leroy@csgroup.eu>, Herve Codina <herve.codina@bootlin.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	=?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

Thanks for the series. I have a design question on this patch.

> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
> +{
> + struct phy_mux_port *port;
> + unsigned long id;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->has_precedence && port->available)
> + return port;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->available)
> + return port;
> +
> + return NULL;
> +}

I understand that the userspace API and active port selection will come
in a later series, and I'm not asking for them here. My concern is that
phy_mux_choose_port() and the workqueue state machine put the selection
policy in the core now, and that policy is specific to the hardware-
switched case. Software-controlled muxes will need different policies, so
hardcoding this logic and planning to correct it later seems like the
wrong direction. Changing the core's structure later would be harder than
settling the structure now.

The example below is only meant to show the structure: the core keeps the
port list, availability and activation, and each mux driver provides its
policy and private state through a void *drvdata pointer. The
hardware-switched mii-mux-auto driver would be the first user, and the
later active-mux series would fill in the optional callbacks.

Here's a rough sketch of the interface, signatures only:

struct phy_mux_driver_ops {
/* Called under RTNL when availability or mux state changes. */
void (*update)(void *drvdata);

/* Optional: called before the netdev is attached. */
int (*prepare_attach)(void *drvdata);

/* Optional, for active muxes: userspace asks for a port.
* Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
int (*request_port)(void *drvdata, struct phy_mux_port *port);

/* Optional, for active muxes: report whether the driver can
* switch to this port. */
bool (*can_select)(void *drvdata, struct phy_mux_port *port);
};

struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
const struct phy_mux_driver_ops *ops,
void *drvdata);
int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
struct net_device *phy_mux_netdev(struct phy_mux *mux);

Would this structure fit your plans for the complex port MUX work? If you'd
prefer to keep the current structure, I'd be happy to understand why.

Thanks, Nicol=C3=B2
