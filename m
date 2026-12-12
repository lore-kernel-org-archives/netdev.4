Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079767;
	b=JG7+RD0uLh6jlkZ+bPGDb++UOd4+trPg3o/Jb4+qWMTZYGO/D6TSulIDeau5WrmBc3T/
	 VtZjGoIxgAASQQR5VLWJltx4j51DUpIbsmawGaD76j1LsnyDCvCQQBxchvC2JrFjeeZqb
	 xSx5PqzurjSBYe4iNMxmbDl/FAOxiR+5p4yndT4JTngPG9D0LctViCINVRJVyah4gRlQR
	 tumm+nBRv3XTaKP8ku9HquYFoHpEQ6GH2yprPFhm5QnJGhJky18l4cFi2HTpKgPZl34qe
	 pUGbGwWofncSng7BGfCCOSipDumcOwZnQDB334O0Z+AfvR9ZxCN93ATBV7FYTr86Klg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
	b=qIiAp3N6eQQlRYd3cotmW96oKsdAdNRbtvNedDxVT5DDKZqQb2hBHKLX19mqOlKPJgRe
	 PT9aKY43zp6CWYGo+8AeCG771cW1ukV0gL3mSpGnsv8uvWnRNG2zlaCLPqMMhKb0wAzGc
	 aKF+EG3XBJX7BKOsmqNe2yWMWQ/7lPOsfa/W1N8X4l49uEB4jGBJpEXcES41AM6tO8nm5
	 Oavx81wctiXTRL+yrnZovkzGol1IWi6bYF28ZKOP6kW+C9f5bPl/mtV4naQRWgHx4NGV5
	 Vb9T7sa/YZ+vONqkaq4YEw7ELbrPEPEoJ2P9dASB/3HAdxF36M5Cp9N1oKn3xoTPpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmg+Zdgq;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C693606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C693606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmg+Zdgq
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55435ba668so296001466b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079766; x=1797684566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
        b=Kmg+ZdgqNl9x7z1XJlvB+1Up0W6wElscc5e3Umrbf+04CGYhVyg8vPFIJk7EUJ1wR+
         7K5t6Rag7YFoWct9NmAWTH/FMibWQztZXl7dILgCbsTtbKmAJrDZ7Jf6nUwuuu1H+Hop
         6HxY0HrkNtwVxgfTSqB0ay0JhYPo0p3RncWDlnF7jE8vdYoTDYKAt/38rNGOt+U/KHj+
         DI59LXU67+Yy7h94VsFCrmuvrKli5ffgWgrB53ARon8gxlbs38/vDYLQ/wsoRQATViq0
         Qq3sZVgEJsiP3pXtKGd56ZLaB7YuMAH5SKuoBJGwfI5qnDFajZZgN1eh2Ol5Ot9gswt3
         BFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079766; x=1797684566;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
        b=vBa2k+qOTQAh1XSTFdtTfrNKelt9Isu3uJTGPhZE8hQTl3fOjaZFYLPvQ1UqwQde69
         Dw08gYWDny882nA61Z8LI+aNLW4lcInv8u7i8yEyo/hsWgNAqBEbfEbWk2+WWVHE847w
         Ozq7GE6Jz5LUlVEuejwVubpjinbPv5VMw7IbkYiByqWKm3YfNVngF4LDBlJHYKsRRq9o
         i3TFyBWxBbdSRf/nsU4zb/mokikOyPZPTKqtdfRRbMQuTMXhql2Yr4tTYPTDiWXowgam
         CAeyvdnRS0lNRgA1dskJcQkYOT8Ndyj0D1A7dL0p521LY6r7W3xfBhfDc/7PbKTzsZOZ
         srFQ==
X-Gm-Message-State: APuU4Z8rnlrvOGTdKOHFKuUhhbOf4EbHUfC4g9b+yJzTRBTFNjyW8+Fn
	dajPH35ocFCyXxlmgNuLmueazNoCroYhDjrCivZ1FlBaGwRhNoLZCbxM
X-Gm-Gg: AZFdTZdTgd82I1STI5FhmIp+V2HBZvGr+2S/wNtEd6vFTKXAU8tvqFsysfYxFOSqlBs
	ATpbzw8EamZAxqO5nhnUd5nEYtSlU7fXsmd/Faxejgo11odznDp0FyY//Xph0EutAxGb0V9QZhR
	CWbXuM28xE/U+4V/E0rJhyGDqGMwG7q+wJ4moZzTn9Q4uckHO+0tcgD2TxtX848lYc+kBHm02+8
	ypQZCK9n/HT6PA8D6F6hQmLkr5TVVkdCEtnvV8Q5VNJUugIaBRxMCG9Q46DrlQG12Yy4wK3AoeA
	yTf8DFUYSr3TJGDOLmIMW+g98PcNGvLbq6sEXX6M4zOfZuReBIZ4pF618zHFfbe/h9uCdpB+/3+
	0wJw6k/XqmHaxRVklSb9tWqFkzNFtcZcwn3dl6ensLs+frgnMl+mqSpa2MCMGDYq4txeQvIzzch
	sH2sBJ8Rcn/YLTcse7jaw2ajCoRbLJdTWua/tsmF69xSxo1ng95eu70zGv3daQ/01KijqRJl4NB
	9SIpf7tT0BIlrN3XMFydNNMzHzLt47nj9vaAIo4l77oJNcnoASAApdBBkuGt5H0QnEVhYd+/5RA
	VfrQNy0g10cJa+HPkTrnf3XOgg==
X-Received: by 2002:a17:907:3f0e:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c55ede209d3mr106438066b.48.1797079765510;
        Sat, 12 Dec 2026 04:49:25 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf0423sm189278466b.85.2026.12.12.04.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Sat, 12 Dec 2026 13:49:21 +0100
Message-ID: <20261212124923.1492638-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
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

Hi Florian,

On Wed, Dec 09, 2026 at 03:21:35PM -0800, Florian Fainelli wrote:
> Not a huge fan of running the detection twice, once here, and once again
> in b53_switch_register(), maybe it would be acceptable to move
> b53_serdes_init() to b53_switch_register()?

The detection runs only once. b53_switch_register() does

	if (!dev->chip_id && b53_switch_detect(dev))
		return -EINVAL;

so it skips it when chip_id is already set, like for pdata users.

I did not move b53_serdes_init() into b53_common, because B53_SERDES can
be a module while B53 is built-in, then b53_common cannot call it. This
is also why srab calls it from its own probe. And the lane map (53134
IMP port only) is in the MDIO driver.

If you still prefer it in b53_switch_register(), I could add an
optional callback in b53_io_ops for it. What do you think?

Thanks,
Wadim
