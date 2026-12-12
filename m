Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079763;
	b=LUH2lODpozMerrzu++ySHs959SvXjHKMQiCc7tuX47ZsAi7Ao8Y6jCBtE532r/LFH5Nj
	 NQIGSMx5hJy7gfvreOE63799ITkeUtej73KypKSCDO9gzepWp4sUp2/QaQfG0qLZA0DAy
	 34CehKIC/qidVbtZ/3YP7j2OMgYAmuGqb5qHjaDHeNlmUrguMt38KAFKHZO6nLf45Jq5C
	 gxAttmS3iiomhyyCs+QOtdbxLsBeOsMgd2UnXEwVwxRAnWe7KdjPqp/iYCWdXSQ9Cdgp9
	 KrTiR150bibm1EY5VhZuKvusAnYQ/kp5QQ/uauo5rtbPHgZnIRTdix4PVsRBoppIPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
	b=WkwoiyfsJ2WwmN4CcQxp6sdSrnXLsbt3o8+beLpCGgY8dU+LyTawZpJxkRqtviJQi+YO
	 FVPmKxR14AVGk55/A5AXj7fsJDtG9wbbrU9DOsoXWf4vuwnDI0s4KfgBi7q7B+FY6SKPX
	 ZrmFg6+jH2QrLhheszdMdl337bysP4xHLoRxxYzXJzFL/BwIhoHHlfQRYp/mJinPLdUk0
	 jwF5sttTyYqs/d1K0AnbMoALpAbqbj7kkTAMTBYFLXlGjsHCwefve/y+pTF9NuvaMFg3E
	 wn1xjDG7VlTR38cUpwWutoyXOIun76p/48uziLR0b6DxjAYZVyQmW8nQ0WcnejVF+Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY9SG5mF;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3019606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3019606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY9SG5mF
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5272b99fabso258137166b.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079761; x=1797684561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
        b=NY9SG5mFyu8+FqGsf1V0zwsD48huZ+fA3Sz8cXvsMaajC1LrfmBfijGJ6BI2/7+jT8
         GVfjrq4So2K49Yk1ZZYNAicXizDshKMQf0rcnHQJTDS89Kr+pN6ua8N7FA0W+oBpU+Nm
         vQBfZOhJTqG3py6D5qcvdmfDFeD7dR15QlMFm49GMUJHN4unqJtYIRk+NYSv7qAzyL72
         wO/FflMWvVQmLstcemJL5k3cAagJvAjL45GzVMvX4mr4h+OIH5EhJ1eX4naolbteikVz
         xg7ojHwGVB0DQ3g+9YIn//Ft55AI2eO7p9ew7/UhWoY9uxo0jeMzA7yB4p4IJqnYdbS4
         r1bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079761; x=1797684561;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
        b=yCLeBF/l4OpeG6e+AtCk9VzGMwPIyPJUGU5WeND6SDeCyJ80EPBqMkWmXrJiRi9CzM
         oS4aATAxJYoRvWx/dLgVJ9VhMKBIz6/bVzdKKuRhVNgMT3vncYIlLXFKy9LIo9WcdNsz
         Nxp+vW+np+4Ph8EjfA70TZ6FGDF5Ge7KkzUoGprGLYGvDg3a+E/iZsv7XLkmDDQmZKT9
         gqarmYKJSXPQNegUh/LZrxEjaa27KgP4FWW7wRrQW4//c4wZ7Il3kVlwN/z/nNEYLbwi
         PWglOrKp70blUKBqG2MyYSrLRnpVGgKU9Qq8Kmy7MYBLOPXg/khFpB2dydrhnPbJKPQC
         Kvvg==
X-Gm-Message-State: AB4q+uHfgXltnr36Ij7Gb2RhiTSfJb/k8dxx2w7G96p19YsD6xZgLwQ4
	rENEy0YMeRrPyXNFs97zSmTX6UAh+BwDLnfeUSsZIh03HbYdxRiZ94J4
X-Gm-Gg: AZFdTZdfdiWXCp/Z8pujMz/+udZuIsBYlP5ugwtlWu5/lowGB3gX+fTKV9zNHOa59vW
	Kd17Cb2fhjmUTnr3HF6uNv70kXUsLWGodfgdHr8YTDqksVAyn2gt8/PfVHt5m7nTm7pMVIQgZ5h
	BFalTcr9Pp49H0HUgZqV2JNoXL+rSRxenwPaNXYh4MjwHpZ8LcX8THeddAIpLHuP0M0jMdqFEXj
	VDvj9Dg/o5hGeECKh+ge+dqgwpMBNbRAg7HWBBj4wODIkJEUi2ASGfyhG1UfxkSlkcfIfeO7vol
	qT4BE2VxaJF0heKCBpnkZ3O8WT6OllXDDIYHJMSk9fUeiN3CTkFNxUL9+gOqCBUfHsrLmXJ+Pna
	m/s6msCRigvVVABDvs8RJwb1XEGOkQIogToI3TJvgpYoP0xvanynLQg5qF0jeNmjBKDNFV4sxzf
	DdrAPgbyYnZi/+S7qNz7yrbvEPNNa7jSO/xB41KilohGmRB6WF+CzgvGhT2dV/DrE3GeKv/uR/u
	2U+xulTNWePfjy+XvW4pHlksj2KB2w7DOYYuhNrpzR2doJRC1g6JTOzeeagGIvKgq0fqJm1RNI4
	hohrc4GV3XDB+vTAem9MzGB2Mnw=
X-Received: by 2002:a17:907:3f16:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55ede12ef7mr99014566b.39.1797079761242;
        Sat, 12 Dec 2026 04:49:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm185291166b.57.2026.12.12.04.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Sat, 12 Dec 2026 13:49:17 +0100
Message-ID: <20261212124919.1492615-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-262107@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-3-wafgo01@gmail.com> <sashiko-outbox-262107@kernel.org>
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

> Is b53_switch_get_reset_gpio() called too late to take a switch out of
> reset or defer probe when the reset GPIO is not ready?

I keep the order as it is. The GPIO was always looked up in
b53_switch_init() and only used by b53_switch_reset(), also for BCM47xx.
The patch only adds the DT lookup. The reset-gpios property is for
resetting the switch, it does not mean the switch may be held in reset
when Linux starts. On RT-AX56U the bootloader releases it.

-EPROBE_DEFER works: the switch is out of reset, so the ID reads and
b53_switch_detect() succeed, then the GPIO lookup returns -EPROBE_DEFER
and the probe is retried later.

GPIOD_OUT_LOW keeps a released line released. After the reset pulse
b53_switch_reset_gpio() waits 20 ms before the next register access.

Wadim
