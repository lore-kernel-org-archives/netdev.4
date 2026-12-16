Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457205;
	b=1wkN9pnwY4XpT1kl45g153lDVhdfQRsKrCl8ZJJQn4dwOp1am3HvQ+hl/rUaiF4i69rg
	 nI+5hqD+9P7sn5jehBJWcWAbW5rIkhLxWCNbhYxxR9W0VxyR31qmihrNrbJzeuJMIuhTv
	 lJDv3/Im8HVdG9QDdHA6IwQjEhjJHrPwTPD/VLGQybb+spZ+RuTERVdgCsIFaUMEar5ED
	 fnw9P2UvCPFmlwZKAdCkHf6++WE5wulGnAuB1AX7oIKgaAnAZMycqgnrDRD9qLs6qfnQ5
	 DXnLoBzRg6E/duxYIFIibcDNbC4+peS5TJL8MK+053vzM4t9r3mcqEbF/wFLr5FdccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
	b=hnipgY34mv09EIQ2Yt4kCz12EvYYdinOW4tuU90vRXd2GJ0FXPPScDoXXeYrJx+lynib
	 Fk59FXRWCwMnHtvcUN0z004aQzG8WcxLi3Z0jTLT0wagz/KP2WWeKODUPJFexVV5j+cXu
	 Kxpj74jreWmIndWkRyQwfF/Nb5/76vaQxYgrvwMFbE50abFl3Z5ybbSEkzyf41Zfm2MlB
	 Nyjada4+ykl0QGzuA6EuBk6+rBPkCCtS2dMWyNektK06L+pLyCaeZY2zgU8AyNr/eFiIO
	 M1ErerV48mMj1R0lr3Zz5RUaof4Xoemq25NqOUVpkMsazZ1AjGs43L9I8FHhQ+O39yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFMjZSFt;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D331C606A684
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D331C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFMjZSFt
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso27339a12.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457203; x=1798062003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
        b=KFMjZSFtMq6Takamqvg4yzv6QhnK2ISR1DAxv+RkRtpzSH1zIRpeSuvXh7NkFhUaKA
         jXNeUAI0jagIbks6P32Zin5TlIOZrV/DgkVFGJddBBNn3f958W3v6CFBYj90a/kbyOcR
         G0fHpjX7Q5pUWK/kyQPqOJPRaM+S97VT8/UNGszgAkUu7+8SpIMbMel3oPz8roUaZKGx
         JLGkr8K/R7Gqxy2XphC3vJZwbViDkLtEGaWOh+Z8dG/Bz8e1L4gg4U34JWMy3uWidM3U
         1Y6qBZ5TlpxnPYK/vJvFmO9/WiE+UXUV0PI4hkfjgMM1DuL3y/p2/O129FxWWZb0FjFc
         WGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457203; x=1798062003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEhH3/+9kTN4n0L/LNV7ZkUH6wtclNb8zoPj2Jl++Ck=;
        b=wKOvfIYplGre95qYh9rYD2KgvMlR3Qv+lVNwq6c9oU7nwkL/x7Vq52JJt6TApPIueT
         TV/sy8hj3bYjsgfgp7cUk9KePM4fhK0ZBauIDryDG9T31RBFmLZ+8hgN3xihBIaONu6C
         p6epkvdsRhE4/qGM1ZynhwzWnv3AyBp7Qo6KEyxpC9WVP6B+gQxQBjgZW5Wb8yPdk2zk
         GC59jaNK/kfllKA2mn/sdJ6TOPjSPY7/tmYma0qpth/OSU6GY0RZwu5yN5wwkxyE14IM
         7WiNkrd6ZOpqBAqvCK2aTXsB129MsThDc4pAeS71v4y3PZ7k4PwBapIB2cmHGV9R9WBO
         9nwg==
X-Gm-Message-State: AB4q+uGgPg3sUP//K/Lqe3L6hRPIxykxHs/ikiMbKWNCFr5n7dzQV9Dh
	tplVwzbzBd+JWh9QwBng2Aw1y0fx7w9DknKCWDe6iqker2mfLwXbmrzxQUtngpsI
X-Gm-Gg: AZFdTZcm9sCy2z6TcPqzHjF8X/BUWYIIRQcMwTO9N2gMdBf/tBI6BoQySxtojoU9SPu
	0dwJn/MvYCfqtzoXmtqxf8gHURoKyRXso34pDf0WgWG0dUe9Hs7EDk09y2YTJ57ZMEMUvb+wh+h
	VaihgqXueRlIaheHUZcLmBTiYkeOYUY3/hFQ0m1laorhwTHmWTcT2I2wh0DG5AWSjMNR13ITPFu
	Hbs8gLtvHe2b6dkw4CYf3sj+LmdSB4TVMwON1bdFG0IS1bZnJaQ0Ph4tjDVcSHa/Mq/zxUqdBPi
	1kYBNSBC4hs0ZA/qL6nv+4uC7wVufAZNl1+xdTWuZijSAEKOWbUBHeB9m/YosfzOGbWy5E0/4kW
	7XRUvEfoU2vxvADAhZVVVGl64BD10d6KCFGwoX+3igWHW4mnh8IChplLAPScJcupodCDNHasjR9
	lBUfw8vXM/6aQo16n4Zj68n50Uo4QCOiv4TYZxZEf4mEfz6Zo4Idgi01pdeoX0dlMSutSqDFIvs
	Sm013ar9UzbXlQDHLN8+Uhf0MDM0dzV6axEYafLlSRYqG4tc+ydUjxwG1LW5Fqwi1+p/Fry8gHH
	2SC3LtZftm2powyT2neSUMglgwppbSCXOL7iqrZCiKcuGCrs
X-Received: by 2002:a05:6402:5c8:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6c95dfc5ae4mr2506862a12.2.1797457203192;
        Wed, 16 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1500112a12.10.2026.12.16.13.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:01 +0100
Message-ID: <20261216214001.273061-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179744671951.3136.14138641871457980357@kernel.org>
References: <20261213104515.2030408-1-wafgo01@gmail.com> <20261213104515.2030408-2-wafgo01@gmail.com> <179744671951.3136.14138641871457980357@kernel.org>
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

> Should BCM6755 get its own SoC-specific compatible with a fallback to
> brcm,bcm47622-systemport, rather than using the BCM47622 string directly?

BCM6755 is a variant of the BCM47622 with the same block, the Broadcom
SDK builds the RT-AX56U as a 947622 board, and it uses the same
bcm47622.dtsi. I explained this in the v2 review and Conor acked the
binding with the single compatible, so I keep it as is in v5.
