Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199151;
	b=1ewj7HgfXyfBOiHoFvvuvMrQXnY5W+V6aNMxjLbf/j4GgKzbDaQWXAPjJC7cDMobGpaN
	 y/MRBOC/7sv88T8RYLc0KsaP2oSVWY0x4RffjyHMoU5/La0KGM2VnJ3+gmhTpmym8PmCU
	 5GjQoipB/GQmsupMFRAYqPf1LJulI9LKT7fkWBsjjHllP/0ENnPbcZI35cPVbNSskBbgR
	 5TxE9G2yDcTjJis8b5hOsvFQ68fXRvItWZKpXXKm9D7BN8zTR71Td0bpajjrC32hc1QUH
	 Icos10U0ziuw9R9w7dYYkfrSDYBIPjCLvz1cBwyXgp0LhVdPrkv04OYCNdo/oGMhDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199151;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HIo4rz8axlN13jY68i+vELhbg/704KN0U7GSSgJ3SI=;
	b=b9XQXaBsU0zkK3qRK0A1tRe5JEbCV7nvsTpvjrVPKDgJPAnXr4SYnibgObQwqiOndJm1
	 8daZqsm7mozTJO/xr755or8kTRvAePqZFeqgj7zTI3HxmRUjaI/HkQpl6hu9QbWarDO2X
	 C/VyavfhOBTaKc1my3WrLKG72P+HifpKP8EBBCW9s0Av5gkwpqrQ0NAt6b7QnOM2Yy7vA
	 s3DZi2moAtBUtYHygyVlY+OwycIAZa0yI8YePSP/GtnkBVo3JUbJOEkI5EeNOylYp0rir
	 0KiWyXnfo9EtAui2CN3llyT4jFR3j4klp7PcOTSKp4daAJiYLL83Yvt/Xx/l9byylqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4916E606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4916E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4fb5d96b3so196598807b3.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 00:12:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199150; x=1796803950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HIo4rz8axlN13jY68i+vELhbg/704KN0U7GSSgJ3SI=;
        b=hpYBPhqsYrzHdIISVSITIymfkMYvivaczZneU/XY2Tanz+JILcjlALpZxdcg4FQ+CA
         Sz/4T6rDfAHRerOfDIU+d9VYhlhSBUzaAGpsOXEni576uVVmyB5cxRG1UVKebnjX+tIj
         St2WqtoTMe3qf4oSU81njC3s8Pjd3OyLiK+iZwwq7Jp4n8c82iGMlXWSFZXdj4U6FMNC
         1SOGP3Gc3NLeCnvMMUZKDh+QK140gemjiiwfn2DagIJz3JMOd/lwfxLwMBDrN7fkRwCz
         +XOo+oJAU/zXReej6nB9+uUqYOeB8S1XIyIePdZA/EBSK0J39wWpU1dgdR80P9rqhD6l
         oA4Q==
X-Forwarded-Encrypted: i=1; AL+hErGZsE95/A8kGpNEH04XQjqL4eZQlgpCuxRZL+0+6ZVJv4L78i+UUsia+aepDGjtzBk67t3zszE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bJlDKQCpYuZ/W6X325mTC0DEiUojt+GqD1Jl5mPjzRtAqAgq8
	xF14OBJdJstBahtKWY2mMAAK7s3Smn3fRGxQDqelRW595fT3sQYv2Zja
X-Gm-Gg: AZFdTZfYlH808WZd0FUzrzyJFIthPxHT971eJKJOJkHy7UBne7wPdev6J67djfeA6lR
	gY92we6ThqiyWoa7KEVsjkZgcx3EyT5Jr9hwJWiheN9S1Tah3qUQZ+fHh1aKC7uB/0DfJC/eO52
	zwk/gtFX29in1IxXLCUESUC2FpbGO22xmzHuddN0Byx62Re4gtRTXIMqwy8m79GQ/VqCgmM+azr
	BPUfQQtSWAIByw9IGQHUF6P5tudMHPteZFokyynfR7srqcLxR8wrQRK1irvr+8gmOIHt5B9BRu6
	MwZQ7Aj25PWlxDmaecDXYqzgwriFCXYy/8v/BVII2at+XG3cnWp+kWXOjavjcK+Sth1Qb3QtOI0
	wn9Vk9lewyAhXPeTmAQqkSIPcADa5JBxehpid42+8sN3+T6OBlfLHa+ujzUkNXX+1bZeFywzx8U
	Rkx6Htdkliv5DeqpBtsqQOAOJpPE/hf+bONeLwKU5dNFQmsydTtPl3sljxRqQSHA2TSxZKpLX4D
	otnGg8P6usmGEgUl6PiH4E8ePambndzm6wd247Fj10IGGoKWJ6mxC1/fUEzNIMN8WAtrvnwFjcV
	qhkHY/TKy6pSohXxXOdwiG4Y1adBOsKdjHVBggOSvxjxPt64tUBJ4/Vt3BluavPIJkFzc2qNY2g
	jY+hh4ulOlQvyxhyl5RPqUKkbwbRlU2A=
X-Received: by 2002:a05:690c:6e8b:b0:8b4:c69d:17e3 with SMTP id 00721157ae682-8b520501322mr164572607b3.32.1796199150350;
        Wed, 02 Dec 2026 00:12:30 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52034f7absm154405927b3.41.2026.12.02.00.12.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:12:29 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: ethernet-controller: Allow a device-specific nvmem cell
Date: Wed,  2 Dec 2026 03:12:27 -0500
Message-ID: <20261202081227.6384-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-245013@kernel.org>
References: <sashiko-outbox-245013@kernel.org>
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

> For a fixed two-entry nvmem-cells property corresponding to the
> nvmem-cell-names items list below, DT binding conventions prefer an items
> list carrying a per-entry description rather than maxItems with a free-form
> description that enumerates the entries and restates their optionality.

v3 will list the two cells under items, each with its description.

> Does defining nvmem-cell-names as a positional items tuple require index 0
> to always be mac-address while leaving index 1 unconstrained across every
> binding that inherits ethernet-controller.yaml?

Yes to both. A fixed order of names is how bindings usually list them,
and on the SF19A2890 the MAC address and the delay calibration are in
the same factory partition, so a board with only the calibration cell
is not expected. A binding that needs that can allow it.

ethernet-controller.yaml cannot name the second cell, since the cell
belongs to the device, so a binding that does not narrow
nvmem-cell-names accepts any name there. The SF19A2890 binding narrows
it to rgmii-delay. I don't see a way for a device binding to add a cell
without loosening the common schema, but I'm happy to follow another
approach if the DT maintainers prefer one.
